import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../data/models/list_cash_boxes_model.dart';
import '../../data/models/list_active_eod_model.dart';
import '../../data/repositories/fast_sale_repository.dart';
import 'package:intl/intl.dart';

class Cashier {
  final int id;
  final String name;
  final String? code;
  final bool hasActiveSession; // Aktif EOD session var mı?
  final ActiveSession? activeSession; // Aktif session bilgisi (cash-boxes API'sinden)

  const Cashier({
    required this.id,
    required this.name,
    this.code,
    this.hasActiveSession = false,
    this.activeSession,
  });
}

class CashierSelectionSheet extends StatefulWidget {
  final bool isCashierOpen;
  final void Function(Cashier? cashier, double openingBalance)? onCashierSelected;
  final VoidCallback? onCloseDay;

  const CashierSelectionSheet({
    super.key,
    this.isCashierOpen = false,
    this.onCashierSelected,
    this.onCloseDay,
  });

  @override
  State<CashierSelectionSheet> createState() => _CashierSelectionSheetState();
}

class _CashierSelectionSheetState extends State<CashierSelectionSheet> {
  final TextEditingController _openingBalanceController = TextEditingController();
  final TextEditingController _closingBalanceController = TextEditingController();
  final PageController _pageController = PageController();
  final FastSaleRepository _repository = FastSaleRepository();
  
  List<Cashier> _cashiers = [];
  List<Cashier> _filteredCashiers = []; // Aktif session'ı olmayan kasalar
  int _currentIndex = 0;
  String _selectedCashierName = 'Kasa seçin';
  bool _isLoading = true;
  String? _errorMessage;
  int? _selectedCashBoxId; // Seçili kasa ID'si (gün kapama için)
  bool _isOpeningDay = false; // Gün açma işlemi devam ediyor mu?

  @override
  void initState() {
    super.initState();
    _openingBalanceController.text = '0.00';
    _loadCashiers();
  }

  Future<void> _loadCashiers() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // Kasa listesini çek (zaten has_active_session ve active_session bilgisi içeriyor)
      final cashBoxesResponse = await _repository.getListCashBoxes();

      if (cashBoxesResponse != null && cashBoxesResponse.success == true) {
        final cashBoxes = cashBoxesResponse.data ?? [];

        // Kasaları Cashier objelerine çevir
        final cashiers = cashBoxes.map((cashBox) {
          return Cashier(
            id: cashBox.id,
            name: cashBox.name,
            code: cashBox.currency.symbol,
            hasActiveSession: cashBox.hasActiveSession,
            activeSession: cashBox.activeSession, // Cash-boxes API'sinden gelen active_session
          );
        }).toList();

        // Eğer kasa seçiliyse ve aktif session varsa, o kasa seçili olsun
        if (widget.isCashierOpen) {
          final cashierWithSession = cashiers.firstWhere(
            (c) => c.hasActiveSession,
            orElse: () => cashiers.first,
          );
          _selectedCashBoxId = cashierWithSession.id;
          _selectedCashierName = cashierWithSession.name;
        }

        setState(() {
          _cashiers = cashiers;
          // Tüm kasaları göster (aktif session durumuna göre filtreleme yapmıyoruz)
          _filteredCashiers = cashiers;
          // İlk kasayı seç
          if (_filteredCashiers.isNotEmpty) {
            _selectedCashierName = _filteredCashiers[0].name;
            _selectedCashBoxId = _filteredCashiers[0].id;
          }
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = cashBoxesResponse?.message ?? 'Kasalar yüklenirken bir hata oluştu';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Kasalar yüklenirken bir hata oluştu: $e';
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _openingBalanceController.dispose();
    _closingBalanceController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _openDay() async {
    // Eğer zaten bir gün açma işlemi devam ediyorsa, tekrar başlatma
    if (_isOpeningDay) {
      print('⚠️ Gün açma işlemi zaten devam ediyor, yeni istek reddedildi');
      return;
    }

    if (_selectedCashBoxId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lütfen bir kasa seçin'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // İşlem başladığını işaretle
    setState(() {
      _isOpeningDay = true;
    });

    // Loading göster
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final openingBalance = double.tryParse(_openingBalanceController.text.replaceAll(',', '.')) ?? 0.0;
      
      // Önce aktif session'ları kontrol et - bu kasa için bugün zaten açık gün var mı?
      final activeEodResponse = await _repository.getListActiveEod();
      final activeEodSessions = activeEodResponse?.data ?? [];
      final today = DateTime.now();
      final todayDateString = DateFormat('yyyy-MM-dd').format(today);
      
      // Seçili kasa için bugün açık session var mı kontrol et
      ListActiveEodModel? existingSession;
      try {
        existingSession = activeEodSessions.firstWhere(
          (s) => s.cashBoxId == _selectedCashBoxId && 
                 DateFormat('yyyy-MM-dd').format(s.sessionDate) == todayDateString,
        );
      } catch (_) {
        // Açık session yok
        existingSession = null;
      }
      
      // Eğer zaten açık session varsa, kullanıcıya bilgi ver
      if (existingSession != null) {
        if (mounted) {
          try {
            Navigator.of(context).pop(); // Loading dialog'u kapat
          } catch (_) {}
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Bu kasa için bugün (${todayDateString}) zaten açık bir gün var. '
                'Önce mevcut günü kapatmanız gerekiyor.',
              ),
              backgroundColor: Colors.orange,
              duration: const Duration(seconds: 5),
            ),
          );
        }
        return;
      }
      
      // Session date formatını ISO 8601 datetime olarak gönder (API dokümantasyonuna göre)
      // API dokümantasyonunda örnek: "2019-08-24T14:15:22Z" (mikrosaniye YOK, sadece saniye)
      // toIso8601String() mikrosaniye ekliyor, bu yüzden manuel format kullanıyoruz
      final utc = today.toUtc();
      final sessionDate = '${utc.year.toString().padLeft(4, '0')}-'
          '${utc.month.toString().padLeft(2, '0')}-'
          '${utc.day.toString().padLeft(2, '0')}T'
          '${utc.hour.toString().padLeft(2, '0')}:'
          '${utc.minute.toString().padLeft(2, '0')}:'
          '${utc.second.toString().padLeft(2, '0')}Z'; // Saniye hassasiyetinde, mikrosaniye YOK
      
      print('🔵 _openDay called with:');
      print('   Cash box ID: $_selectedCashBoxId');
      print('   Session date: $sessionDate');
      print('   Opening balance: $openingBalance');
      
      final success = await _repository.openEod(
        _selectedCashBoxId!,
        sessionDate,
        openingBalance,
        '', // notes_opening - şimdilik boş
      );

      print('🔵 _openDay result: $success');

      if (mounted) {
        // Loading dialog'u kapat
        try {
          Navigator.of(context).pop();
        } catch (e) {
          print('⚠️ Error closing loading dialog: $e');
        }

        if (success) {
          print('✅ Success - reloading cashiers');
          // Gün açıldıktan sonra kasa listesini yeniden yükle
          await _loadCashiers();
          
          final selectedCashier = _cashiers.firstWhere(
            (c) => c.id == _selectedCashBoxId,
            orElse: () => Cashier(id: _selectedCashBoxId!, name: _selectedCashierName),
          );
          
          widget.onCashierSelected?.call(selectedCashier, openingBalance);
          
          // Sheet'i kapat
          if (mounted) {
            try {
              Navigator.of(context).pop();
            } catch (e) {
              print('⚠️ Error closing sheet: $e');
            }
          }
          
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Gün başarıyla açıldı'),
                backgroundColor: Colors.green,
              ),
            );
          }
        } else {
          print('❌ Failed to open day');
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Gün açılırken bir hata oluştu. '
                  'Bu kasa için bugün zaten açık bir gün olabilir veya sunucu hatası oluşmuş olabilir.',
                ),
                backgroundColor: Colors.red,
                duration: Duration(seconds: 5),
              ),
            );
          }
        }
      }
    } catch (e, stackTrace) {
      print('❌ ERROR in _openDay: $e');
      print('   Stack trace: $stackTrace');
      
      if (mounted) {
        // Loading dialog'u kapat
        try {
          Navigator.of(context).pop();
        } catch (_) {}
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gün açılırken bir hata oluştu: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      // İşlem bittiğini işaretle (başarılı veya başarısız)
      if (mounted) {
        setState(() {
          _isOpeningDay = false;
        });
      }
    }
  }

  Future<void> _closeDay() async {
    if (_selectedCashBoxId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lütfen bir kasa seçin'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Aktif session'ı bul
    final selectedCashier = _cashiers.firstWhere(
      (c) => c.id == _selectedCashBoxId,
    );

    if (!selectedCashier.hasActiveSession || selectedCashier.activeSession == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Bu kasa için açık gün bulunamadı'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // EOD session detaylarını çek (expected_closing_balance için)
    final activeSession = selectedCashier.activeSession!;
    
    // Loading göster
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );
    
    try {
      // Aktif session'ları çekip expected_closing_balance'i bul
      final activeEodResponse = await _repository.getListActiveEod();
      final activeEodSessions = activeEodResponse?.data ?? [];
      final sessionDetail = activeEodSessions.firstWhere(
        (s) => s.id == activeSession.id,
        orElse: () => activeEodSessions.firstWhere(
          (s) => s.cashBoxId == selectedCashier.id,
          orElse: () => throw Exception('Aktif session detayları bulunamadı'),
        ),
      );
      
      if (mounted) {
        Navigator.of(context).pop(); // Loading dialog'u kapat
      }
      
      // Kapanış bakiyesi input dialog'u
      final closingBalanceResult = await showDialog<Map<String, dynamic>>(
        context: context,
        builder: (context) {
          final closingBalanceController = TextEditingController(
            text: sessionDetail.expectedClosingBalance.toStringAsFixed(2),
          );
          
          return AlertDialog(
            title: const Text('Günü Kapat'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${selectedCashier.name} için günü kapatmak istediğinize emin misiniz?',
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Kapanış Bakiyesi',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: closingBalanceController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      hintText: 'Kapanış bakiyesini girin',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      prefixText: '₺ ',
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Beklenen Bakiye: ₺${sessionDetail.expectedClosingBalance.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(null),
                child: const Text('İptal'),
              ),
              TextButton(
                onPressed: () {
                  final balance = double.tryParse(
                    closingBalanceController.text.replaceAll(',', '.'),
                  );
                  if (balance == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Lütfen geçerli bir bakiye girin'),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }
                  Navigator.of(context).pop({
                    'balance': balance,
                  });
                },
                style: TextButton.styleFrom(foregroundColor: Colors.red),
                child: const Text('Kapat'),
              ),
            ],
          );
        },
      );

      if (closingBalanceResult == null) return; // İptal edildi

      final actualClosingBalance = closingBalanceResult['balance'] as double;

      // Loading göster
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      try {
        final response = await _repository.getCloseEodSession(
          activeSession.id,
          '', // notes_closing - şimdilik boş
          actualClosingBalance,
        );

        if (mounted) {
          Navigator.of(context).pop(); // Loading dialog'u kapat

          if (response != null && response.success == true) {
            // Gün kapandıktan sonra kasa listesini yeniden yükle
            await _loadCashiers();
            
            widget.onCloseDay?.call();
            Navigator.of(context).pop(); // Sheet'i kapat
            
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(response.message ?? 'Gün başarıyla kapatıldı'),
                backgroundColor: Colors.green,
              ),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(response?.message ?? 'Gün kapatılırken bir hata oluştu'),
                backgroundColor: Colors.red,
              ),
            );
          }
        }
      } catch (closeError) {
        if (mounted) {
          Navigator.of(context).pop(); // Loading dialog'u kapat
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Gün kapatılırken bir hata oluştu: $closeError'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        // İlk loading dialog'u varsa kapat
        try {
          Navigator.of(context).pop();
        } catch (_) {}
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gün kapatılırken bir hata oluştu: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
          // Drag handle
          Container(
            margin: const EdgeInsets.only(top: 12, bottom: 8),
            width: 48,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Kasa Seçimi',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2E7D32),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Satış yapmak için bir kasa seçin',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                // Kapatma butonu - yeşil X
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Color(0xFF2E7D32),
                      size: 24,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Loading / Error / Kasa listesi
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (_errorMessage != null)
            Padding(
              padding: const EdgeInsets.all(40),
              child: Column(
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _errorMessage!,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loadCashiers,
                    child: const Text('Yeniden Dene'),
                  ),
                ],
              ),
            )
          else if (_filteredCashiers.isEmpty)
            const Padding(
              padding: EdgeInsets.all(40),
              child: Center(
                child: Text(
                  'Hiç kasa bulunamadı',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
              ),
            )
          else ...[
            // Kasa kartı (carousel)
            SizedBox(
              height: 200,
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                    final cashier = _filteredCashiers[index];
                    _selectedCashierName = cashier.name;
                    _selectedCashBoxId = cashier.id;
                  });
                },
                itemCount: _filteredCashiers.length,
                itemBuilder: (context, index) {
                  final cashier = _filteredCashiers[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.grey[300]!,
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Safe icon
                          SvgPicture.asset(
                            'assets/icons/safe.svg',
                            width: 64,
                            height: 64,
                            colorFilter: ColorFilter.mode(
                              Colors.grey[400]!,
                              BlendMode.srcIn,
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Kasa adı
                          Flexible(
                            child: Text(
                              cashier.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          // Aktif session durumu
                          if (cashier.hasActiveSession) ...[
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.green[50],
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: Colors.green[300]!,
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.check_circle,
                                    size: 12,
                                    color: Colors.green[700],
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Açık',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.green[700],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // Pagination dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _filteredCashiers.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentIndex == index
                        ? Colors.black87
                        : Colors.grey[300],
                  ),
                ),
              ),
            ),
          ],

          const SizedBox(height: 24),

          // Seçili kasa göstergesi
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF2E7D32),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: Colors.white,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Seçili Kasa: $_selectedCashierName',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Açılış bakiyesi (sadece kasa kapalıysa ve aktif session yoksa göster)
          if (!widget.isCashierOpen && 
              !_isLoading && 
              _errorMessage == null && 
              _selectedCashBoxId != null &&
              _cashiers.any((c) => c.id == _selectedCashBoxId && !c.hasActiveSession)) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Açılış Bakiyesi',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.grey[300]!,
                        width: 1,
                      ),
                    ),
                    child: TextField(
                      controller: _openingBalanceController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        hintText: '0.00 ₺',
                        hintStyle: TextStyle(color: Colors.grey[400]),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],

          // Gün Aç / Gün Kapat butonu (loading veya error durumunda gösterme)
          if (!_isLoading && _errorMessage == null)
            Padding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, MediaQuery.of(context).viewInsets.bottom + 100),
              child: GestureDetector(
                onTap: _isOpeningDay
                    ? null // İşlem devam ederken tıklamayı devre dışı bırak
                    : () {
                        // Aktif session durumunu kontrol et
                        if (_selectedCashBoxId != null) {
                          final selectedCashier = _cashiers.firstWhere(
                            (c) => c.id == _selectedCashBoxId,
                            orElse: () => _filteredCashiers.isNotEmpty 
                                ? _filteredCashiers[_currentIndex] 
                                : Cashier(id: _selectedCashBoxId!, name: _selectedCashierName),
                          );
                          
                          if (selectedCashier.hasActiveSession) {
                            _closeDay();
                          } else {
                            _openDay();
                          }
                        }
                      },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: _selectedCashBoxId != null && 
                           _cashiers.any((c) => c.id == _selectedCashBoxId && c.hasActiveSession)
                        ? Colors.red[600] 
                        : const Color(0xFF2E7D32),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _selectedCashBoxId != null && 
                        _cashiers.any((c) => c.id == _selectedCashBoxId && c.hasActiveSession)
                            ? Icons.lock 
                            : Icons.lock_open,
                        color: Colors.white,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _isOpeningDay
                            ? 'İşleniyor...'
                            : (_selectedCashBoxId != null && 
                               _cashiers.any((c) => c.id == _selectedCashBoxId && c.hasActiveSession))
                                ? 'Gün Kapat' 
                                : 'Gün Aç',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
