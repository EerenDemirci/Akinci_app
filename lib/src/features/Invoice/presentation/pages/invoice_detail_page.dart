import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:synclist/src/features/Accounting/data/models/invoice_purchase_model.dart';
import 'package:synclist/src/features/Invoice/data/repositories/invoice_repository.dart';
import 'package:intl/intl.dart';
import 'package:synclist/src/widgets/app_dialog.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:share_plus/share_plus.dart';
import 'package:cross_file/cross_file.dart';

class InvoiceDetailPage extends StatefulWidget {
  final int invoiceId;

  const InvoiceDetailPage({
    super.key,
    required this.invoiceId,
  });

  @override
  State<InvoiceDetailPage> createState() => _InvoiceDetailPageState();
}

class _InvoiceDetailPageState extends State<InvoiceDetailPage> {
  final InvoiceRepository _repository = InvoiceRepository();
  InvoicePurchaseModel? _invoice;
  bool _isLoading = true;
  bool _hasError = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadInvoiceDetail();
  }

  Future<void> _loadInvoiceDetail() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final result = await _repository.getInvoiceDetail(widget.invoiceId);
      
      if (result?.success == true && result?.data != null) {
        print('📦 [InvoiceDetailPage] Fatura yüklendi:');
        print('   Items sayısı: ${result!.data!.items.length}');
        if (result.data!.items.isNotEmpty) {
          print('   İlk item: ${result.data!.items.first.productName}');
        }
        setState(() {
          _invoice = result.data;
          _isLoading = false;
        });
      } else {
        setState(() {
          _hasError = true;
          _errorMessage = result?.message ?? 'Fatura detayı getirilemedi';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _hasError = true;
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  String _formatCurrency(double amount) {
    return '₺${amount.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}';
  }

  String _formatDate(String? date) {
    if (date == null || date.isEmpty) return '-';
    try {
      final parsed = DateTime.parse(date);
      return DateFormat('dd.MM.yyyy').format(parsed);
    } catch (e) {
      return date;
    }
  }

  String _formatDateTime(String? date, String? time) {
    if (date == null || date.isEmpty) return '-';
    try {
      final dateParsed = DateTime.parse(date);
      String dateStr = DateFormat('dd.MM.yyyy').format(dateParsed);
      if (time != null && time.isNotEmpty) {
        return '$dateStr $time';
      }
      return dateStr;
    } catch (e) {
      return date;
    }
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
                          onPressed: _loadInvoiceDetail,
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
                : _invoice == null
                    ? const Center(
                        child: Text(
                          'Fatura bulunamadı',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                      )
                    : Column(
                        children: [
                          // Üst Kısım - Başlık ve Eylem Butonları
                          _buildHeader(),

                          // İçerik
                          Expanded(
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Fatura Bilgileri
                                  _buildInvoiceInfo(),

                                  const SizedBox(height: 24),

                                  // Toplam
                                  _buildTotalSection(),

                                  const SizedBox(height: 24),

                                  // Satış Bilgileri
                                  _buildSalesInfo(),

                                  const SizedBox(height: 24),

                                  // Fatura Kalemleri
                                  _buildInvoiceItems(),

                                  const SizedBox(height: 24),

                                  // Fatura Gönder Butonu
                                  _buildSendInvoiceButton(),
                                  
                                  // NavBar için alt boşluk
                                  const SizedBox(height: 50),
                                ],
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
            child: const Icon(Icons.arrow_back, color: Color(0xFF2E7D32)),
          ),
          const SizedBox(width: 16),


          // Eylem Butonları - Kaydırılabilir
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  // PDF İndir
                  _buildActionButton(
                    icon: Icons.picture_as_pdf,
                    label: 'Fatura İndir (PDF)',
                    color: Colors.red,
                    borderColor: Colors.red,
                    onTap: () {
                      _downloadPDF();
                    },
                  ),
                  const SizedBox(width: 8),
                  // Fiş İndir - Sadece satış faturalarında göster (alış faturalarında gizle)
                  if (_invoice != null && _invoice!.type.value == 'SATIS')
                    ...[
                      _buildActionButton(
                        icon: Icons.receipt,
                        label: 'Fiş İndir (PDF)',
                        color: Colors.white,
                        borderColor: const Color(0xFF2E7D32),
                        textColor: const Color(0xFF2E7D32),
                        onTap: () {
                          _downloadReceipt();
                        },
                      ),
                      const SizedBox(width: 8),
                    ],
                  // XML İndir
                  _buildActionButton(
                    icon: Icons.code,
                    label: 'XML İndir (UBL)',
                    color: Colors.white,
                    borderColor: Colors.orange,
                    textColor: Colors.orange,
                    onTap: () {
                      _downloadXML();
                    },
                  ),
                  const SizedBox(width: 8),
                  // Fatura İptal Et
                  _buildActionButton(
                    icon: Icons.cancel_outlined,
                    label: 'Fatura İptal Et',
                    color: Colors.red,
                    onTap: () {
                      _cancelInvoice();
                    },
                  ),
                  const SizedBox(width: 8),
                  // Fatura Düzenle
                  _buildActionButton(
                    icon: Icons.edit,
                    label: 'Fatura Düzenle',
                    color: Colors.white,
                    textColor: Colors.grey[700]!,
                    onTap: () {
                      _editInvoice();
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
    required IconData icon,
    required String label,
    required Color color,
    Color? borderColor,
    Color? textColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          border: borderColor != null
              ? Border.all(color: borderColor, width: 1.5)
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: textColor ?? (color == Colors.white ? Colors.grey[700] : Colors.white),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: textColor ?? (color == Colors.white ? Colors.grey[700] : Colors.white),
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInvoiceInfo() {
    if (_invoice == null) return const SizedBox();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Fatura Bilgileri',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Fatura No
              Text(
                '#Fatura No: ${_invoice!.uuid}',
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 12),
              // Tarih
              _buildInfoRow('Tarih', _formatDateTime(_invoice!.issueDate, _invoice!.issueTime)),
              const SizedBox(height: 12),
              // Fatura Tip Butonları
              LayoutBuilder(
                builder: (context, constraints) {
                  final screenWidth = constraints.maxWidth;
                  final isSmallScreen = screenWidth < 350;
                  
                  if (isSmallScreen) {
                    // Küçük ekranlarda Wrap kullan
                    return Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        _buildInvoiceTypeChip(
                          label: 'Giden Fatura',
                          isSelected: _invoice!.direction.value == 'outgoing',
                          isSmall: true,
                        ),
                        _buildInvoiceTypeChip(
                          label: 'Satış Faturası',
                          isSelected: _invoice!.type.value == 'sales',
                          isSmall: true,
                        ),
                        _buildInvoiceTypeChip(
                          label: 'e-Arşiv Fatura',
                          isSelected: _invoice!.profile.value == 'earchive',
                          isSmall: true,
                        ),
                      ],
                    );
                  } else {
                    // Normal ekranlarda Row kullan
                    return Row(
                      children: [
                        Flexible(
                          child: _buildInvoiceTypeChip(
                            label: 'Giden Fatura',
                            isSelected: _invoice!.direction.value == 'outgoing',
                            isSmall: true,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: _buildInvoiceTypeChip(
                            label: 'Satış Faturası',
                            isSelected: _invoice!.type.value == 'sales',
                            isSmall: true,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: _buildInvoiceTypeChip(
                            label: 'e-Arşiv Fatura',
                            isSelected: _invoice!.profile.value == 'earchive',
                            isSmall: true,
                          ),
                        ),
                      ],
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInvoiceTypeChip({
    required String label,
    required bool isSelected,
    bool isSmall = false,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmall ? 8 : 12,
        vertical: isSmall ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: isSelected ? Colors.grey[300] : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.grey[300]!,
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: isSmall ? 10 : 12,
          fontWeight: FontWeight.w500,
          color: isSelected ? Colors.black87 : Colors.grey[600],
          fontFamily: 'Inter',
          letterSpacing: -0.2,
        ),
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      ),
    );
  }

  Widget _buildTotalSection() {
    if (_invoice == null) return const SizedBox();

    final amounts = _invoice!.amounts;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Toplam',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              _buildTotalRow('Ara Toplam', amounts.taxExclusiveAmount),
              const SizedBox(height: 8),
              _buildTotalRow('İndirim KDV Hariç', 0.0), // TODO: İndirim bilgisi eklenmeli
              const SizedBox(height: 8),
              _buildTotalRow('KDV', amounts.taxAmount),
              const Divider(height: 24),
              _buildTotalRow(
                'Genel Toplam:',
                amounts.payableAmount,
                isBold: true,
                isGreen: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTotalRow(String label, double amount, {bool isBold = false, bool isGreen = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        Text(
          _formatCurrency(amount),
          style: TextStyle(
            fontSize: isBold ? 18 : 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: isGreen ? const Color(0xFF2E7D32) : Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
      ],
    );
  }

  Widget _buildSalesInfo() {
    if (_invoice == null) return const SizedBox();

    final customer = _invoice!.customer;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Satış Bilgileri',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Column(
            children: [
              // 2x2 Grid
              Row(
                children: [
                  // Sol üst - Müşteri
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Müşteri',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          customer.fullName,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                        if (customer.taxOrIdentityNumber.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Text(
                            customer.taxOrIdentityNumber,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                              fontFamily: 'Inter',
                              letterSpacing: -0.2,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Sağ üst - Fatura Oluşturma Tarihi
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Fatura Oluşturma Tarihi',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _formatDateTime(_invoice!.issueDate, _invoice!.issueTime),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  // Sol alt - Fatura Tarihi
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Fatura Tarihi',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _formatDate(_invoice!.issueDate),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Sağ alt - Vade Tarihi
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Vade Tarihi',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _formatDate(_invoice!.paymentDueDate?.toString()),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
      ],
    );
  }

  Widget _buildInvoiceItems() {
    if (_invoice == null) return const SizedBox();

    final items = _invoice!.items;

    if (items.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Fatura Kalemleri',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              'Fatura kalemi bulunamadı',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Fatura Kalemleri',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 16),
        ...items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          return _buildInvoiceItem(
            index: index + 1,
            item: item,
          );
        }),
      ],
    );
  }

  Widget _buildInvoiceItem({
    required int index,
    required InvoiceItem item,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '#$index',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  item.productName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildItemDetailRow('Miktar', '${item.quantity.toStringAsFixed(item.quantity % 1 == 0 ? 0 : 2)} ${item.unitLabel}'),
          const SizedBox(height: 8),
          _buildItemDetailRow('Birim Fiyat', _formatCurrency(item.unitPrice)),
          const SizedBox(height: 8),
          _buildItemDetailRow('Ara Toplam', _formatCurrency(item.subtotal)),
          const SizedBox(height: 8),
          _buildItemDetailRow('İndirim KDV HARİÇ', _formatCurrency(item.discountAmount)),
          const SizedBox(height: 8),
          _buildItemDetailRow('KDV', _formatCurrency(item.taxAmount)),
          const Divider(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Toplam',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              Text(
                _formatCurrency(item.totalItemPrice),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D32),
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildItemDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
      ],
    );
  }

  Widget _buildSendInvoiceButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          _sendInvoice();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2E7D32),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          'Fatura Gönder',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
      ),
    );
  }

  Future<void> _downloadPDF() async {
    if (_invoice == null) return;

    BuildContext? loadingDialogContext;

    try {
      // Loading göster
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          loadingDialogContext = dialogContext;
          return WillPopScope(
            onWillPop: () async => false,
            child: const Center(child: CircularProgressIndicator()),
          );
        },
      );

      final result = await _repository.downloadInvoicePDF(widget.invoiceId);

      // Loading'i kapat - dialog context'ini kullan
      if (mounted && loadingDialogContext != null && Navigator.canPop(loadingDialogContext!)) {
        Navigator.pop(loadingDialogContext!);
      }

      if (result?.success == true && result?.data != null) {
        // API response'undan file_url'i al
        final data = result!.data as Map<String, dynamic>;
        final fileUrl = data['file_url'] as String?;
        final fileName = data['file_name'] as String? ?? 'fatura_${widget.invoiceId}.pdf';
        
        if (fileUrl != null && fileUrl.isNotEmpty) {
          // Dosyayı indir
          await _downloadFile(fileUrl, fileName, 'PDF');
        } else {
          if (mounted) {
            await AppDialog.showError(
              context: context,
              title: 'PDF URL Bulunamadı',
              message: 'PDF dosyası URL\'si alınamadı.',
              confirmLabel: 'Tamam',
            );
          }
        }
      } else {
        if (mounted) {
          await AppDialog.showError(
            context: context,
            title: 'PDF İndirilemedi',
            message: result?.message ?? 'PDF indirilemedi. Lütfen tekrar deneyin.',
            confirmLabel: 'Tamam',
          );
        }
      }
    } catch (e) {
      // Loading'i kapat - dialog context'ini kullan
      if (mounted && loadingDialogContext != null && Navigator.canPop(loadingDialogContext!)) {
        Navigator.pop(loadingDialogContext!);
      }
      
      if (mounted) {
        await AppDialog.showError(
          context: context,
          title: 'PDF İndirme Hatası',
          message: 'PDF indirilirken bir hata oluştu: ${e.toString()}',
          confirmLabel: 'Tamam',
        );
      }
    }
  }

  Future<void> _downloadReceipt() async {
    if (_invoice == null) return;

    BuildContext? loadingDialogContext;

    try {
      // Loading göster
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          loadingDialogContext = dialogContext;
          return WillPopScope(
            onWillPop: () async => false,
            child: const Center(child: CircularProgressIndicator()),
          );
        },
      );

      final result = await _repository.downloadInvoiceReceipt(widget.invoiceId);

      // Loading'i kapat - dialog context'ini kullan
      if (mounted && loadingDialogContext != null && Navigator.canPop(loadingDialogContext!)) {
        Navigator.pop(loadingDialogContext!);
      }

      if (result?.success == true && result?.data != null) {
        // API response'undan file_url'i al
        final data = result!.data as Map<String, dynamic>;
        final fileUrl = data['file_url'] as String?;
        final fileName = data['file_name'] as String? ?? 'fis_${widget.invoiceId}.pdf';
        
        if (fileUrl != null && fileUrl.isNotEmpty) {
          // Dosyayı indir
          await _downloadFile(fileUrl, fileName, 'Fiş');
        } else {
          if (mounted) {
            await AppDialog.showError(
              context: context,
              title: 'Fiş URL Bulunamadı',
              message: 'Fiş dosyası URL\'si alınamadı.',
              confirmLabel: 'Tamam',
            );
          }
        }
      } else {
        if (mounted) {
          await AppDialog.showError(
            context: context,
            title: 'Fiş İndirilemedi',
            message: result?.message ?? 'Fiş indirilemedi. Lütfen tekrar deneyin.',
            confirmLabel: 'Tamam',
          );
        }
      }
    } catch (e) {
      // Loading'i kapat - dialog context'ini kullan
      if (mounted && loadingDialogContext != null && Navigator.canPop(loadingDialogContext!)) {
        Navigator.pop(loadingDialogContext!);
      }
      
      if (mounted) {
        await AppDialog.showError(
          context: context,
          title: 'Fiş İndirme Hatası',
          message: 'Fiş indirilirken bir hata oluştu: ${e.toString()}',
          confirmLabel: 'Tamam',
        );
      }
    }
  }

  Future<void> _downloadXML() async {
    if (_invoice == null) return;

    BuildContext? loadingDialogContext;

    try {
      // Loading göster
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          loadingDialogContext = dialogContext;
          return WillPopScope(
            onWillPop: () async => false,
            child: const Center(child: CircularProgressIndicator()),
          );
        },
      );

      final result = await _repository.downloadInvoiceXML(widget.invoiceId);

      // Loading'i kapat - dialog context'ini kullan
      if (mounted && loadingDialogContext != null && Navigator.canPop(loadingDialogContext!)) {
        Navigator.pop(loadingDialogContext!);
      }

      if (result?.success == true && result?.data != null) {
        // API response'undan file_url'i al
        final data = result!.data as Map<String, dynamic>;
        final fileUrl = data['file_url'] as String?;
        final fileName = data['file_name'] as String? ?? 'fatura_${widget.invoiceId}.xml';
        
        if (fileUrl != null && fileUrl.isNotEmpty) {
          // Dosyayı indir
          await _downloadFile(fileUrl, fileName, 'XML');
        } else {
          if (mounted) {
            await AppDialog.showError(
              context: context,
              title: 'XML URL Bulunamadı',
              message: 'XML dosyası URL\'si alınamadı.',
              confirmLabel: 'Tamam',
            );
          }
        }
      } else {
        if (mounted) {
          await AppDialog.showError(
            context: context,
            title: 'XML İndirilemedi',
            message: result?.message ?? 'XML indirilemedi. Lütfen tekrar deneyin.',
            confirmLabel: 'Tamam',
          );
        }
      }
    } catch (e) {
      // Loading'i kapat - dialog context'ini kullan
      if (mounted && loadingDialogContext != null && Navigator.canPop(loadingDialogContext!)) {
        Navigator.pop(loadingDialogContext!);
      }
      
      if (mounted) {
        await AppDialog.showError(
          context: context,
          title: 'XML İndirme Hatası',
          message: 'XML indirilirken bir hata oluştu: ${e.toString()}',
          confirmLabel: 'Tamam',
        );
      }
    }
  }

  void _cancelInvoice() {
    if (_invoice == null) return;

    final reasonController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text(
          'Fatura İptal Et',
          style: TextStyle(
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Bu faturayı iptal etmek istediğinizden emin misiniz?',
              style: TextStyle(
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: reasonController,
              decoration: const InputDecoration(
                labelText: 'İptal Nedeni (Opsiyonel)',
                hintText: 'İptal nedenini giriniz',
                border: OutlineInputBorder(),
                labelStyle: TextStyle(
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
                hintStyle: TextStyle(
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              maxLines: 3,
              style: const TextStyle(
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text(
              'İptal',
              style: TextStyle(
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              await _performCancelInvoice(reasonController.text);
            },
            child: const Text(
              'Evet, İptal Et',
              style: TextStyle(
                color: Colors.red,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _performCancelInvoice(String? reason) async {
    try {
      // Loading göster
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      final result = await _repository.cancelInvoice(widget.invoiceId, reason: reason);

      // Loading'i kapat
      if (mounted && Navigator.canPop(context)) {
        Navigator.pop(context);
      }

      if (result?.success == true) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                result?.message ?? 'Fatura başarıyla iptal edildi',
                style: const TextStyle(
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              backgroundColor: Colors.green,
            ),
          );
          // Fatura detayını yeniden yükle
          await _loadInvoiceDetail();
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                result?.message ?? 'Fatura iptal edilemedi',
                style: const TextStyle(
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted && Navigator.canPop(context)) {
        Navigator.pop(context);
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Fatura iptal hatası: ${e.toString()}',
              style: const TextStyle(
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _editInvoice() {
    if (_invoice == null) return;
    // TODO: Fatura düzenleme sayfasına yönlendir
    // context.push('/edit-invoice/${widget.invoiceUuid}');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Fatura düzenleme özelliği yakında eklenecek',
          style: TextStyle(
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
      ),
    );
  }

  Future<void> _sendInvoice() async {
    if (_invoice == null) return;

    // PDF'i indir ve share sheet aç
    await _downloadPDFForShare();
  }

  Future<void> _downloadPDFForShare() async {
    if (_invoice == null) return;

    BuildContext? loadingDialogContext;

    try {
      // Loading göster
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          loadingDialogContext = dialogContext;
          return WillPopScope(
            onWillPop: () async => false,
            child: const Center(child: CircularProgressIndicator()),
          );
        },
      );

      final result = await _repository.downloadInvoicePDF(widget.invoiceId);

      // Loading'i kapat - dialog context'ini kullan
      if (mounted && loadingDialogContext != null && Navigator.canPop(loadingDialogContext!)) {
        Navigator.pop(loadingDialogContext!);
      }

      if (result?.success == true && result?.data != null) {
        // API response'undan file_url'i al
        final data = result!.data as Map<String, dynamic>;
        final fileUrl = data['file_url'] as String?;
        final fileName = data['file_name'] as String? ?? 'fatura_${widget.invoiceId}.pdf';
        
        if (fileUrl != null && fileUrl.isNotEmpty) {
          // Dosyayı indir ve share sheet aç
          await _downloadFile(fileUrl, fileName, 'PDF');
        } else {
          if (mounted) {
            await AppDialog.showError(
              context: context,
              title: 'PDF URL Bulunamadı',
              message: 'PDF dosyası URL\'si alınamadı.',
              confirmLabel: 'Tamam',
            );
          }
        }
      } else {
        if (mounted) {
          await AppDialog.showError(
            context: context,
            title: 'PDF İndirilemedi',
            message: result?.message ?? 'PDF indirilemedi. Lütfen tekrar deneyin.',
            confirmLabel: 'Tamam',
          );
        }
      }
    } catch (e) {
      // Loading'i kapat - dialog context'ini kullan
      if (mounted && loadingDialogContext != null && Navigator.canPop(loadingDialogContext!)) {
        Navigator.pop(loadingDialogContext!);
      }
      
      if (mounted) {
        await AppDialog.showError(
          context: context,
          title: 'PDF İndirme Hatası',
          message: 'PDF indirilirken bir hata oluştu: ${e.toString()}',
          confirmLabel: 'Tamam',
        );
      }
    }
  }

  Future<void> _downloadFile(String fileUrl, String fileName, String fileType) async {
    BuildContext? loadingDialogContext;

    try {
      // Loading göster
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          loadingDialogContext = dialogContext;
          return WillPopScope(
            onWillPop: () async => false,
            child: const Center(child: CircularProgressIndicator()),
          );
        },
      );

      print('📥 [$fileType] İndirme başlıyor: $fileUrl');

      // Dosyayı indir
      final uri = Uri.parse(fileUrl);
      print('📥 [$fileType] HTTP GET isteği gönderiliyor...');
      final response = await http.get(uri);
      print('📥 [$fileType] HTTP Response status: ${response.statusCode}');
      print('📥 [$fileType] Response body size: ${response.bodyBytes.length} bytes');

      if (response.statusCode == 200) {
        // Response body kontrolü
        if (response.bodyBytes.isEmpty) {
          if (mounted && loadingDialogContext != null && Navigator.canPop(loadingDialogContext!)) {
            Navigator.pop(loadingDialogContext!);
          }
          if (mounted) {
            await AppDialog.showError(
              context: context,
              title: 'İndirme Hatası',
              message: '$fileType dosyası boş. Sunucudan geçerli veri alınamadı.',
              confirmLabel: 'Tamam',
            );
          }
          return;
        }

        // Her iki platform için de uygulama Documents klasörünü kullan (izin gerektirmez)
        final directory = await getApplicationDocumentsDirectory();

        // Dosya yolunu oluştur
        final filePath = path.join(directory.path, fileName);
        final file = File(filePath);

        print('📥 [$fileType] Dosya kaydediliyor: $filePath');

        // Dosyayı kaydet ve flush et (tüm verilerin yazıldığından emin ol)
        await file.writeAsBytes(response.bodyBytes, flush: true);
        
        // Dosyanın gerçekten oluşturulduğunu kontrol et
        final fileExists = await file.exists();
        final fileSize = fileExists ? await file.length() : 0;
        print('📥 [$fileType] Dosya oluşturuldu: $fileExists, Boyut: $fileSize bytes');

        if (!fileExists || fileSize == 0) {
          if (mounted && loadingDialogContext != null && Navigator.canPop(loadingDialogContext!)) {
            Navigator.pop(loadingDialogContext!);
          }
          if (mounted) {
            await AppDialog.showError(
              context: context,
              title: 'Kaydetme Hatası',
              message: '$fileType dosyası kaydedilemedi. Dosya oluşturulamadı.',
              confirmLabel: 'Tamam',
            );
          }
          return;
        }

        // Loading'i kapat
        if (mounted && loadingDialogContext != null && Navigator.canPop(loadingDialogContext!)) {
          Navigator.pop(loadingDialogContext!);
        }

        // Share Sheet aç - kullanıcı dosyayı kaydedebilir veya paylaşabilir
        try {
          print('📤 [$fileType] Share sheet açılıyor...');
          final XFile xFile = XFile(filePath);
          
          // iOS için share sheet konumu belirle (iPad'de popover olarak açılır)
          final box = context.findRenderObject() as RenderBox?;
          final sharePositionOrigin = box != null 
              ? box.localToGlobal(Offset.zero) & box.size
              : const Rect.fromLTWH(0, 0, 100, 100);
          
          await Share.shareXFiles(
            [xFile],
            subject: fileName,
            sharePositionOrigin: sharePositionOrigin,
          );
          print('📤 [$fileType] Share sheet kapatıldı');
        } catch (e) {
          print('❌ [$fileType] Share hatası: $e');
          if (mounted) {
            await AppDialog.showError(
              context: context,
              title: 'Paylaşım Hatası',
              message: 'Dosya paylaşılırken bir hata oluştu: ${e.toString()}',
              confirmLabel: 'Tamam',
            );
          }
        }
      } else {
        print('❌ [$fileType] HTTP hatası: ${response.statusCode}');
        if (mounted && loadingDialogContext != null && Navigator.canPop(loadingDialogContext!)) {
          Navigator.pop(loadingDialogContext!);
        }
        if (mounted) {
          await AppDialog.showError(
            context: context,
            title: 'İndirme Hatası',
            message: '$fileType dosyası indirilemedi. (Status: ${response.statusCode})',
            confirmLabel: 'Tamam',
          );
        }
      }
    } catch (e) {
      print('❌ [$fileType] Genel hata: $e');
      if (mounted && loadingDialogContext != null && Navigator.canPop(loadingDialogContext!)) {
        Navigator.pop(loadingDialogContext!);
      }
      if (mounted) {
        await AppDialog.showError(
          context: context,
          title: 'İndirme Hatası',
          message: '$fileType dosyası indirilirken bir hata oluştu: ${e.toString()}',
          confirmLabel: 'Tamam',
        );
      }
    }
  }
}

