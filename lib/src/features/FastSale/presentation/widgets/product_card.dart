import 'package:flutter/material.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:synclist/src/features/FastSale/presentation/widgets/quantity_stepper.dart';

class ProductCard extends StatefulWidget {
  final String barcode;
  final String title;
  final String sku;
  final double price;
  final int vatRate;
  final String stockInfo;
  final int initialQuantity;
  final void Function(int quantity, double discount) onAddToCart;
  final VoidCallback? onRemoveFromCart;

  const ProductCard({
    super.key,
    required this.barcode,
    required this.title,
    required this.sku,
    required this.price,
    required this.vatRate,
    required this.stockInfo,
    required this.initialQuantity,
    required this.onAddToCart,
    this.onRemoveFromCart,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  late int _quantity;

  @override
  void initState() {
    super.initState();
    _quantity = widget.initialQuantity;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final Color containerBorder = theme.dividerColor;
    final double priceWithVat = widget.price > 0 ? (widget.price * (1 + (widget.vatRate / 100))) : 0;

    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: containerBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Barcode area
          Container(
            height: 64,
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: CustomPaint(
              painter: _BarcodePainter(color: theme.colorScheme.onSurface.withOpacity(.85)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text(
              widget.barcode,
              textAlign: TextAlign.center,
              style: theme.textTheme.labelSmall,
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.price.toStringAsFixed(2),
                    style: theme.textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(widget.sku, style: theme.textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        priceWithVat.toStringAsFixed(0),
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text('TRY', style: theme.textTheme.titleSmall),
                      const SizedBox(width: 8),
                      Text('(%${widget.vatRate} KDV)', style: theme.textTheme.labelSmall),
                    ],
                  ),
                  const SizedBox(height: 8),
                  _StockLine(text: widget.stockInfo, theme: theme),
                  const SizedBox(height: 12),
                  Text('Miktar', style: theme.textTheme.titleSmall),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: QuantityStepper(
                      value: _quantity,
                      onChanged: (v) => setState(() => _quantity = v),
                      height: 44,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: widget.onRemoveFromCart == null
                        ? ElevatedButton.icon(
                            onPressed: () => widget.onAddToCart(_quantity, 0),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            icon: const Icon(Icons.shopping_cart_rounded, color: Colors.white),
                            label: const Text('Sepete Ekle', style: TextStyle(color: Colors.white)),
                          )
                        : ElevatedButton.icon(
                            onPressed: widget.onRemoveFromCart,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.error,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            icon: const Icon(Icons.remove_shopping_cart_rounded, color: Colors.white),
                            label: const Text('Sepetten Çıkar', style: TextStyle(color: Colors.white)),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StockLine extends StatelessWidget {
  final String text;
  final ThemeData theme;
  const _StockLine({required this.text, required this.theme});

  @override
  Widget build(BuildContext context) {
    // Try to split like: "Stok: 0 Adet"
    final RegExp firstNumber = RegExp(r'(-?\d+)');
    final match = firstNumber.firstMatch(text);
    if (match == null) {
      return Text(text, style: theme.textTheme.labelSmall);
    }
    final number = match.group(0) ?? '';
    final before = text.substring(0, match.start);
    final after = text.substring(match.end);
    return RichText(
      text: TextSpan(
        style: theme.textTheme.labelSmall,
        children: [
          TextSpan(text: before),
          TextSpan(text: number, style: theme.textTheme.labelSmall?.copyWith(color: AppColors.error)),
          TextSpan(text: after),
        ],
      ),
    );
  }
}

class _BarcodePainter extends CustomPainter {
  final Color color;
  _BarcodePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = 2;

    // Simple faux-barcode stripes
    double x = 12;
    int i = 0;
    while (x < size.width - 12) {
      final double top = 8;
      final double bottom = size.height - 8;
      canvas.drawLine(Offset(x, top), Offset(x, bottom), paint);
      // vary spacing for a barcode-like look
      x += (i % 4 == 0) ? 6 : 3;
      i++;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
