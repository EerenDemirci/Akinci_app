import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:synclist/src/features/Retail/data/models/retail_sales_detail_model.dart';
import 'package:synclist/src/features/Retail/data/repositories/retail_repository.dart';

class RetailSaleDetailPage extends StatefulWidget {
  final int saleId;

  const RetailSaleDetailPage({
    super.key,
    required this.saleId,
  });

  @override
  State<RetailSaleDetailPage> createState() => _RetailSaleDetailPageState();
}

class _RetailSaleDetailPageState extends State<RetailSaleDetailPage> {
  final RetailRepository _repository = RetailRepository();
  final ScrollController _scrollController = ScrollController();

  RetailSalesDetailModel? _saleDetail;
  bool _isLoading = true;
  bool _hasError = false;
  String? _errorMessage;

  int _selectedTabIndex = 0; // 0: Satış Detayları, 1: Ödeme Bilgileri

  @override
  void initState() {
    super.initState();
    _loadSaleDetail();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadSaleDetail() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final response = await _repository.getRetailSalesDetail(widget.saleId);

      if (response.success == true && response.data != null) {
        setState(() {
          _saleDetail = response.data!;
          _isLoading = false;
        });
      } else {
        setState(() {
          _hasError = true;
          _errorMessage = response.message ?? 'Satış detayları yüklenemedi';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _hasError = true;
        _errorMessage = 'Satış detayları yüklenirken bir hata oluştu: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _hasError || _saleDetail == null
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                        const SizedBox(height: 16),
                        Text(
                          _errorMessage ?? 'Satış detayları yüklenemedi',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: _loadSaleDetail,
                          child: const Text(
                            'Tekrar Dene',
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
                      // Scrollable Header
                      _buildHeader(),

                      // Content
                      Expanded(
                        child: RefreshIndicator(
                          onRefresh: () async {
                            await _loadSaleDetail();
                          },
                          color: const Color(0xFF2E7D32),
                          child: SingleChildScrollView(
                            controller: _scrollController,
                            physics: const AlwaysScrollableScrollPhysics(), // RefreshIndicator için gerekli
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Satış Bilgileri
                                _buildSalesInfo(),

                                const SizedBox(height: 24),

                                // Tab Switches
                                _buildTabSwitches(),

                                const SizedBox(height: 24),

                                // Tab Content
                                _selectedTabIndex == 0
                                    ? _buildSalesDetails()
                                    : _buildPaymentInfo(),

                                const SizedBox(height: 24),

                                // Toplam
                                _buildTotalSection(),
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
                  _buildHeaderButton(
                    icon: Icons.print,
                    label: 'Fişi Yazdır',
                    onTap: () {
                      // TODO: Fiş yazdır
                    },
                  ),
                  const SizedBox(width: 8),
                  _buildHeaderButton(
                    icon: Icons.cancel,
                    label: 'Satışı İptal Et',
                    color: Colors.red,
                    textColor: const Color.fromARGB(255, 255, 255, 255),
                    onTap: () {
                      // TODO: Satış iptal
                    },
                  ),
                  const SizedBox(width: 8),
                  _buildHeaderButton(
                    icon: Icons.receipt,
                    label: 'Fatura Oluştur',
                    onTap: () {
                      // TODO: Fatura oluştur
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

  Widget _buildHeaderButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? color,
    Color? textColor,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color ?? Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.grey[300]!,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: textColor ?? Colors.black87),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: textColor ?? Colors.black87,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSalesInfo() {
    if (_saleDetail == null) return const SizedBox.shrink();

    final customer = _saleDetail!.customer;
    final user = _saleDetail!.user;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Satış Bilgileri',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Sol Kolon
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoItem(
                      'Müşteri',
                      customer.fullName,
                      isHighlight: true,
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E7D32),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        customer.typeLabel,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildInfoItem(
                      'Şube',
                      'Şube #${_saleDetail!.branchId}',
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              // Sağ Kolon
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoItem(
                      'Kasiyer',
                      user.name,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      user.email,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildInfoItem(
                      'Satış Tarihi',
                      _formatDateTime(_saleDetail!.saleDate),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String label, String value, {bool isHighlight = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: isHighlight ? 16 : 14,
            fontWeight: isHighlight ? FontWeight.bold : FontWeight.w600,
            color: isHighlight ? const Color(0xFF2E7D32) : Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
      ],
    );
  }

  Widget _buildTabSwitches() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedTabIndex = 0;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _selectedTabIndex == 0 ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: _selectedTabIndex == 0
                      ? [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  'Satış Detayları',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: _selectedTabIndex == 0 ? FontWeight.w600 : FontWeight.normal,
                    color: _selectedTabIndex == 0 ? Colors.black87 : Colors.grey[600],
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedTabIndex = 1;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _selectedTabIndex == 1 ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: _selectedTabIndex == 1
                      ? [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  'Ödeme Bilgileri',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: _selectedTabIndex == 1 ? FontWeight.w600 : FontWeight.normal,
                    color: _selectedTabIndex == 1 ? Colors.black87 : Colors.grey[600],
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSalesDetails() {
    if (_saleDetail == null || _saleDetail!.items.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(32),
        child: Center(
          child: Text(
            'Satış kalemi bulunamadı',
            style: TextStyle(
              color: Colors.grey[600],
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Satış Kalemleri',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Bu satışa ait tüm ürünleri ve hizmetleri görüntüleyin.',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 16),
        // Table Header
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              SizedBox(width: 30, child: _buildTableHeaderText('#')),
              Expanded(flex: 3, child: _buildTableHeaderText('Ürün')),
              Expanded(flex: 2, child: _buildTableHeaderText('Miktar')),
              Expanded(flex: 2, child: _buildTableHeaderText('Birim Fiyat')),
              Expanded(flex: 2, child: _buildTableHeaderText('KDV')),
              Expanded(flex: 2, child: _buildTableHeaderText('Toplam', alignRight: true)),
            ],
          ),
        ),
        const SizedBox(height: 8),
        // Table Rows
        ..._saleDetail!.items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          return _buildSalesItemRow(index + 1, item);
        }),
      ],
    );
  }

  Widget _buildTableHeaderText(String text, {bool alignRight = false}) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: Colors.grey[700],
        fontFamily: 'Inter',
        letterSpacing: -0.2,
      ),
      textAlign: alignRight ? TextAlign.right : TextAlign.left,
    );
  }

  Widget _buildSalesItemRow(int index, Item item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 30,
            child: Text(
              '$index',
              style: const TextStyle(
                fontSize: 13,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              item.productName,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2E7D32),
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              '${item.quantity}',
              style: const TextStyle(
                fontSize: 13,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              _formatCurrency(item.unitPrice.toDouble()),
              style: const TextStyle(
                fontSize: 13,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              ' ${item.taxRate}%',
              style: const TextStyle(
                fontSize: 13,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              _formatCurrency(item.totalItemPrice.toDouble()),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentInfo() {
    if (_saleDetail == null) return const SizedBox.shrink();

    final transactions = _saleDetail!.financialTransactions;

    if (transactions.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(32),
        child: Center(
          child: Text(
            'Ödeme bilgisi bulunamadı',
            style: TextStyle(
              color: Colors.grey[600],
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ödeme Bilgileri',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Bu satış için yapılan ödemeleri görüntüleyin',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 16),
        // Table Header
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Expanded(flex: 2, child: _buildTableHeaderText('İşlem No')),
              Expanded(flex: 2, child: _buildTableHeaderText('Tarih')),
              Expanded(flex: 2, child: _buildTableHeaderText('Ödeme Yöntemi')),
              Expanded(flex: 2, child: _buildTableHeaderText('Durum')),
              Expanded(flex: 2, child: _buildTableHeaderText('Tutar', alignRight: true)),
            ],
          ),
        ),
        const SizedBox(height: 8),
        // Table Rows
        ...transactions.map((transaction) => _buildPaymentRow(transaction)),
      ],
    );
  }

  Widget _buildPaymentRow(FinancialTransaction transaction) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              transaction.id.toString(),
              style: const TextStyle(
                fontSize: 13,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              transaction.formattedTransactionDate,
              style: const TextStyle(
                fontSize: 13,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                transaction.paymentMethodTypeLabel,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.blue[700],
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                transaction.statusLabel,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.green[700],
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              transaction.formattedAmount,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalSection() {
    if (_saleDetail == null) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          _buildTotalRow('Ara Toplam', _saleDetail!.subtotalAmount.toDouble()),
          const SizedBox(height: 12),
          _buildTotalRow('İndirim (KDV Hariç)', _saleDetail!.totalDiscountExclusive.toDouble()),
          const SizedBox(height: 12),
          _buildTotalRow('KDV', _saleDetail!.taxAmount.toDouble()),
          const Divider(height: 24),
          _buildTotalRow('Genel Toplam', _saleDetail!.totalAmount.toDouble(), isBold: true),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF2E7D32),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'Ödendi',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ),SizedBox(height: 50),
        ],
      ),
    );
  }

  Widget _buildTotalRow(String label, double amount, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isBold ? 16 : 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        Text(
          _formatCurrency(amount),
          style: TextStyle(
            fontSize: isBold ? 16 : 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
      ],
    );
  }

  String _formatCurrency(double amount) {
    return '${amount.toStringAsFixed(2)} ${_saleDetail?.currencySymbol ?? '₺'}';
  }

  String _formatDateTime(DateTime dateTime) {
    return DateFormat('dd.MM.yyyy HH:mm').format(dateTime);
  }
}

