import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/features/Retail/data/repositories/retail_repository.dart';
import 'package:synclist/src/widgets/app_dialog.dart';
import 'package:synclist/src/features/Customer/presentation/widgets/financial_transaction_selection_sheet.dart';
import 'package:intl/intl.dart';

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
  List<Map<String, dynamic>> _allTransactions = [];
  List<Map<String, dynamic>> _displayedTransactions = [];
  Map<String, dynamic>? _summary;
  bool _isLoading = true;
  bool _isLoadingTransactions = false;
  bool _isLoadingMore = false;
  bool _hasError = false;
  String? _errorMessage;
  final int _perPage = 20;
  int _retailSalesPage = 1;
  int _financialTransactionsPage = 1;
  bool _hasMoreRetailSales = true;
  bool _hasMoreFinancialTransactions = true;

  @override
  void initState() {
    super.initState();
    _loadCustomerData();
    _searchController.addListener(_onSearchChanged);
    _scrollController.addListener(_onScroll);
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

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      if ((_hasMoreRetailSales || _hasMoreFinancialTransactions) &&
        !_isLoadingMore &&
        !_isLoadingTransactions &&
        !_isLoading) {
        _loadMoreTransactions();
      }
    }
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
      final now = DateTime.now();
      final thirtyDaysAgo = now.subtract(const Duration(days: 30));

      final result = await _retailRepository.getListRetailSales(
        'desc',
        null,
        1,
        100,
        '',
        'sale_date',
      );

      if (result?.success == true && result?.data != null) {
        final sales = result!.data!;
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
    }
  }

  Future<void> _loadTransactions({bool loadMore = false}) async {
    if (loadMore) {
      setState(() {
        _isLoadingMore = true;
      });
    } else {
      setState(() {
        _isLoadingTransactions = true;
        _retailSalesPage = 1;
        _financialTransactionsPage = 1;
        _hasMoreRetailSales = true;
        _hasMoreFinancialTransactions = true;
        _allTransactions = [];
      });
    }

    try {
      List<Map<String, dynamic>> newTransactions = [];

      if (_hasMoreRetailSales) {
        print('🔍 [CustomerDetailPage] Loading retail sales (page $_retailSalesPage)...');
        try {
          final retailSalesResult = await _retailRepository.getListRetailSales(
            'desc',
            null,
            _retailSalesPage,
            _perPage,
            '',
            'sale_date',
          );

          if (retailSalesResult?.success == true && retailSalesResult?.data != null) {
            final allSales = retailSalesResult!.data!;
            final filteredSales = allSales.where((sale) {
              return sale.customerId == widget.customerId;
            }).toList();

            print('✅ [CustomerDetailPage] Found ${filteredSales.length} retail sales for customer ${widget.customerId}');
            for (var sale in filteredSales) {
              newTransactions.add({
                'type': 'retail_sale',
                'id': sale.id,
                'transaction_number': sale.saleNumber.toString(),
                'sale_number': sale.saleNumber.toString(),
                'amount': double.tryParse(sale.totalAmount.replaceAll(',', '.')) ?? 0.0,
                'formatted_amount': sale.totalAmount,
                'status': sale.status,
                'payment_status': sale.paymentStatus,
                'date': sale.saleDate.toIso8601String(),
                'description': 'Perakende Satış',
              });
            }

            _hasMoreRetailSales = filteredSales.length == _perPage;
            if (_hasMoreRetailSales) {
              _retailSalesPage++;
            }
          } else {
            _hasMoreRetailSales = false;
          }
        } catch (e) {
          print('❌ ERROR loading retail sales: $e');
          _hasMoreRetailSales = false;
        }
      }

      if (_hasMoreFinancialTransactions) {
        print('🔍 [CustomerDetailPage] Loading financial transactions (page $_financialTransactionsPage)...');
        try {
          final transactionsResult = await _repository.getListFinancialTransactions(
            customerId: widget.customerId,
            direction: 'desc',
            page: _financialTransactionsPage,
            perPage: _perPage,
          );

          if (transactionsResult?.success == true && transactionsResult?.data != null) {
            final transactions = transactionsResult!.data!;
            print('✅ [CustomerDetailPage] Found ${transactions.length} financial transactions');

            for (var transaction in transactions) {
              if (transaction is Map<String, dynamic>) {
                final normalizedTransaction = _normalizeTransaction(transaction);
                if (normalizedTransaction != null) {
                  newTransactions.add(normalizedTransaction);
                }
              }
            }

            _hasMoreFinancialTransactions = transactions.length == _perPage;
            if (_hasMoreFinancialTransactions) {
              _financialTransactionsPage++;
            }
          } else {
            _hasMoreFinancialTransactions = false;
          }
        } catch (e) {
          print('❌ ERROR loading financial transactions: $e');
          _hasMoreFinancialTransactions = false;
        }
      }

      if (loadMore) {
        _allTransactions.addAll(newTransactions);
      } else {
        _allTransactions = newTransactions;
      }

      print('🔍 [CustomerDetailPage] Total transactions: ${_allTransactions.length} (${_allTransactions.where((t) => t['type'] == 'retail_sale').length} retail sales + ${_allTransactions.where((t) => t['type'] == 'financial_transaction').length} financial)');

      _allTransactions.sort((a, b) {
        final dateA = _getTransactionDate(a);
        final dateB = _getTransactionDate(b);
        return dateB.compareTo(dateA);
      });

      _filterAndDisplayTransactions();
    } catch (e, stackTrace) {
      print('❌ ERROR loading transactions: $e');
      print('❌ Stack trace: $stackTrace');
      if (!loadMore) {
        setState(() {
          _allTransactions = [];
          _displayedTransactions = [];
        });
      }
    } finally {
      setState(() {
        _isLoadingTransactions = false;
        _isLoadingMore = false;
      });
    }
  }

  void _loadMoreTransactions() {
    _loadTransactions(loadMore: true);
  }

  Map<String, dynamic>? _normalizeTransaction(Map<String, dynamic> transaction) {
    try {
      final transactionType = transaction['transaction_type'] as String?;
      final referenceableType = transaction['referenceable_type'] as String?;
      final saleNumber = transaction['sale_number'];

      print('🔍 [Normalize] Transaction analysis:');
      print('   transaction_type: $transactionType');
      print('   referenceable_type: $referenceableType');
      print('   sale_number: $saleNumber');
      print('   id: ${transaction['id']}');

      if (transactionType != null) {
        final amount = _parseAmount(transaction['amount']);
        final isExpense = transactionType == 'expense';

        print('✅ [Normalize] Financial transaction detected (type: $transactionType)');

        return {
          'type': 'financial_transaction',
          'id': transaction['id'],
          'transaction_number': transaction['id']?.toString() ?? '',
          'sale_number': transaction['id']?.toString() ?? '',
          'amount': isExpense ? -amount : amount,
          'formatted_amount': transaction['formatted_amount'] ?? _formatAmount(amount),
          'status': transaction['status'] ?? 'completed',
          'payment_status': transaction['status'] ?? 'completed',
          'payment_method': transaction['payment_method_type_label'] ?? transaction['payment_method_type'] ?? '',
          'date': _parseDate(transaction['transaction_date'] ?? transaction['created_at']),
          'description': transaction['description'] ?? transaction['transaction_type_label'] ?? 'Finansal İşlem',
          'transaction_type': transactionType,
          'transaction_type_label': transaction['transaction_type_label'] ?? '',
        };
      }

      if (saleNumber != null) {
        print('✅ [Normalize] Retail sale detected (sale_number: $saleNumber)');
        return {
          'type': 'retail_sale',
          'id': transaction['id'] ?? transaction['sale_id'],
          'transaction_number': saleNumber.toString(),
          'sale_number': saleNumber.toString(),
          'amount': _parseAmount(transaction['total_amount'] ?? transaction['amount']),
          'formatted_amount': transaction['formatted_total_amount'] ?? transaction['formatted_amount'] ?? _formatAmount(_parseAmount(transaction['total_amount'] ?? transaction['amount'])),
          'status': transaction['status'] ?? 'completed',
          'payment_status': transaction['payment_status'] ?? 'paid',
          'date': _parseDate(transaction['sale_date'] ?? transaction['created_at']),
          'description': transaction['notes'] ?? 'Perakende Satış',
        };
      }

      if (referenceableType != null) {
        print('✅ [Normalize] Financial transaction detected (referenceable_type: $referenceableType)');
        final amount = _parseAmount(transaction['amount'] ?? 0);
        return {
          'type': 'financial_transaction',
          'id': transaction['id'],
          'transaction_number': transaction['id']?.toString() ?? '',
          'sale_number': transaction['id']?.toString() ?? '',
          'amount': amount,
          'formatted_amount': transaction['formatted_amount'] ?? _formatAmount(amount),
          'status': transaction['status'] ?? 'completed',
          'payment_status': transaction['status'] ?? 'completed',
          'payment_method': transaction['payment_method_type_label'] ?? transaction['payment_method_type'] ?? '',
          'date': _parseDate(transaction['transaction_date'] ?? transaction['created_at']),
          'description': transaction['description'] ?? transaction['transaction_type_label'] ?? 'Finansal İşlem',
          'transaction_type': null,
          'transaction_type_label': transaction['transaction_type_label'] ?? '',
        };
      }

      if (transaction['id'] != null) {
        print('⚠️ [Normalize] Unknown type, defaulting to retail_sale');
        final fallbackNumber = transaction['sale_number']?.toString() ?? transaction['id']?.toString() ?? '';
        return {
          'type': 'retail_sale',
          'id': transaction['id'],
          'transaction_number': fallbackNumber,
          'sale_number': fallbackNumber,
          'amount': _parseAmount(transaction['total_amount'] ?? transaction['amount'] ?? 0),
          'formatted_amount': transaction['formatted_total_amount'] ?? transaction['formatted_amount'] ?? _formatAmount(_parseAmount(transaction['total_amount'] ?? transaction['amount'] ?? 0)),
          'status': transaction['status'] ?? 'completed',
          'payment_status': transaction['payment_status'] ?? 'paid',
          'date': _parseDate(transaction['sale_date'] ?? transaction['created_at']),
          'description': transaction['notes'] ?? 'İşlem',
        };
      }

      print('❌ [Normalize] Transaction normalize edilemedi - gerekli alanlar eksik');
      return null;
    } catch (e, stackTrace) {
      print('❌ ERROR normalizing transaction: $e');
      print('❌ Stack trace: $stackTrace');
      print('   Transaction data: $transaction');
      return null;
    }
  }

  DateTime _getTransactionDate(Map<String, dynamic> transaction) {
    final dateStr = transaction['date'] as String?;
    if (dateStr != null) {
      try {
        return DateTime.parse(dateStr);
      } catch (e) {
        try {
          return DateFormat('dd.MM.yyyy').parse(dateStr);
        } catch (e2) {
          return DateTime.now();
        }
      }
    }
    return DateTime.now();
  }

  double _parseAmount(dynamic amount) {
    if (amount == null) return 0.0;
    if (amount is num) return amount.toDouble();
    if (amount is String) {
      final cleaned = amount.replaceAll(RegExp(r'[^\d.,-]'), '').replaceAll(',', '.');
      return double.tryParse(cleaned) ?? 0.0;
    }
    return 0.0;
  }

  String _formatAmount(double amount) {
    return '₺${amount.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  String _parseDate(dynamic date) {
    if (date == null) return DateTime.now().toIso8601String();
    if (date is DateTime) return date.toIso8601String();
    if (date is String) {
      try {
        return DateTime.parse(date).toIso8601String();
      } catch (e) {
        return date;
      }
    }
    return DateTime.now().toIso8601String();
  }

  void _filterAndDisplayTransactions() {
    final searchQuery = _searchController.text.trim().toLowerCase();
    List<Map<String, dynamic>> filtered = _allTransactions;
    if (searchQuery.isNotEmpty) {
      filtered = _allTransactions.where((transaction) {
        final transactionNumber = (transaction['transaction_number'] ?? transaction['sale_number'] ?? '').toString().toLowerCase();
        final amount = (transaction['formatted_amount'] ?? '').toString().toLowerCase();
        final status = (transaction['status'] ?? '').toString().toLowerCase();
        final paymentStatus = (transaction['payment_status'] ?? '').toString().toLowerCase();
        final description = (transaction['description'] ?? '').toString().toLowerCase();

        return transactionNumber.contains(searchQuery) ||
          amount.contains(searchQuery) ||
          status.contains(searchQuery) ||
          paymentStatus.contains(searchQuery) ||
          description.contains(searchQuery);
      }).toList();
    }

    setState(() {
      _displayedTransactions = filtered;
    });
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
    return '${amount.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')} ₺';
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
                  Text(
                    _errorMessage ?? 'Bir hata oluştu',
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loadCustomerData,
                    child: const Text(
                      'Yeniden Dene',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                ],
              ),
            )
            : Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      await _loadCustomerData();
                    },
                    color: const Color(0xFF2E7D32),
                    child: SingleChildScrollView(
                      controller: _scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildBasicInfoCard(),
                          const SizedBox(height: 16),
                          _buildBalanceCard(),
                          const SizedBox(height: 16),
                          _buildSummaryCards(),
                          const SizedBox(height: 24),
                          _buildTransactionHistory(),
                          const SizedBox(height: 100),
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
          GestureDetector(
            onTap: () => context.pop(),
            child: const Icon(Icons.arrow_back, color: Colors.black87),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildActionButton(
                    label: 'Müşteri Düzenle',
                    color: Colors.white,
                    textColor: Colors.grey[700]!,
                    onTap: () {
                      _navigateToEditCustomer();
                    },
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      _showFinancialTransactionSelection();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color(0xFF2E7D32),
                          width: 1,
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          'Finansal İşlem Yap',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF2E7D32),
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  _buildActionButton(
                    label: 'Müşteri Sil',
                    color: Colors.red,
                    onTap: () {
                      _showDeleteCustomerDialog();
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
            fontFamily: 'Inter',
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: textColor,
            letterSpacing: -0.2,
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

      final result = await _repository.deleteCustomer(widget.customerId);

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
          await AppDialog.showSuccess(
            context: context,
            title: 'Başarılı',
            message: 'Müşteri başarıyla silindi',
            confirmLabel: 'Tamam',
          );

          if (mounted && context.canPop()) {
            context.pop();
          }
        } else {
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
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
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
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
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
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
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
            fontFamily: 'Inter',
            letterSpacing: -0.2,
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'Inter',
            letterSpacing: -0.2,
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
    final isDebt = balance > 0;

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
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _formatCurrency(balance.abs()),
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isDebt ? 'Müşterinin Borcu' : 'Müşterinin Alacağı',
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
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
              fontFamily: 'Inter',
              letterSpacing: -0.2,
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _formatCurrency(amount),
            style: const TextStyle(
              fontFamily: 'Inter',
              letterSpacing: -0.2,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              fontFamily: 'Inter',
              letterSpacing: -0.2,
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
            fontFamily: 'Inter',
            letterSpacing: -0.2,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 16),
        _buildSearchBar(),
        const SizedBox(height: 16),
        _buildTransactionHeader(),
        const SizedBox(height: 8),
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
                        style: TextStyle(
                          color: Colors.grey,
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                        ),
                      ),
                    ),
                  )
                : Column(
                    children: [
                      ..._displayedTransactions.map((transaction) => _buildTransactionItem(transaction)),
                      if (_isLoadingMore)
                        const Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Center(
                            child: CircularProgressIndicator(),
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
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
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
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              'İşlem Tarihi',
              style: TextStyle(
                fontFamily: 'Inter',
                letterSpacing: -0.2,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: Text(
              'Durum',
              style: TextStyle(
                fontFamily: 'Inter',
                letterSpacing: -0.2,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: Text(
              'Ödeme',
              style: TextStyle(
                fontFamily: 'Inter',
                letterSpacing: -0.2,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: Text(
              'Tutar',
              style: TextStyle(
                fontFamily: 'Inter',
                letterSpacing: -0.2,
                fontSize: 11,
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

  Widget _buildTransactionItem(Map<String, dynamic> transaction) {
    final transactionType = transaction['type'] as String?;
    final transactionNumber = transaction['transaction_number'] ?? transaction['sale_number'] ?? '';
    final transactionDate = transaction['date'];
    final formattedDate = transactionDate != null
        ? DateFormat('dd/MM/yyyy HH:mm').format(DateTime.parse(transactionDate.toString()))
        : '-';
    final status = transaction['status'] ?? 'completed';
    final statusLabel = status == 'completed' ? 'Tamamlandı' : status == 'pending' ? 'Beklemede' : status.toString();
    final paymentMethod = transaction['payment_method'] ??
        (transaction['payment_status'] == 'paid'
            ? 'Ödendi'
            : transaction['payment_status'] == 'unpaid'
                ? 'Ödenmedi'
                : 'Nakit');
    final amountValue = transaction['amount'] is num
        ? (transaction['amount'] as num).toDouble()
        : double.tryParse(transaction['amount']?.toString() ?? '0') ?? 0.0;
    final isPositive = amountValue >= 0;
    final transactionId = transaction['id'];

    return GestureDetector(
      onTap: () {
        if (transactionId != null) {
          if (transactionType == 'retail_sale') {
            context.push('/retail-sale-detail/$transactionId');
          } else if (transactionType == 'financial_transaction') {
            context.push('/financial-transaction-detail/$transactionId');
          }
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(10),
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
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    formattedDate,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '#${transactionNumber.toString()}',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                      fontSize: 10,
                      color: Colors.grey[500],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (transactionType == 'financial_transaction' && transaction['transaction_type_label'] != null)
                    Text(
                      transaction['transaction_type_label'].toString(),
                      style: TextStyle(
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                        fontSize: 9,
                        color: Colors.grey[500],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: status == 'completed' ? Colors.green[100] : Colors.orange[100],
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  statusLabel,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    color: status == 'completed' ? Colors.green[700] : Colors.orange[700],
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: Text(
                paymentMethod.toString(),
                style: TextStyle(
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                  fontSize: 10,
                  color: Colors.grey[700],
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: Text(
                _formatCurrency(amountValue.abs()),
                style: TextStyle(
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: isPositive ? const Color(0xFF2E7D32) : Colors.red,
                ),
                textAlign: TextAlign.right,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.chevron_right,
              color: Colors.grey[400],
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  void _showFinancialTransactionSelection() {
    final customerName = _customerDetail?['full_name'] as String? ?? 'Müşteri';
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FinancialTransactionSelectionSheet(
        customerId: widget.customerId,
        customerName: customerName,
        onTransactionSaved: () {
          _loadCustomerData();
        },
      ),
    );
  }
}
