import 'package:flutter/material.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:synclist/src/features/FastSale/presentation/widgets/quantity_stepper.dart';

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

class CartSheet extends StatelessWidget {
  final List<CartSheetItem> items;
  final void Function(String id, int quantity) onQuantityChanged;
  final void Function(String id, double discount) onDiscountChanged;
  final void Function(String id) onRemove;
  final double subTotal;
  final double vatTotal;
  final double grandTotal;

  const CartSheet({
    super.key,
    required this.items,
    required this.onQuantityChanged,
    required this.onDiscountChanged,
    required this.onRemove,
    required this.subTotal,
    required this.vatTotal,
    required this.grandTotal,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.85,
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
              Expanded(
                child: ListView.separated(
                  controller: controller,
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return _CartRow(
                      item: item,
                      onQuantityChanged: (q) => onQuantityChanged(item.id, q),
                      onDiscountChanged: (d) => onDiscountChanged(item.id, d),
                      onRemove: () => onRemove(item.id),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: theme.dividerColor)),
                ),
                child: Column(
                  children: [
                    _line('Ara Toplam', subTotal, theme),
                    const SizedBox(height: 4),
                    _line('KDV', vatTotal, theme),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Toplam Tutar', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                        Text('${grandTotal.toStringAsFixed(2)} TRY',
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                            icon: const Icon(Icons.payments_rounded, color: Colors.white),
                            label: const Text('Nakit', style: TextStyle(color: Colors.white)),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),
                            icon: const Icon(Icons.credit_card_rounded, color: Colors.white),
                            label: const Text('Kredi Kartı', style: TextStyle(color: Colors.white)),
                          ),
                        ),
                      ],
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

  Widget _line(String label, double value, ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: theme.textTheme.bodyMedium),
        Text('${value.toStringAsFixed(2)} TRY', style: theme.textTheme.bodyMedium),
      ],
    );
  }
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
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: theme.dividerColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.item.title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(widget.item.note, style: theme.textTheme.labelSmall),
                  ],
                ),
              ),
              IconButton(
                onPressed: widget.onRemove,
                icon: const Icon(Icons.close_rounded),
              )
            ],
          ),
          const SizedBox(height: 8),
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
