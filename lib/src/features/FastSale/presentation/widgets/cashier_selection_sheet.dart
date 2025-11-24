import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../data/models/list_cash_boxes_model.dart';
import '../../data/models/list_active_eod_model.dart';
import '../../data/models/close_eod_session_model.dart';
import '../../data/repositories/fast_sale_repository.dart';
import 'package:intl/intl.dart';
import '../../../../core/network/base_response.dart';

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
  final int? selectedCashBoxId; // Dışarıdan gelen seçili kasa ID'si
  final void Function(Cashier? cashier, double openingBalance)? onCashierSelected;
  final VoidCallback? onCloseDay;

  const CashierSelectionSheet({
    super.key,
    this.isCashierOpen = false,
    this.selectedCashBoxId,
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
    print('🔵 [INIT] CashierSelectionSheet başlatıldı');
    _openingBalanceController.text = '0.00';
    print('🔵 [INIT] _loadCashiers çağrılıyor...');
    _loadCashiers();
  }

  Future<void> _loadCashiers({bool setLoadingState = true}) async {
    print('🔵 [_loadCashiers] Başladı - setLoadingState: $setLoadingState, mevcut _isLoading: $_isLoading');
    
    if (setLoadingState) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
      print('🔵 [_loadCashiers] Loading state güncellendi: _isLoading = true');
    } else {
      print('🔵 [_loadCashiers] Loading state güncellenmeyecek (zaten dialog var)');
    }

    try {
      // Kasa listesini çek (zaten has_active_session ve active_session bilgisi içeriyor)
      print('🔵 [_loadCashiers] API çağrısı yapılıyor...');
      final cashBoxesResponse = await _repository.getListCashBoxes();
      print('🔵 [_loadCashiers] API yanıtı alındı - success: ${cashBoxesResponse?.success}');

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

        // İlk kasayı seç - öncelik sırası:
        // 1. Eğer dışarıdan seçili kasa ID'si geldiyse onu seç
        // 2. Eğer gelmemişse ve kasa açıksa, aktif session'lı kasayı seç
        // 3. Hiçbiri yoksa ilk kasayı seç
        final Cashier selectedCashier;
        
        if (widget.selectedCashBoxId != null) {
          // Dışarıdan gelen ID'ye göre seç
          selectedCashier = cashiers.firstWhere(
            (c) => c.id == widget.selectedCashBoxId,
            orElse: () => cashiers.first,
          );
        } else if (widget.isCashierOpen) {
          // Aktif session'lı kasayı seç
          selectedCashier = cashiers.firstWhere(
            (c) => c.hasActiveSession,
            orElse: () => cashiers.first,
          );
        } else {
          // Varsayılan kasayı seç (ismi "Varsayılan" içeren)
          selectedCashier = cashiers.firstWhere(
            (c) => c.name.contains('Varsayılan'),
            orElse: () => cashiers.first,
          );
        }
        
        _selectedCashBoxId = selectedCashier.id;
        _selectedCashierName = selectedCashier.name;
        
        // Seçili kasanın indeksini bul
        final selectedIndex = cashiers.indexWhere((c) => c.id == selectedCashier.id);
        print('✅ [_loadCashiers] ${cashiers.length} kasa yüklendi, seçili: ${selectedCashier.name} (index: $selectedIndex)');
        
        if (mounted) {
          setState(() {
            _cashiers = cashiers;
            // Tüm kasaları göster (aktif session durumuna göre filtreleme yapmıyoruz)
            _filteredCashiers = cashiers;
            // Seçili kasanın indeksini güncelle
            _currentIndex = selectedIndex >= 0 ? selectedIndex : 0;
            if (setLoadingState) {
              _isLoading = false;
              print('🔵 [_loadCashiers] Loading state kapatıldı: _isLoading = false');
            }
          });
          
          // PageController'ı seçili kasaya kaydır (PostFrameCallback ile güvenli)
          if (selectedIndex >= 0) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted && _pageController.hasClients) {
                try {
                  _pageController.jumpToPage(selectedIndex);
                  print('✅ [_loadCashiers] PageController ${selectedIndex}. sayfaya kaydırıldı');
                } catch (e) {
                  print('⚠️ [_loadCashiers] PageController kaydırma hatası: $e');
                }
              }
            });
          }
          
          print('✅ [_loadCashiers] Başarıyla tamamlandı - _isLoading: $_isLoading, _currentIndex: $_currentIndex');
        } else {
          print('⚠️ [_loadCashiers] Widget dispose olmuş, setState atlandı');
        }
      } else {
        print('❌ [_loadCashiers] API hatası: ${cashBoxesResponse?.message}');
        if (mounted) {
          setState(() {
            _errorMessage = cashBoxesResponse?.message ?? 'Kasalar yüklenirken bir hata oluştu';
            if (setLoadingState) {
              _isLoading = false;
            }
          });
        }
      }
    } catch (e) {
      print('❌ [_loadCashiers] Exception: $e');
      if (mounted) {
        setState(() {
          _errorMessage = 'Kasalar yüklenirken bir hata oluştu: $e';
          if (setLoadingState) {
            _isLoading = false;
          }
        });
      } else {
        print('⚠️ [_loadCashiers] Widget dispose olmuş (catch), setState atlandı');
      }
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
      if (mounted) {
        try {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Lütfen bir kasa seçin'),
              backgroundColor: Colors.red,
            ),
          );
        } catch (e) {
          print('⚠️ ScaffoldMessenger hatası: $e');
        }
      }
      return;
    }

    // İşlem başladığını işaretle
    setState(() {
      _isOpeningDay = true;
    });

    // Loading dialog göster - ROOT NAVIGATOR ile aç
    print('🔵 [LOADER] showDialog çağrılıyor (ROOT NAVIGATOR)...');
    showDialog<bool>(
      context: context,
      barrierDismissible: false,
      useRootNavigator: true, // ← EN ÖNEMLİSİ BU!
      builder: (dialogCtx) {
        print('🔵 [LOADER] Dialog builder çağrıldı');
        return WillPopScope(
          onWillPop: () async {
            print('⚠️ [LOADER] WillPopScope - geri tuşu engellendi');
            return false;
          },
          child: const Center(child: CircularProgressIndicator()),
        );
      },
    );
    
    // Dialog'un açılmasını bekle
    await Future.delayed(const Duration(milliseconds: 100));
    print('🔵 [LOADER] Dialog açıldı');
    
    // Navigator stack'i kontrol et
    if (mounted) {
      final canPopNormal = Navigator.of(context, rootNavigator: false).canPop();
      final canPopRoot = Navigator.of(context, rootNavigator: true).canPop();
      print('🔵 [LOADER] Navigator durumu - Normal canPop: $canPopNormal, Root canPop: $canPopRoot');
    }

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
        print('⚠️ [LOADER] Zaten açık session var, dialog kapatılıyor...');
        if (mounted) {
          // Loading dialog'u ROOT NAVIGATOR ile kapat
          try {
            print('🔵 [LOADER] Navigator.pop() çağrılıyor (ROOT navigator)...');
            Navigator.of(context, rootNavigator: true).pop();
            print('✅ [LOADER] Dialog kapatıldı (ROOT NAVIGATOR)');
            await Future.delayed(const Duration(milliseconds: 50)); // Pop işleminin tamamlanmasını bekle
          } catch (navError) {
            print('❌ [LOADER] Dialog kapatılamadı: $navError');
          }
        }
        
        // ScaffoldMessenger mesajını göster
        if (mounted) {
          try {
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
          } catch (scaffoldError) {
            print('⚠️ ScaffoldMessenger hatası: $scaffoldError');
          }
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

      print('🔵 [LOADER] API çağrısı tamamlandı, dialog kapatılıyor...');
      if (mounted) {
        try {
          // Navigator stack'i kontrol et
          final canPopNormal = Navigator.of(context, rootNavigator: false).canPop();
          final canPopRoot = Navigator.of(context, rootNavigator: true).canPop();
          print('🔵 [LOADER] Kapatma öncesi - Normal canPop: $canPopNormal, Root canPop: $canPopRoot');
          
          // Dialog'u ROOT NAVIGATOR ile kapat
          Navigator.of(context, rootNavigator: true).pop();
          print('✅ [LOADER] Dialog kapatıldı (ROOT NAVIGATOR)');
          
          // Pop işleminin tamamlanmasını bekle
          await Future.delayed(const Duration(milliseconds: 100));
          
          // Tekrar kontrol et
          final canPopAfterNormal = Navigator.of(context, rootNavigator: false).canPop();
          final canPopAfterRoot = Navigator.of(context, rootNavigator: true).canPop();
          print('🔵 [LOADER] Kapatma sonrası - Normal canPop: $canPopAfterNormal, Root canPop: $canPopAfterRoot');
        } catch (navError) {
          print('❌ [LOADER] Dialog kapatılamadı: $navError');
          print('❌ [LOADER] Stack trace: ${StackTrace.current}');
        }
      }

      if (success) {
        print('✅ [SUCCESS] Gün açıldı - işlemler başlıyor...');
        
        // Önce başarı mesajını göster
        if (mounted) {
          try {
            print('🔵 [SUCCESS] Snackbar gösteriliyor...');
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Gün başarıyla açıldı'),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 2),
              ),
            );
          } catch (e) {
            print('⚠️ [SUCCESS] ScaffoldMessenger hatası: $e');
          }
        }
        
        // HEMEN callback'i çağır (sheet kapatılmadan önce) - güncel kasa bilgisiyle
        if (mounted) {
          print('🔵 [SUCCESS] Cashier callback çağrılıyor (ÖNCE)...');
          final selectedCashier = Cashier(
            id: _selectedCashBoxId!,
            name: _selectedCashierName,
            hasActiveSession: true, // Yeni açıldı
          );
          
          widget.onCashierSelected?.call(selectedCashier, openingBalance);
          print('✅ [SUCCESS] Callback tamamlandı');
        }
        
        // Sheet'i HEMEN kapat (kasalar yüklenmesini bekleme)
        if (mounted) {
          print('🔵 [SUCCESS] Sheet kapatılıyor...');
          Navigator.of(context).pop();
          print('✅ [SUCCESS] Sheet kapatıldı');
        }
        
        // Kasaları arka planda yükle (await etme - non-blocking)
        print('🔵 [SUCCESS] Kasalar arka planda yüklenecek...');
        _loadCashiers(setLoadingState: false).then((_) {
          print('✅ [SUCCESS] Kasalar arka planda yüklendi');
        }).catchError((e) {
          print('⚠️ [SUCCESS] Kasalar yüklenirken hata (arka plan): $e');
        });
      } else {
        print('❌ [FAILURE] Gün açılamadı');
        if (mounted) {
          try {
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
          } catch (e) {
            print('⚠️ ScaffoldMessenger hatası (görmezden geliniyor): $e');
          }
        }
      }
    } catch (e, stackTrace) {
      print('❌ ERROR in _openDay: $e');
      print('   Stack trace: $stackTrace');
      
      print('🔵 [LOADER] Hata oluştu, dialog kapatılıyor...');
      if (mounted) {
        try {
          Navigator.of(context, rootNavigator: true).pop();
          print('✅ [LOADER] Dialog kapatıldı (catch bloğu - ROOT NAVIGATOR)');
          await Future.delayed(const Duration(milliseconds: 50));
        } catch (navError) {
          print('❌ [LOADER] Dialog kapatılamadı (catch): $navError');
        }
      }
      
      // Loading state'ini false yap
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
      
      // ScaffoldMessenger mesajını göster (try-catch ile)
      if (mounted) {
        try {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Gün açılırken bir hata oluştu: $e'),
              backgroundColor: Colors.red,
            ),
          );
        } catch (scaffoldError) {
          print('⚠️ ScaffoldMessenger hatası (görmezden geliniyor): $scaffoldError');
        }
      }
    } finally {
      // İşlem bittiğini işaretle (başarılı veya başarısız)
      print('🔵 [LOADER] Finally bloğu - mounted: $mounted, _isOpeningDay: $_isOpeningDay, _isLoading: $_isLoading');
      if (mounted) {
        setState(() {
          _isOpeningDay = false;
          _isLoading = false;
        });
        print('✅ [LOADER] State güncellendi - _isOpeningDay: $_isOpeningDay, _isLoading: $_isLoading');
      } else {
        print('⚠️ [LOADER] Widget dispose olmuş, state güncellenmedi');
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
    
    // Loading göster - ROOT NAVIGATOR ile
    showDialog(
      context: context,
      barrierDismissible: false,
      useRootNavigator: true,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );
    
    try {
      // Aktif session'ları çekip expected_closing_balance'i bul
      print('🔵 _closeDay: Aktif EOD session detayları çekiliyor...');
      final activeEodResponse = await _repository.getListActiveEod();
      final activeEodSessions = activeEodResponse?.data ?? [];
      
      print('   Bulunan aktif session sayısı: ${activeEodSessions.length}');
      print('   Aranan session ID: ${activeSession.id}');
      print('   Aranan cash box ID: ${selectedCashier.id}');
      
      late ListActiveEodModel sessionDetail;
      try {
        sessionDetail = activeEodSessions.firstWhere(
          (s) => s.id == activeSession.id,
        );
        print('   ✅ Session ID ile eşleşen session bulundu: ${sessionDetail.id}');
      } catch (_) {
        try {
          sessionDetail = activeEodSessions.firstWhere(
            (s) => s.cashBoxId == selectedCashier.id,
          );
          print('   ✅ Cash box ID ile eşleşen session bulundu: ${sessionDetail.id}');
        } catch (__) {
          print('   ❌ Session detayları bulunamadı');
          if (mounted) {
            Navigator.of(context, rootNavigator: true).pop(); // Loading dialog'u ROOT NAVIGATOR ile kapat
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Aktif session detayları bulunamadı. Lütfen tekrar deneyin.'),
                backgroundColor: Colors.red,
              ),
            );
          }
          return;
        }
      }
      
      if (mounted) {
        Navigator.of(context, rootNavigator: true).pop(); // Loading dialog'u ROOT NAVIGATOR ile kapat
      }
      
      // Dialog açılmadan önce context'i ve gerekli bilgileri sakla
      if (!mounted) {
        print('⚠️ Widget unmounted before showing balance dialog');
        return;
      }
      
      // Tüm gerekli bilgileri sakla (widget unmount olsa bile kullanılabilir)
      final dialogContext = context;
      final cashierName = selectedCashier.name;
      final expectedBalance = sessionDetail.expectedClosingBalance;
      final sessionIdToClose = sessionDetail.id;
      
      // Kapanış bakiyesi input dialog'u
      final closingBalanceResult = await showDialog<Map<String, dynamic>>(
        context: dialogContext,
        builder: (dialogBuilderContext) {
          final closingBalanceController = TextEditingController(
            text: expectedBalance.toStringAsFixed(2),
          );
          
          return AlertDialog(
            title: const Text('Günü Kapat'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$cashierName için günü kapatmak istediğinize emin misiniz?',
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
                    'Beklenen Bakiye: ₺${expectedBalance.toStringAsFixed(2)}',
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
                onPressed: () => Navigator.of(dialogBuilderContext).pop(null),
                child: const Text('İptal'),
              ),
              TextButton(
                onPressed: () async {
                  final balance = double.tryParse(
                    closingBalanceController.text.replaceAll(',', '.'),
                  );
                  if (balance == null) {
                    ScaffoldMessenger.of(dialogBuilderContext).showSnackBar(
                      const SnackBar(
                        content: Text('Lütfen geçerli bir bakiye girin'),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }
                  
                  // Loading dialog'u aç (balance dialog'un içinde, ROOT NAVIGATOR ile)
                  print('🔵 _closeDay: Loading dialog açılıyor (balance dialog içinde - ROOT NAVIGATOR)...');
                  BuildContext? loadingDialogContext;
                  showDialog(
                    context: dialogBuilderContext,
                    barrierDismissible: false,
                    useRootNavigator: true, // ← ROOT NAVIGATOR
                    builder: (context) {
                      loadingDialogContext = context;
                      return const Center(child: CircularProgressIndicator());
                    },
                  );
                  print('🔵 _closeDay: Loading dialog açıldı (ROOT NAVIGATOR)');
                  
                  try {
                    // API çağrısını yap
                    print('🔵 _closeDay: API çağrısı yapılıyor...');
                    print('   Session detail ID: $sessionIdToClose');
                    print('   Actual closing balance: $balance');
                    print('   Expected closing balance: $expectedBalance');
                    
                    final response = await _repository.getCloseEodSession(
                      sessionIdToClose,
                      '', // notes_closing - şimdilik boş
                      balance,
                    );

                    print('🔵 _closeDay: API yanıtı alındı');
                    print('   Response: $response');
                    print('   Response success: ${response?.success}');
                    print('   Response message: ${response?.message}');

                    // Loading dialog'u kapat (ROOT NAVIGATOR)
                    if (loadingDialogContext != null) {
                      try {
                        Navigator.of(loadingDialogContext!, rootNavigator: true).pop();
                        print('✅ Loading dialog kapatıldı (ROOT NAVIGATOR)');
                      } catch (e) {
                        print('⚠️ Loading dialog kapatılamadı: $e');
                      }
                    }

                    // Balance dialog'u kapat
                    Navigator.of(dialogBuilderContext).pop({
                      'balance': balance,
                      'success': response?.success ?? false,
                      'response': response,
                    });
                  } catch (e, stackTrace) {
                    print('❌ ERROR in _closeDay API call: $e');
                    print('   Stack trace: $stackTrace');
                    
                    // Loading dialog'u kapat (ROOT NAVIGATOR)
                    if (loadingDialogContext != null) {
                      try {
                        Navigator.of(loadingDialogContext!, rootNavigator: true).pop();
                        print('✅ Loading dialog kapatıldı (catch - ROOT NAVIGATOR)');
                      } catch (_) {}
                    }
                    
                    // Hata mesajı göster
                    try {
                      ScaffoldMessenger.of(dialogBuilderContext).showSnackBar(
                        SnackBar(
                          content: Text('Gün kapatılırken bir hata oluştu: $e'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    } catch (scaffoldError) {
                      print('⚠️ ScaffoldMessenger hatası: $scaffoldError');
                    }
                  }
                },
                style: TextButton.styleFrom(foregroundColor: Colors.red),
                child: const Text('Kapat'),
              ),
            ],
          );
        },
      );

      // Dialog'dan döndükten sonra - önce result kontrolü
      if (closingBalanceResult == null) {
        print('🔵 Kullanıcı dialog\'u iptal etti');
        return; // İptal edildi
      }

      // API çağrısı balance dialog'un içinde yapıldı, sadece sonucu kontrol et
      final success = closingBalanceResult['success'] as bool? ?? false;
      final response = closingBalanceResult['response'] as BaseResponse<CloseEodSessionModel>?;

      print('🔵 Dialog\'dan dönen sonuç: success=$success');

      // Widget mounted kontrolü (UI işlemleri için)
      if (!mounted) {
        print('⚠️ Widget unmounted after dialog closed, UI işlemleri atlanıyor');
        // API çağrısı başarılıysa, callback'i çağır
        if (success && response != null) {
          print('✅ API başarılı, callback çağrılıyor (widget unmounted)');
          widget.onCloseDay?.call();
        }
        return;
      }

      if (success && response != null) {
          print('✅ Gün başarıyla kapatıldı');
          
          // HEMEN callback'leri çağır (sheet kapatılmadan önce)
          if (mounted) {
            print('🔵 Callback çağrılıyor (kasa kapatıldı)...');
            
            // onCashierSelected callback'i ile güncel durumu bildir
            final closedCashier = Cashier(
              id: _selectedCashBoxId!,
              name: _selectedCashierName,
              hasActiveSession: false, // Kapatıldı
            );
            widget.onCashierSelected?.call(closedCashier, 0.0);
            
            // onCloseDay callback'i de çağır
            widget.onCloseDay?.call();
            print('✅ Callback\'ler tamamlandı');
          }
          
          // Sheet'i HEMEN kapat
          if (mounted) {
            print('🔵 Sheet kapatılıyor...');
            try {
              Navigator.of(context).pop();
              print('✅ Sheet kapatıldı');
            } catch (e) {
              print('⚠️ Sheet kapatılırken hata: $e');
            }
          }
          
          // Başarı mesajını göster
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(response.message ?? 'Gün başarıyla kapatıldı'),
                backgroundColor: Colors.green,
                duration: const Duration(seconds: 2),
              ),
            );
          }
          
          // Kasaları arka planda yükle (non-blocking)
          print('🔵 Kasalar arka planda yüklenecek...');
          _loadCashiers().then((_) {
            print('✅ Kasalar arka planda yüklendi');
          }).catchError((e) {
            print('⚠️ Kasalar yüklenirken hata (arka plan): $e');
          });
      } else {
        print('❌ Gün kapatma başarısız');
        print('   Response: $response');
        
        if (mounted) {
          try {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  response?.message ?? 'Gün kapatılırken bir hata oluştu. Lütfen tekrar deneyin.',
                ),
                backgroundColor: Colors.red,
                duration: const Duration(seconds: 5),
              ),
            );
          } catch (e) {
            print('⚠️ ScaffoldMessenger hatası: $e');
          }
        }
      }
    } catch (e, stackTrace) {
      print('❌ ERROR in _closeDay: $e');
      print('   Stack trace: $stackTrace');
      
      if (mounted) {
        try {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Gün kapatılırken bir hata oluştu: ${e.toString()}'),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 5),
            ),
          );
        } catch (scaffoldError) {
          print('⚠️ ScaffoldMessenger hatası: $scaffoldError');
        }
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
