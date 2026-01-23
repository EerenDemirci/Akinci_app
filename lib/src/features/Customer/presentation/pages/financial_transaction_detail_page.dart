import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';

class FinancialTransactionDetailPage extends StatefulWidget {
  final int transactionId;

  const FinancialTransactionDetailPage({
    super.key,
    required this.transactionId,
  });

  @override
  State<FinancialTransactionDetailPage> createState() => _FinancialTransactionDetailPageState();
}

class _FinancialTransactionDetailPageState extends State<FinancialTransactionDetailPage> {
  final FastSaleRepository _repository = FastSaleRepository();
  final ScrollController _scrollController = ScrollController();
  
  Map<String, dynamic>? _transactionDetail;
  bool _isLoading = true;
  bool _hasError = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadTransactionDetail();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadTransactionDetail() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final response = await _repository.getFinancialTransactionDetail(widget.transactionId);
      
      if (response?.success == true && response?.data != null) {
        setState(() {
          _transactionDetail = response!.data as Map<String, dynamic>;
          _isLoading = false;
        });
      } else {
        setState(() {
          _hasError = true;
          _errorMessage = response?.message ?? 'İşlem detayları yüklenemedi';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _hasError = true;
        _errorMessage = 'İşlem detayları yüklenirken bir hata oluştu: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return '-';
    try {
      // API'den gelen tarih formatını parse et
      if (dateStr.contains('T')) {
        final dateTime = DateTime.parse(dateStr);
        return DateFormat('dd.MM.yyyy HH:mm').format(dateTime);
      }
      return dateStr;
    } catch (e) {
      return dateStr;
    }
  }

  Color _getTransactionTypeColor(String? transactionType) {
    if (transactionType == 'expense') {
      return Colors.red;
    } else if (transactionType == 'income') {
      return Colors.green;
    }
    return Colors.grey;
  }

  Color _getStatusColor(String? status) {
    if (status == 'completed') {
      return Colors.green;
    } else if (status == 'pending') {
      return Colors.orange;
    }
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _hasError || _transactionDetail == null
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                        const SizedBox(height: 16),
                        Text(
                          _errorMessage ?? 'İşlem detayları yüklenemedi',
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 16,
                            color: Colors.grey,
                            letterSpacing: -0.2,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: _loadTransactionDetail,
                          child: const Text(
                            'Tekrar Dene',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 14,
                              letterSpacing: -0.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : Column(
                    children: [
                      // Header
                      _buildHeader(),
                      
                      // Content
                      Expanded(
                        child: RefreshIndicator(
                          onRefresh: () async {
                            await _loadTransactionDetail();
                          },
                          color: const Color(0xFF2E7D32),
                          child: SingleChildScrollView(
                            controller: _scrollController,
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // İki Kolonlu Bilgi Kartı
                                _buildInfoCard(),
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
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Geri Butonu
          GestureDetector(
            onTap: () => context.pop(),
            child: const Icon(Icons.arrow_back, color: Colors.black87, size: 24),
          ),
          const SizedBox(width: 16),
          // Başlık
          const Text(
            'İşlem Detayları',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard() {
    final transactionType = _transactionDetail!['transaction_type'] as String?;
    final transactionTypeLabel = _transactionDetail!['transaction_type_label'] as String? ?? 
                                 (transactionType == 'expense' ? 'Ödeme' : transactionType == 'income' ? 'Tahsilat' : 'İşlem');
    final customer = _transactionDetail!['customer'] as Map<String, dynamic>?;
    final customerName = customer?['full_name'] ?? customer?['name'] ?? '-';
    final amount = _transactionDetail!['formatted_amount'] as String? ?? 
                   '${_transactionDetail!['amount']} ${_transactionDetail!['currency_symbol'] ?? ''}';
    final transactionDate = _transactionDetail!['formatted_transaction_date'] as String? ?? 
                            _transactionDetail!['transaction_date'] as String?;
    final cashBox = _transactionDetail!['cash_box'] as Map<String, dynamic>?;
    final cashBoxName = cashBox?['name'] as String? ?? '-';
    final cashBoxCurrency = cashBox?['currency_label'] as String? ?? 
                           _transactionDetail!['currency_label'] as String? ?? '';
    final createdByUser = _transactionDetail!['created_by_user'] as Map<String, dynamic>?;
    final createdByName = createdByUser?['name'] as String? ?? '-';
    final createdAt = _transactionDetail!['formatted_created_at'] as String? ?? 
                     _transactionDetail!['created_at'] as String?;
    final paymentMethodLabel = _transactionDetail!['payment_method_type_label'] as String? ?? '-';
    final status = _transactionDetail!['status'] as String?;
    final statusLabel = _transactionDetail!['status_label'] as String? ?? 
                       (status == 'completed' ? 'Tamamlandı' : status == 'pending' ? 'Beklemede' : '-');
    final currencyLabel = _transactionDetail!['currency_label'] as String? ?? 'Türk Lirası';
    final exchangeRate = _transactionDetail!['exchange_rate'];
    final exchangeRateStr = exchangeRate != null 
        ? (exchangeRate is num ? exchangeRate.toStringAsFixed(6) : exchangeRate.toString())
        : '1,000000';
    final dueDate = _transactionDetail!['formatted_due_date'] as String? ?? 
                    _transactionDetail!['due_date'] as String?;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sol Kolon
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildInfoRow('İşlem Tipi', _buildTag(transactionTypeLabel, _getTransactionTypeColor(transactionType))),
                const SizedBox(height: 16),
                _buildInfoRow('Müşteri/Tedarikçi', _buildTag(customerName, Colors.green)),
                const SizedBox(height: 16),
                _buildInfoRow('Tutar', Text(
                  amount,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    letterSpacing: -0.2,
                  ),
                )),
                const SizedBox(height: 16),
                _buildInfoRow('İşlem Tarihi', Text(
                  _formatDate(transactionDate),
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: Colors.black87,
                    letterSpacing: -0.2,
                  ),
                )),
                const SizedBox(height: 16),
                _buildInfoRow('Kasa/Banka Hesabı', _buildTag(
                  cashBoxName.isNotEmpty && cashBoxCurrency.isNotEmpty 
                      ? '$cashBoxName ($cashBoxCurrency)'
                      : cashBoxName.isNotEmpty
                          ? cashBoxName
                          : '-',
                  Colors.green,
                )),
                const SizedBox(height: 16),
                _buildInfoRow('Oluşturan', Text(
                  createdAt != null && createdAt.isNotEmpty
                      ? '$createdByName (${_formatDate(createdAt)})'
                      : createdByName,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: Colors.black87,
                    letterSpacing: -0.2,
                  ),
                )),
              ],
            ),
          ),
          
          const SizedBox(width: 24),
          
          // Sağ Kolon
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildInfoRow('Ödeme Yöntemi', _buildTag(paymentMethodLabel, Colors.purple)),
                const SizedBox(height: 16),
                _buildInfoRow('Durum', _buildTag(statusLabel, _getStatusColor(status))),
                const SizedBox(height: 16),
                _buildInfoRow('Para Birimi', Text(
                  currencyLabel,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: Colors.black87,
                    letterSpacing: -0.2,
                  ),
                )),
                const SizedBox(height: 16),
                _buildInfoRow('Kur', Text(
                  exchangeRateStr,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: Colors.black87,
                    letterSpacing: -0.2,
                  ),
                )),
                const SizedBox(height: 16),
                _buildInfoRow('Vade Tarihi', Text(
                  dueDate != null && dueDate.isNotEmpty ? _formatDate(dueDate) : '-',
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: Colors.black87,
                    letterSpacing: -0.2,
                  ),
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, Widget value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 11,
            color: Colors.grey[500],
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 6),
        value,
      ],
    );
  }

  Widget _buildTag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}
