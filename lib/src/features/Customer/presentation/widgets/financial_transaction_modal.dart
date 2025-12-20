import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:synclist/src/features/FastSale/data/models/list_cash_boxes_model.dart';
import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/widgets/app_dialog.dart';

class FinancialTransactionModal extends StatefulWidget {
  final int customerId;
  final String customerName;
  final String transactionType; // 'income' veya 'expense'
  final Function(Map<String, dynamic>) onSave;

  const FinancialTransactionModal({
    super.key,
    required this.customerId,
    required this.customerName,
    required this.transactionType,
    required this.onSave,
  });

  @override
  State<FinancialTransactionModal> createState() => _FinancialTransactionModalState();
}

class _FinancialTransactionModalState extends State<FinancialTransactionModal> {
  final FastSaleRepository _repository = FastSaleRepository();
  final _formKey = GlobalKey<FormState>();

  // Form controllers
  final TextEditingController _amountController = TextEditingController(text: '0.00');
  final TextEditingController _transactionDateController = TextEditingController();
  final TextEditingController _dueDateController = TextEditingController();
  final TextEditingController _referenceDocumentNoController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  // New: FocusNode for "Tutar" field
  final FocusNode _amountFocusNode = FocusNode();

  // Dropdown values
  String? _selectedPaymentMethod;
  int? _selectedCashBoxId;
  String? _selectedCurrency;

  // Lists
  List<ListCashBoxesModel> _cashBoxes = [];
  bool _isLoading = true;
  bool _isSaving = false;

  // Para birimleri
  final List<Map<String, String>> _currencies = [
    {'code': 'TRY', 'label': 'Türk Lirası', 'symbol': '₺'},
    {'code': 'USD', 'label': 'Amerikan Doları', 'symbol': '\$'},
    {'code': 'EUR', 'label': 'Euro', 'symbol': '€'},
    {'code': 'GBP', 'label': 'İngiliz Sterlini', 'symbol': '£'},
  ];

  // Ödeme yöntemleri
  final List<Map<String, String>> _paymentMethods = [
    {'value': 'cash', 'label': 'Nakit'},
    {'value': 'credit_card', 'label': 'Kredi Kartı'},
    {'value': 'bank_transfer', 'label': 'Banka Havalesi'},
    {'value': 'check', 'label': 'Çek'},
    {'value': 'promissory_note', 'label': 'Senet'},
  ];

  @override
  void initState() {
    super.initState();
    _initializeForm();
    _loadCashBoxes();

    // Add listener for _amountFocusNode to clear 0.00 when first focused
    _amountFocusNode.addListener(() {
      if (_amountFocusNode.hasFocus) {
        if (_amountController.text == '0.00') {
          // Delay to avoid interfering with focus
          Future.delayed(Duration(milliseconds: 20), () {
            if (_amountFocusNode.hasFocus) {
              _amountController.clear();
            }
          });
        }
      }
    });
  }

  void _initializeForm() {
    final now = DateTime.now();
    _transactionDateController.text = DateFormat('dd MMMM yyyy HH:mm', 'tr_TR').format(now);
    _selectedPaymentMethod = 'cash';
    _selectedCurrency = 'TRY';
  }

  Future<void> _loadCashBoxes() async {
    setState(() => _isLoading = true);
    try {
      final result = await _repository.getListCashBoxes();
      if (result?.success == true && result?.data != null) {
        setState(() {
          _cashBoxes = result!.data!;
          if (_cashBoxes.isNotEmpty) {
            _selectedCashBoxId = _cashBoxes.first.id;
          }
          _isLoading = false;
        });
      } else {
        setState(() => _isLoading = false);
      }
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        await AppDialog.showError(
          context: context,
          title: 'Hata',
          message: 'Kasa listesi yüklenirken bir hata oluştu: ${e.toString()}',
          confirmLabel: 'Tamam',
        );
      }
    }
  }

  Future<void> _selectTransactionDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      locale: const Locale('tr', 'TR'),
    );
    if (picked != null) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(now),
      );
      if (time != null) {
        final dateTime = DateTime(
          picked.year,
          picked.month,
          picked.day,
          time.hour,
          time.minute,
        );
        setState(() {
          _transactionDateController.text = DateFormat('dd MMMM yyyy HH:mm', 'tr_TR').format(dateTime);
        });
      }
    }
  }

  Future<void> _selectDueDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      locale: const Locale('tr', 'TR'),
    );
    if (picked != null) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(now),
      );
      if (time != null) {
        final dateTime = DateTime(
          picked.year,
          picked.month,
          picked.day,
          time.hour,
          time.minute,
        );
        setState(() {
          _dueDateController.text = DateFormat('dd MMMM yyyy HH:mm', 'tr_TR').format(dateTime);
        });
      }
    }
  }

  Future<void> _saveTransaction() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      // Tarih formatını ISO 8601'e çevir
      final transactionDate = _parseDateTime(_transactionDateController.text);
      final dueDate = _dueDateController.text.isNotEmpty
          ? _parseDateTime(_dueDateController.text)
          : null;

      final data = <String, dynamic>{
        'customer_id': widget.customerId,
        'transaction_type': widget.transactionType,
        'payment_method_type': _selectedPaymentMethod,
        'amount': double.parse(_amountController.text.replaceAll(',', '.')),
        'currency': _selectedCurrency,
        'exchange_rate': 1.0,
        'transaction_date': transactionDate.toIso8601String(),
        if (dueDate != null) 'due_date': dueDate.toIso8601String(),
        if (_descriptionController.text.isNotEmpty) 'description': _descriptionController.text,
        if (_referenceDocumentNoController.text.isNotEmpty)
          'reference_document_no': _referenceDocumentNoController.text,
        if (_selectedCashBoxId != null) 'cash_box_id': _selectedCashBoxId,
      };

      final result = await _repository.createFinancialTransaction(data);

      if (mounted) {
        setState(() => _isSaving = false);

        if (result?.success == true) {
          await AppDialog.showSuccess(
            context: context,
            title: 'Başarılı',
            message: widget.transactionType == 'income'
                ? 'Tahsilat başarıyla kaydedildi.'
                : 'Ödeme başarıyla kaydedildi.',
            confirmLabel: 'Tamam',
          );

          if (mounted) {
            Navigator.pop(context);
            widget.onSave(data);
          }
        } else {
          await AppDialog.showError(
            context: context,
            title: 'Hata',
            message: result?.message ?? 'İşlem kaydedilemedi',
            confirmLabel: 'Tamam',
          );
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSaving = false);
        await AppDialog.showError(
          context: context,
          title: 'Hata',
          message: 'İşlem kaydedilirken bir hata oluştu: ${e.toString()}',
          confirmLabel: 'Tamam',
        );
      }
    }
  }

  DateTime _parseDateTime(String dateStr) {
    try {
      return DateFormat('dd MMMM yyyy HH:mm', 'tr_TR').parse(dateStr);
    } catch (e) {
      return DateTime.now();
    }
  }

  @override
  void dispose() {
    _amountFocusNode.dispose();
    _amountController.dispose();
    _transactionDateController.dispose();
    _dueDateController.dispose();
    _referenceDocumentNoController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.transactionType == 'income'
        ? 'Yeni Tahsilat Girişi - ${widget.customerName}'
        : 'Yeni Ödeme Girişi - ${widget.customerName}';

    return Dialog(
      backgroundColor: Colors.white, // Arka plan rengini açıkça beyaz yap
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
          maxWidth: 900,
        ),
        decoration: BoxDecoration(
          color: Colors.white, // Container arka plan rengi
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.fromLTRB(24, 20, 16, 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                border: Border(
                  bottom: BorderSide(color: Colors.grey[200]!, width: 1),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          // Yeni: maxLines 2'ye sınırladık ve ellipsis ekledik!
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                            letterSpacing: -0.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => Navigator.pop(context),
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.close,
                          size: 20,
                          color: Colors.grey[700],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Form Content
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: _isLoading
                    ? const SizedBox(
                        height: 200,
                        child: Center(child: CircularProgressIndicator()),
                      )
                    : Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // İki sütunlu layout
                            LayoutBuilder(
                              builder: (context, constraints) {
                                // Küçük ekranlarda tek sütun, büyük ekranlarda iki sütun
                                if (constraints.maxWidth < 600) {
                                  return Column(
                                    children: [
                                      _buildReadOnlyField(
                                        label: 'İşlem Tipi',
                                        value: widget.transactionType == 'income' ? 'Gelir' : 'Gider',
                                      ),
                                      const SizedBox(height: 20),
                                      _buildDropdownField(
                                        label: 'Ödeme Yöntemi',
                                        value: _selectedPaymentMethod,
                                        items: _paymentMethods.map((e) => e['value']!).toList(),
                                        labels: _paymentMethods.map((e) => e['label']!).toList(),
                                        onChanged: (value) => setState(() => _selectedPaymentMethod = value),
                                      ),
                                      const SizedBox(height: 20),
                                      _buildDropdownField(
                                        label: 'Kasa/Banka',
                                        value: _selectedCashBoxId?.toString(),
                                        items: _cashBoxes.map((e) => e.id.toString()).toList(),
                                        labels: _cashBoxes.map((e) => e.name).toList(),
                                        onChanged: (value) => setState(() => _selectedCashBoxId = int.tryParse(value ?? '')),
                                        hint: 'Kasa/banka seçin',
                                      ),
                                      const SizedBox(height: 20),
                                      // Tutar Alanı: Odağı ilk aldığında 0.00 silinir
                                      _buildTextField(
                                        label: 'Tutar',
                                        controller: _amountController,
                                        keyboardType: TextInputType.numberWithOptions(decimal: true),
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return 'Tutar giriniz';
                                          }
                                          final amount = double.tryParse(value.replaceAll(',', '.'));
                                          if (amount == null) {
                                            return 'Geçerli bir tutar giriniz';
                                          }
                                          return null;
                                        },
                                        focusNode: _amountFocusNode,
                                      ),
                                      const SizedBox(height: 20),
                                      _buildDropdownField(
                                        label: 'Para Birimi',
                                        value: _selectedCurrency,
                                        items: _currencies.map((e) => e['code']!).toList(),
                                        labels: _currencies.map((e) => e['label']!).toList(),
                                        onChanged: (value) => setState(() => _selectedCurrency = value),
                                      ),
                                      _buildDateField(
                                        label: 'İşlem Tarihi',
                                        controller: _transactionDateController,
                                        onTap: _selectTransactionDate,
                                      ),
                                      const SizedBox(height: 20),
                                      _buildDateField(
                                        label: 'Vade Tarihi (Opsiyonel)',
                                        controller: _dueDateController,
                                        onTap: _selectDueDate,
                                        hint: 'Tarih ve saat seçin',
                                      ),
                                      const SizedBox(height: 20),
                                      _buildTextField(
                                        label: 'Referans Belge No (Opsiyonel)',
                                        controller: _referenceDocumentNoController,
                                      ),
                                      const SizedBox(height: 20),
                                      _buildTextField(
                                        label: 'Açıklama (Opsiyonel)',
                                        controller: _descriptionController,
                                        maxLines: 3,
                                      ),
                                    ],
                                  );
                                } else {
                                  return Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Sol sütun
                                      Expanded(
                                        child: Column(
                                          children: [
                                            _buildReadOnlyField(
                                              label: 'İşlem Tipi',
                                              value: widget.transactionType == 'income' ? 'Gelir' : 'Gider',
                                            ),
                                            const SizedBox(height: 20),
                                            _buildDropdownField(
                                              label: 'Ödeme Yöntemi',
                                              value: _selectedPaymentMethod,
                                              items: _paymentMethods.map((e) => e['value']!).toList(),
                                              labels: _paymentMethods.map((e) => e['label']!).toList(),
                                              onChanged: (value) => setState(() => _selectedPaymentMethod = value),
                                            ),
                                            const SizedBox(height: 20),
                                            // Tutar Alanı: Odağı ilk aldığında 0.00 silinir
                                            _buildTextField(
                                              label: 'Tutar',
                                              controller: _amountController,
                                              keyboardType: TextInputType.numberWithOptions(decimal: true),
                                              validator: (value) {
                                                if (value == null || value.isEmpty) {
                                                  return 'Tutar giriniz';
                                                }
                                                final amount = double.tryParse(value.replaceAll(',', '.'));
                                                if (amount == null) {
                                                  return 'Geçerli bir tutar giriniz';
                                                }
                                                return null;
                                              },
                                              focusNode: _amountFocusNode,
                                            ),
                                            const SizedBox(height: 20),
                                            _buildDateField(
                                              label: 'İşlem Tarihi',
                                              controller: _transactionDateController,
                                              onTap: _selectTransactionDate,
                                            ),
                                            const SizedBox(height: 20),
                                            _buildTextField(
                                              label: 'Referans Belge No (Opsiyonel)',
                                              controller: _referenceDocumentNoController,
                                            ),
                                            const SizedBox(height: 20),
                                            _buildTextField(
                                              label: 'Açıklama (Opsiyonel)',
                                              controller: _descriptionController,
                                              maxLines: 3,
                                            ),
                                          ],
                                        ),
                                      ),

                                      const SizedBox(width: 20),

                                      // Sağ sütun
                                      Expanded(
                                        child: Column(
                                          children: [
                                            _buildDropdownField(
                                              label: 'Kasa/Banka',
                                              value: _selectedCashBoxId?.toString(),
                                              items: _cashBoxes.map((e) => e.id.toString()).toList(),
                                              labels: _cashBoxes.map((e) => e.name).toList(),
                                              onChanged: (value) => setState(() => _selectedCashBoxId = int.tryParse(value ?? '')),
                                              hint: 'Kasa/banka seçin',
                                            ),
                                            const SizedBox(height: 20),
                                            _buildDropdownField(
                                              label: 'Para Birimi',
                                              value: _selectedCurrency,
                                              items: _currencies.map((e) => e['code']!).toList(),
                                              labels: _currencies.map((e) => e['label']!).toList(),
                                              onChanged: (value) => setState(() => _selectedCurrency = value),
                                            ),
                                            const SizedBox(height: 20),
                                            _buildDateField(
                                              label: 'Vade Tarihi (Opsiyonel)',
                                              controller: _dueDateController,
                                              onTap: _selectDueDate,
                                              hint: 'Tarih ve saat seçin',
                                            ),
                                          ],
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
              ),
            ),

            // Footer Buttons
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
                border: Border(
                  top: BorderSide(color: Colors.grey[200]!, width: 1),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: _isSaving ? null : () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: Colors.grey[300]!),
                      ),
                    ),
                    child: const Text(
                      'İptal',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: _isSaving ? null : _saveTransaction,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2E7D32),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: _isSaving
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.save_outlined, size: 18),
                              SizedBox(width: 8),
                              Text(
                                'Kaydet',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: -0.2,
                                ),
                              ),
                            ],
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReadOnlyField({
    required String label,
    required String value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF616161),
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Text(
            value,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 15,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.2,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    String? value,
    required List<String> items,
    required List<String> labels,
    required Function(String?) onChanged,
    String? hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF616161),
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              hint: hint != null
                  ? Text(
                      hint,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        color: Color(0xFF9E9E9E),
                        fontSize: 15,
                        letterSpacing: -0.2,
                      ),
                    )
                  : null,
              items: items.asMap().entries.map((entry) {
                return DropdownMenuItem<String>(
                  value: entry.value,
                  child: Text(
                    labels[entry.key],
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 15,
                      color: Colors.black87,
                      letterSpacing: -0.2,
                    ),
                  ),
                );
              }).toList(),
              onChanged: onChanged,
              icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey[600]),
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 15,
                color: Colors.black87,
                letterSpacing: -0.2,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    int maxLines = 1,
    FocusNode? focusNode,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF616161),
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          validator: validator,
          focusNode: focusNode,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 15,
            color: Colors.black87,
            letterSpacing: -0.2,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF2E7D32), width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.red[300]!),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.red[400]!, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildDateField({
    required String label,
    required TextEditingController controller,
    required VoidCallback onTap,
    String? hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF616161),
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 10),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      controller.text.isEmpty
                          ? (hint ?? 'Tarih seçin')
                          : controller.text,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 15,
                        color: controller.text.isEmpty ? Colors.grey[500] : Colors.black87,
                        fontWeight: controller.text.isEmpty ? FontWeight.normal : FontWeight.w500,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 20,
                    color: Colors.grey[600],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
