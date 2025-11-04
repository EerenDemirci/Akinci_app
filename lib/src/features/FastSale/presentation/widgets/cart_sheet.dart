import 'package:flutter/material.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:synclist/src/features/FastSale/presentation/widgets/quantity_stepper.dart';
import 'package:synclist/src/features/FastSale/presentation/widgets/customer_selection_sheet.dart';

class CartSheetItem {
  final String id;
  final String title;
  final String note;
  final double price;
  final int vatRate;
  final int quantity;
  final double discount;

  const CartSheetItem({
    required this.id,
    required this.title,
    required this.note,
    required this.price,
    required this.vatRate,
    required this.quantity,
    required this.discount,
  });

  CartSheetItem copyWith({int? quantity, double? discount}) => CartSheetItem(
        id: id,
        title: title,
        note: note,
        price: price,
        vatRate: vatRate,
        quantity: quantity ?? this.quantity,
        discount: discount ?? this.discount,
      );
}

class CartSheet extends StatefulWidget {
  final List<CartSheetItem> items;
  final void Function(String id, int quantity) onQuantityChanged;
  final void Function(String id, double discount) onDiscountChanged;
  final void Function(String id) onRemove;
  final double subTotal;
  final double vatTotal;
  final double grandTotal;
  final String currencySymbol;
  final void Function(List<PaymentEntry> payments, double cartDiscount, bool isPartialPayment)? onConfirm;

  const CartSheet({
    super.key,
    required this.items,
    required this.onQuantityChanged,
    required this.onDiscountChanged,
    required this.onRemove,
    required this.subTotal,
    required this.vatTotal,
    required this.grandTotal,
    this.currencySymbol = 'TRY',
    this.onConfirm,
  });

  @override
  State<CartSheet> createState() => _CartSheetState();
}

class _CartSheetState extends State<CartSheet> {
  final TextEditingController _cartDiscountCtrl = TextEditingController(text: '0');
  bool _isPartialPayment = false;
  final List<PaymentEntry> _payments = [];
  Customer? _selectedCustomer;

  // Parçalı ödeme için tutar kontrolcüleri
  final TextEditingController _cashAmountCtrl = TextEditingController(text: '0,00');
  final TextEditingController _cardAmountCtrl = TextEditingController(text: '0,00');
  final TextEditingController _transferAmountCtrl = TextEditingController(text: '0,00');
  final TextEditingController _deferredAmountCtrl = TextEditingController(text: '0,00');

  double get _cartDiscount => double.tryParse(_cartDiscountCtrl.text.replaceAll(',', '.').trim()) ?? 0.0;
  double get _totalAfterCartDiscount => (widget.grandTotal - _cartDiscount).clamp(0, double.infinity);
  double get _paidTotal => _payments.fold(0.0, (sum, p) => sum + p.amount);
  double get _remaining => (_totalAfterCartDiscount - _paidTotal).clamp(0, double.infinity);

  void _addPayment(PaymentMethod method, {double? amount}) async {
    final double toPay = amount ?? _remaining;
    if (toPay <= 0) return;
    setState(() => _payments.add(PaymentEntry(method: method, amount: toPay)));
    if (!_isPartialPayment) {
      widget.onConfirm?.call(List<PaymentEntry>.from(_payments), _cartDiscount, _isPartialPayment);
      if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.9,
      minChildSize: 0.5,
      builder: (_, controller) {
        return Container(
          padding: const EdgeInsets.only(top: 8),
          decoration: BoxDecoration(
            color: theme.bottomSheetTheme.backgroundColor ?? theme.scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Column(
            children: [
              Container(
                width: 48,
                height: 5,
                decoration: BoxDecoration(
                  color: theme.dividerColor,
                  borderRadius: BorderRadius.circular(40),
                ),
              ),
              const SizedBox(height: 8),
              // Customer select
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: _selectedCustomer == null
                          ? OutlinedButton.icon(
                              onPressed: _showCustomerSelection,
                              icon: const Icon(Icons.person_search_rounded),
                              label: const Text('Müşteri Seç'),
                              style: OutlinedButton.styleFrom(shape: const StadiumBorder()),
                            )
                          : Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: AppColors.primary.withOpacity(0.3),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.person_rounded, color: AppColors.primary),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          _selectedCustomer!.name,
                                          style: theme.textTheme.bodyMedium?.copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        if (_selectedCustomer!.code != null)
                                          Text(
                                            _selectedCustomer!.code!,
                                            style: theme.textTheme.bodySmall?.copyWith(
                                              color: theme.hintColor,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: _showCustomerSelection,
                                    icon: const Icon(Icons.edit_rounded),
                                    iconSize: 20,
                                  ),
                                  IconButton(
                                    onPressed: () => setState(() => _selectedCustomer = null),
                                    icon: const Icon(Icons.close_rounded),
                                    iconSize: 20,
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView(
                  controller: controller,
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  children: [
                    // Cart discount
                    Text('Sepet', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.account_balance_wallet_rounded, color: Colors.white),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _cartDiscountCtrl,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            decoration: const InputDecoration(hintText: 'Sepet İndirimi'),
                            onChanged: (_) => setState(() {}),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: widget.items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final item = widget.items[index];
                        return _CartRow(
                          item: item,
                          onQuantityChanged: (q) => widget.onQuantityChanged(item.id, q),
                          onDiscountChanged: (d) => widget.onDiscountChanged(item.id, d),
                          onRemove: () => widget.onRemove(item.id),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    Text('Ödeme', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Parçalı Ödeme', style: theme.textTheme.bodyMedium),
                        Switch(
                          value: _isPartialPayment,
                          onChanged: (v) => setState(() => _isPartialPayment = v),
                        )
                      ],
                    ),
                    const SizedBox(height: 8),
                    _line('Ara Toplam', widget.subTotal, theme, widget.currencySymbol),
                    const SizedBox(height: 4),
                    _line('KDV', widget.vatTotal, theme, widget.currencySymbol),
                    const SizedBox(height: 4),
                    _line('Kalan Tutar', _remaining, theme, widget.currencySymbol, valueColor: Colors.orangeAccent),
                    const SizedBox(height: 12),

                    // Parçalı ödeme açıkken özel tasarım
                    if (_isPartialPayment) ...[
                      _buildPartialPaymentSection(theme),
                      const SizedBox(height: 16),
                    ] else ...[
                      if (_payments.isNotEmpty) ...[
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _payments
                              .asMap()
                              .entries
                              .map((e) => Chip(
                                    label: Text(
                                        '${e.value.method.label} ${e.value.amount.toStringAsFixed(2)} ${widget.currencySymbol}'),
                                    onDeleted: () => setState(() => _payments.removeAt(e.key)),
                                  ))
                              .toList(),
                        ),
                        const SizedBox(height: 12),
                      ],
                    ],

                    // Normal ödeme butonları (sadece parçalı ödeme kapalıyken göster)
                    if (!_isPartialPayment) ...[
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => _addPayment(PaymentMethod.cash),
                              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                              child: const Padding(
                                padding: EdgeInsets.symmetric(vertical: 12),
                                child: Text('Nakit', style: TextStyle(color: Colors.white)),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => _addPayment(PaymentMethod.card),
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),
                              child: const Padding(
                                padding: EdgeInsets.symmetric(vertical: 12),
                                child: Text('Kredi Kartı', style: TextStyle(color: Colors.white)),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => _addPayment(PaymentMethod.transfer),
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.black54),
                              child: const Padding(
                                padding: EdgeInsets.symmetric(vertical: 12),
                                child: Text('Havale/EFT', style: TextStyle(color: Colors.white)),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => _addPayment(PaymentMethod.deferred),
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.brown),
                              child: const Padding(
                                padding: EdgeInsets.symmetric(vertical: 12),
                                child: Text('Veresiye', style: TextStyle(color: Colors.white)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: theme.dividerColor)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Toplam Tutar',
                              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                          const SizedBox(height: 4),
                          Text('${_totalAfterCartDiscount.toStringAsFixed(2)} ${widget.currencySymbol}',
                              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: (!_isPartialPayment && _remaining > 0)
                          ? null
                          : () {
                              if (_isPartialPayment) {
                                _processPartialPayment();
                              } else {
                                widget.onConfirm
                                    ?.call(List<PaymentEntry>.from(_payments), _cartDiscount, _isPartialPayment);
                                Navigator.of(context).pop();
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: const StadiumBorder(),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        child: Text('Ödemeyi Tamamla'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _line(String label, double value, ThemeData theme, String currencySymbol, {Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: theme.textTheme.bodyMedium),
        Text('${value.toStringAsFixed(2)} $currencySymbol',
            style: theme.textTheme.bodyMedium?.copyWith(color: valueColor)),
      ],
    );
  }

  Widget _buildPartialPaymentSection(ThemeData theme) {
    return Column(
      children: [
        // Nakit ödeme satırı
        _buildPaymentRow(
          theme,
          Icons.account_balance_wallet,
          'Nakit',
          _cashAmountCtrl,
          AppColors.primary,
        ),
        const SizedBox(height: 12),

        // Kredi kartı ödeme satırı
        _buildPaymentRow(
          theme,
          Icons.credit_card,
          'Kredi Kartı',
          _cardAmountCtrl,
          Colors.blueGrey,
        ),
        const SizedBox(height: 12),

        // Havale/EFT ödeme satırı
        _buildPaymentRow(
          theme,
          Icons.account_balance,
          'Havale/EFT',
          _transferAmountCtrl,
          Colors.black54,
        ),
        const SizedBox(height: 12),

        // Veresiye ödeme satırı
        _buildPaymentRow(
          theme,
          Icons.credit_score,
          'Veresiye',
          _deferredAmountCtrl,
          Colors.brown,
        ),
        const SizedBox(height: 16),

        // Kalan Tutar Doldur butonu
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: _fillRemainingAmount,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              side: BorderSide(color: theme.primaryColor),
            ),
            child: Text(
              'Kalan Tutar Doldur',
              style: TextStyle(
                color: theme.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentRow(
    ThemeData theme,
    IconData icon,
    String label,
    TextEditingController controller,
    Color iconColor,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: iconColor, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
          ),
        ),
        SizedBox(
          width: 120,
          child: TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textAlign: TextAlign.right,
            style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: theme.dividerColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: theme.dividerColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: theme.primaryColor),
              ),
              suffixText: widget.currencySymbol,
              suffixStyle: theme.textTheme.bodySmall?.copyWith(color: theme.hintColor),
            ),
            onChanged: (_) => setState(() {}),
          ),
        ),
      ],
    );
  }

  void _fillRemainingAmount() {
    double remaining = _remaining;

    // Önce mevcut girilen tutarları temizle
    _cashAmountCtrl.text = '0,00';
    _cardAmountCtrl.text = '0,00';
    _transferAmountCtrl.text = '0,00';
    _deferredAmountCtrl.text = '0,00';

    // Kalan tutarı nakit alanına yaz
    if (remaining > 0) {
      _cashAmountCtrl.text = remaining.toStringAsFixed(2).replaceAll('.', ',');
    }

    setState(() {});
  }

  void _processPartialPayment() {
    // Parçalı ödeme tutarlarını oku
    final cashAmount = double.tryParse(_cashAmountCtrl.text.replaceAll(',', '.')) ?? 0.0;
    final cardAmount = double.tryParse(_cardAmountCtrl.text.replaceAll(',', '.')) ?? 0.0;
    final transferAmount = double.tryParse(_transferAmountCtrl.text.replaceAll(',', '.')) ?? 0.0;
    final deferredAmount = double.tryParse(_deferredAmountCtrl.text.replaceAll(',', '.')) ?? 0.0;

    // Ödeme listesini oluştur
    final payments = <PaymentEntry>[];

    if (cashAmount > 0) {
      payments.add(PaymentEntry(method: PaymentMethod.cash, amount: cashAmount));
    }
    if (cardAmount > 0) {
      payments.add(PaymentEntry(method: PaymentMethod.card, amount: cardAmount));
    }
    if (transferAmount > 0) {
      payments.add(PaymentEntry(method: PaymentMethod.transfer, amount: transferAmount));
    }
    if (deferredAmount > 0) {
      payments.add(PaymentEntry(method: PaymentMethod.deferred, amount: deferredAmount));
    }

    // Toplam ödeme tutarını kontrol et
    final totalPayment = cashAmount + cardAmount + transferAmount + deferredAmount;
    final remaining = _totalAfterCartDiscount - totalPayment;

    if (remaining > 0.01) {
      // 0.01 tolerans
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Kalan tutar: ${remaining.toStringAsFixed(2)} ${widget.currencySymbol}'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Ödemeyi tamamla
    widget.onConfirm?.call(payments, _cartDiscount, _isPartialPayment);
    Navigator.of(context).pop();
  }

  void _showCustomerSelection() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      clipBehavior: Clip.antiAlias,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: CustomerSelectionSheet(
          onCustomerSelected: (customer) {
            setState(() {
              _selectedCustomer = customer;
            });
            if (customer != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${customer.name} seçildi'),
                  backgroundColor: AppColors.primary,
                ),
              );
            }
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _cartDiscountCtrl.dispose();
    _cashAmountCtrl.dispose();
    _cardAmountCtrl.dispose();
    _transferAmountCtrl.dispose();
    _deferredAmountCtrl.dispose();
    super.dispose();
  }
}

enum PaymentMethod { cash, card, transfer, deferred }

extension on PaymentMethod {
  String get label {
    switch (this) {
      case PaymentMethod.cash:
        return 'Nakit';
      case PaymentMethod.card:
        return 'Kredi Kartı';
      case PaymentMethod.transfer:
        return 'Havale/EFT';
      case PaymentMethod.deferred:
        return 'Veresiye';
    }
  }
}

class PaymentEntry {
  final PaymentMethod method;
  final double amount;

  const PaymentEntry({required this.method, required this.amount});
}

class _CartRow extends StatefulWidget {
  final CartSheetItem item;
  final ValueChanged<int> onQuantityChanged;
  final ValueChanged<double> onDiscountChanged;
  final VoidCallback onRemove;

  const _CartRow({
    required this.item,
    required this.onQuantityChanged,
    required this.onDiscountChanged,
    required this.onRemove,
  });

  @override
  State<_CartRow> createState() => _CartRowState();
}

class _CartRowState extends State<_CartRow> {
  late int _quantity;
  late double _discount;

  @override
  void initState() {
    super.initState();
    _quantity = widget.item.quantity;
    _discount = widget.item.discount;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      constraints: const BoxConstraints(
        minHeight: 120, // Minimum yükseklik - iki satırlı isimler için yeterli alan
      ),
      decoration: BoxDecoration(
        border: Border.all(color: theme.dividerColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.item.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        height: 1.3, // Satır yüksekliği - iki satır için optimize
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.item.note,
                      style: theme.textTheme.labelSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: widget.onRemove,
                icon: const Icon(Icons.close_rounded),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              )
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    const Icon(Icons.discount_outlined, size: 18),
                    const SizedBox(width: 6),
                    SizedBox(
                      width: 100,
                      child: TextField(
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(hintText: 'İndirim'),
                        controller: TextEditingController(text: _discount == 0 ? '' : _discount.toStringAsFixed(2)),
                        onSubmitted: (_) {},
                        onChanged: (v) {
                          final val = double.tryParse(v.replaceAll(',', '.')) ?? 0;
                          setState(() => _discount = val);
                          widget.onDiscountChanged(val);
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 140,
                child: QuantityStepper(
                  value: _quantity,
                  onChanged: (v) {
                    setState(() => _quantity = v);
                    widget.onQuantityChanged(v);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Birim: ${widget.item.price.toStringAsFixed(2)}', style: theme.textTheme.labelSmall),
              Text('KDV: %${widget.item.vatRate}', style: theme.textTheme.labelSmall),
            ],
          )
        ],
      ),
    );
  }
}
