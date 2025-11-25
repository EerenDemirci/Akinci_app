import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/features/Retail/data/repositories/retail_repository.dart';
import 'package:synclist/src/features/Retail/data/models/list_retail_sales_model.dart';
import 'package:synclist/src/widgets/app_dialog.dart';

class CustomerDetailPage extends StatefulWidget {
  final int customerId;

  const CustomerDetailPage({
    super.key,
    required this.customerId,
  });

  @override
  State<CustomerDetailPage> createState() => _CustomerDetailPageState();
}

class _CustomerDetailPageState extends State<CustomerDetailPage> {
  final FastSaleRepository _repository = FastSaleRepository();
  final RetailRepository _retailRepository = RetailRepository();
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  Map<String, dynamic>? _customerDetail;
  List<ListRetailSalesModel> _allTransactions = []; // Tüm işlemler (filtrelenmiş)
  List<ListRetailSalesModel> _displayedTransactions = []; // Gösterilen işlemler
  Map<String, dynamic>? _summary;
  bool _isLoading = true;
  bool _isLoadingTransactions = false;
  bool _hasError = false;
  String? _errorMessage;
  final int _initialDisplayCount = 10; // İlk gösterilecek işlem sayısı
  int _displayedCount = 10; // Şu an gösterilen işlem sayısı

  @override
  void initState() {
    super.initState();
    _loadCustomerData();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    _filterAndDisplayTransactions();
  }

  Future<void> _loadCustomerData() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final detailResult = await _repository.getCustomerDetail(widget.customerId);

      if (detailResult?.success == true) {
        setState(() {
          _customerDetail = detailResult?.data as Map<String, dynamic>?;
        });
        
        // Summary bilgilerini retail sales'den hesapla
        await _calculateSummary();
      }

      await _loadTransactions();
    } catch (e) {
      setState(() {
        _hasError = true;
        _errorMessage = e.toString();
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _calculateSummary() async {
    try {
      // Son 30 günün retail sales'lerini çek (filtre olmadan, client-side filtreleme yapacağız)
      final now = DateTime.now();
      final thirtyDaysAgo = now.subtract(const Duration(days: 30));
      
      final result = await _retailRepository.getListRetailSales(
        'desc', // direction
        null, // filters - API customer_id filtresini desteklemiyor, client-side filtreleme yapacağız
        1, // page
        100, // perPage
        '', // search
        'sale_date', // sort
      );

      if (result?.success == true && result?.data != null) {
        final sales = result!.data!;
        
        // Müşteri ID'sine göre ve son 30 gün içindeki satışları filtrele
        final recentSales = sales.where((sale) {
          return sale.customerId == widget.customerId &&
                 sale.saleDate.isAfter(thirtyDaysAgo) && 
                 sale.saleDate.isBefore(now.add(const Duration(days: 1)));
        }).toList();

        double totalCollection = 0.0;
        double totalPayment = 0.0;

        for (final sale in recentSales) {
          final amount = double.tryParse(sale.totalAmount.replaceAll(',', '.')) ?? 0.0;
          if (sale.paymentStatus == 'paid' || sale.status == 'completed') {
            totalCollection += amount;
          }
          // Ödeme bilgisi için payment_status'a bakılabilir
          // Şimdilik sadece collection hesaplıyoruz
        }

        setState(() {
          _summary = {
            'total_collection': totalCollection,
            'total_payment': totalPayment,
          };
        });
      }
    } catch (e) {
      print('❌ ERROR calculating summary: $e');
      // Hata durumunda summary'yi null bırak
    }
  }

  Future<void> _loadTransactions() async {
    setState(() {
      _isLoadingTransactions = true;
    });

    try {
      // Retail sales endpoint'ini kullanarak tüm işlemleri çek (filtre olmadan, client-side filtreleme yapacağız)
      final result = await _retailRepository.getListRetailSales(
        'desc', // direction
        null, // filters - API customer_id filtresini desteklemiyor, client-side filtreleme yapacağız
        1, // page
        100, // perPage - daha fazla veri çekmek için (API limiti 100)
        '', // search - arama client-side yapılacak
        'sale_date', // sort
      );

      if (result?.success == true && result?.data != null) {
        // Client-side filtreleme: Müşteri ID'sine göre filtrele
        final allSales = result!.data!;
        final filteredSales = allSales.where((sale) {
          return sale.customerId == widget.customerId;
        }).toList();

        setState(() {
          _allTransactions = filteredSales;
          _displayedCount = _initialDisplayCount;
        });

        _filterAndDisplayTransactions();
      } else {
        setState(() {
          _allTransactions = [];
          _displayedTransactions = [];
        });
      }
    } catch (e) {
      print('❌ ERROR loading transactions: $e');
      setState(() {
        _allTransactions = [];
        _displayedTransactions = [];
      });
    } finally {
      setState(() {
        _isLoadingTransactions = false;
      });
    }
  }

  void _filterAndDisplayTransactions() {
    final searchQuery = _searchController.text.trim().toLowerCase();
    
    // Arama sorgusuna göre filtrele
    List<ListRetailSalesModel> filtered = _allTransactions;
    if (searchQuery.isNotEmpty) {
      filtered = _allTransactions.where((transaction) {
        return transaction.saleNumber.toLowerCase().contains(searchQuery) ||
               transaction.totalAmount.toLowerCase().contains(searchQuery) ||
               transaction.paymentStatus.toLowerCase().contains(searchQuery) ||
               transaction.status.toLowerCase().contains(searchQuery);
      }).toList();
    }

    // Gösterilecek işlemleri belirle
    final displayed = filtered.take(_displayedCount).toList();

    setState(() {
      _displayedTransactions = displayed;
    });
  }

  void _loadMoreTransactions() {
    setState(() {
      _displayedCount += 10; // Her seferinde 10 işlem daha göster
    });
    _filterAndDisplayTransactions();
  }

  double _getBalance() {
    if (_customerDetail == null) return 0.0;
    final balance = _customerDetail!['balance'];
    if (balance is Map) {
      final balanceValue = balance['balance'];
      if (balanceValue is num) return balanceValue.toDouble();
      if (balanceValue is String) return double.tryParse(balanceValue) ?? 0.0;
    }
    return 0.0;
  }

  double _getTotalCollection() {
    if (_summary == null) return 0.0;
    final totalCollection = _summary!['total_collection'];
    if (totalCollection is num) return totalCollection.toDouble();
    if (totalCollection is String) return double.tryParse(totalCollection) ?? 0.0;
    return 0.0;
  }

  double _getTotalPayment() {
    if (_summary == null) return 0.0;
    final totalPayment = _summary!['total_payment'];
    if (totalPayment is num) return totalPayment.toDouble();
    if (totalPayment is String) return double.tryParse(totalPayment) ?? 0.0;
    return 0.0;
  }

  String _formatCurrency(double amount) {
    return '₺${amount.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _hasError
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline, size: 64, color: Colors.red),
                        const SizedBox(height: 16),
                        Text(_errorMessage ?? 'Bir hata oluştu'),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _loadCustomerData,
                          child: const Text('Yeniden Dene'),
                        ),
                      ],
                    ),
                  )
                : Column(
                    children: [
                      // Üst Kısım - Başlık ve Eylem Butonları
                      _buildHeader(),

                      // İçerik
                      Expanded(
                        child: SingleChildScrollView(
                          controller: _scrollController,
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Temel Bilgiler Kartı
                              _buildBasicInfoCard(),

                              const SizedBox(height: 16),

                              // Toplam Bakiye Kartı
                              _buildBalanceCard(),

                              const SizedBox(height: 16),

                              // Özet Kartları
                              _buildSummaryCards(),

                              const SizedBox(height: 24),

                              // Müşteri İşlem Geçmişi
                              _buildTransactionHistory(),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
      ),
    );
  }

  String _formatCurrencyPreference(String code) {
    switch (code) {
      case 'buying_rate':
        return 'Alış Kuru';
      case 'selling_rate':
        return 'Satış Kuru';
      default:
        return '-';
    }
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Geri Butonu
          GestureDetector(
            onTap: () => context.pop(),
            child: const Icon(Icons.arrow_back, color: Colors.black87),
          ),

          const SizedBox(width: 16),

          // Eylem Butonları - Kaydırılabilir
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildActionButton(
                    label: 'Müşteri Sil',
                    color: Colors.red,
                    onTap: () {
                      _showDeleteCustomerDialog();
                    },
                  ),
                  const SizedBox(width: 8),
                  _buildActionButton(
                    label: 'Müşteri Düzenle',
                    color: Colors.white,
                    textColor: Colors.grey[700]!,
                    onTap: () {
                      _navigateToEditCustomer();
                    },
                  ),
                  const SizedBox(width: 8),
                  _buildActionButton(
                    label: 'Finansal İşlem',
                    color: Colors.grey[400]!,
                    textColor: Colors.grey[600]!,
                    onTap: () {
                      // Finansal işlem şimdilik inaktif
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Finansal işlem özelliği yakında eklenecek'),
                          backgroundColor: Colors.orange,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required String label,
    required Color color,
    Color textColor = Colors.white,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          border: color == Colors.white
              ? Border.all(color: Colors.grey[300]!)
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
      ),
    );
  }

  Future<void> _showDeleteCustomerDialog() async {
    final confirmed = await AppDialog.showConfirm(
      context: context,
      title: 'Müşteriyi Sil',
      message: 'Bu müşteriyi silmek istediğinizden emin misiniz? Bu işlem geri alınamaz.',
      confirmLabel: 'Sil',
      cancelLabel: 'İptal',
      icon: Icons.delete_outline,
      iconColor: Colors.red,
    );

    if (confirmed == true && mounted) {
      await _deleteCustomer();
    }
  }

  Future<void> _deleteCustomer() async {
    BuildContext? dialogContext;
    
    try {
      // Loading göster
      if (mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (dialogBuildContext) {
            dialogContext = dialogBuildContext;
            return WillPopScope(
              onWillPop: () async => false,
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            );
          },
        );
      }

      // API çağrısı yap
      final result = await _repository.deleteCustomer(widget.customerId);

      // Loading dialog'u güvenli şekilde kapat
      if (mounted && dialogContext != null) {
        try {
          if (Navigator.of(dialogContext!, rootNavigator: true).canPop()) {
            Navigator.of(dialogContext!, rootNavigator: true).pop();
          }
        } catch (e) {
          print('Dialog kapatma hatası: $e');
        }
      }

      if (mounted) {
        if (result?.success == true) {
          // Başarı mesajı göster
          await AppDialog.showSuccess(
            context: context,
            title: 'Başarılı',
            message: 'Müşteri başarıyla silindi',
            confirmLabel: 'Tamam',
          );
          
          // Geri dön
          if (mounted && context.canPop()) {
            context.pop();
          }
        } else {
          // Hata mesajını göster
          final errorMessage = result?.message ?? 'Müşteri silinirken bir hata oluştu';
          await AppDialog.showError(
            context: context,
            title: 'Hata',
            message: errorMessage,
            confirmLabel: 'Tamam',
          );
        }
      }
    } catch (e) {
      // Loading dialog'u güvenli şekilde kapat
      if (mounted && dialogContext != null) {
        try {
          if (Navigator.of(dialogContext!, rootNavigator: true).canPop()) {
            Navigator.of(dialogContext!, rootNavigator: true).pop();
          }
        } catch (e2) {
          print('Dialog kapatma hatası: $e2');
        }
      }
      
      if (mounted) {
        await AppDialog.showError(
          context: context,
          title: 'Hata',
          message: 'Bir hata oluştu: ${e.toString()}',
          confirmLabel: 'Tamam',
        );
      }
    }
  }

  void _navigateToEditCustomer() {
    // Müşteri düzenleme sayfasına git
    context.push('/edit-customer/${widget.customerId}');
  }

  Widget _buildBasicInfoCard() {
    if (_customerDetail == null) return const SizedBox();

    final customer = _customerDetail!;
    final isActive = customer['is_active'] as bool? ?? false;
    final typeLabel = customer['type_label'] as String? ?? 'Müşteri';
    final fullName = customer['full_name'] as String? ?? '';
    final identityNumber = customer['identity_number'] as String? ?? '';
    final id = customer['id'] as int? ?? widget.customerId;
    final currencyPreference = customer['currency_preference_for_calculations'] as String? ?? '';
    final currencyLabel = _formatCurrencyPreference(currencyPreference);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Temel Bilgiler',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: isActive ? Colors.green[100] : Colors.red[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      isActive ? 'Aktif' : 'Pasif',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isActive ? Colors.green[700] : Colors.red[700],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      typeLabel,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[700],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoRow('İsim Soyisim', fullName.isNotEmpty ? fullName : '-'),
                    const SizedBox(height: 12),
                    _buildInfoRow(
                      'TC Kimlik Numarası',
                      identityNumber.isNotEmpty ? identityNumber : '-',
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoRow(
                      'Para Birimi Hesaplama Tercihi',
                      currencyLabel,
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow('ID', id.toString()),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildBalanceCard() {
    final balance = _getBalance();
    final isDebt = balance < 0;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2E7D32),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.account_balance_wallet,
              color: Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Toplam Bakiye',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _formatCurrency(balance.abs()),
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isDebt ? 'Müşterinin Borcu' : 'Müşterinin Alacağı',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCards() {
    final totalCollection = _getTotalCollection();
    final totalPayment = _getTotalPayment();

    return Row(
      children: [
        Expanded(
          child: _buildSummaryCard(
            icon: Icons.trending_up,
            title: 'Toplam Tahsilat',
            amount: totalCollection,
            subtitle: 'Son 30 Günde ${_formatCurrency(totalCollection)}',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildSummaryCard(
            icon: Icons.receipt,
            title: 'Toplam Ödeme',
            amount: totalPayment,
            subtitle: 'Son 30 Günde ${_formatCurrency(totalPayment)}',
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard({
    required IconData icon,
    required String title,
    required double amount,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF2E7D32), size: 24),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _formatCurrency(amount),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey[600],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionHistory() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Müşteri İşlem Geçmişi',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 16),
        // Arama ve Filtre (Müşteri listeleme sayfasındaki gibi)
        _buildSearchBar(),
        const SizedBox(height: 16),
        // İşlem Listesi Başlıkları
        _buildTransactionHeader(),
        const SizedBox(height: 8),
        // İşlem Listesi
        _isLoadingTransactions
            ? const Center(
                child: Padding(
                  padding: EdgeInsets.all(32.0),
                  child: CircularProgressIndicator(),
                ),
              )
            : _displayedTransactions.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32.0),
                      child: Text(
                        'İşlem bulunamadı',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  )
                : Column(
                    children: [
                      ..._displayedTransactions.map((transaction) => _buildTransactionItem(transaction)),
                      // Daha Fazla Göster Butonu
                      if (_displayedCount < _allTransactions.length)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: GestureDetector(
                            onTap: _loadMoreTransactions,
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Daha Fazla Göster',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Icon(
                                    Icons.keyboard_arrow_down,
                                    color: Colors.grey[700],
                                    size: 20,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Row(
      children: [
        // Search Bar
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.search,
                  size: 20,
                  color: Colors.grey[600],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Ara',
                      hintStyle: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                      filled: true,
                      fillColor: Colors.transparent,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                    ),
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Filter Icon
        GestureDetector(
          onTap: () {
            // TODO: Filter modalı aç
          },
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              Icons.filter_list,
              size: 20,
              color: Colors.grey[600],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              'Satış Numarası',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: Text(
              'Durum',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: Text(
              'Ödeme Yöntemi',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: Text(
              'Tutar',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(ListRetailSalesModel transaction) {
    final saleNumber = transaction.saleNumber;
    final status = transaction.status;
    final statusLabel = status == 'completed' ? 'Tamamlandı' : status == 'pending' ? 'Beklemede' : status;
    final paymentMethod = transaction.paymentStatus == 'paid' ? 'Ödendi' : transaction.paymentStatus == 'unpaid' ? 'Ödenmedi' : 'Nakit';
    final amountValue = double.tryParse(transaction.totalAmount.replaceAll(',', '.')) ?? 0.0;
    final isPositive = amountValue >= 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              saleNumber.toString(),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: status == 'completed' ? Colors.green[100] : Colors.orange[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                statusLabel,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: status == 'completed' ? Colors.green[700] : Colors.orange[700],
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Expanded(
            child: Text(
              paymentMethod.toString(),
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Text(
              _formatCurrency(amountValue.abs()),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: isPositive ? const Color(0xFF2E7D32) : Colors.blue,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}

