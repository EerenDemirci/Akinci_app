import 'package:flutter/material.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:synclist/src/features/FastSale/presentation/widgets/cart_sheet.dart';
import 'package:synclist/src/features/FastSale/presentation/widgets/product_card.dart';

class FastSalePage extends StatefulWidget {
  const FastSalePage({super.key});

  @override
  State<FastSalePage> createState() => _FastSalePageState();
}

class _FastSalePageState extends State<FastSalePage> {
  final TextEditingController _barcodeOrSearchController = TextEditingController();
  final TextEditingController _productSearchController = TextEditingController();

  // Mock data
  final List<_Product> _allProducts = List.generate(
    20,
    (index) => _Product(
      id: 'P$index',
      name: 'Ürün $index',
      sku: 'SKU-${1000 + index}',
      barcode: 'BRC-${900000 + index}',
      price: index % 7 == 0 ? -10.0 : -1.0, // Görselde negatif örnekler vardı
      stock: index % 5 == 0 ? -1 : 0,
      vatRate: 20,
    ),
  );

  final Map<String, _CartItem> _cart = {};

  List<_Product> get _filteredProducts {
    final text = _productSearchController.text.trim().toLowerCase();
    if (text.isEmpty) return _allProducts;
    return _allProducts
        .where((p) =>
            p.name.toLowerCase().contains(text) ||
            p.sku.toLowerCase().contains(text) ||
            p.barcode.toLowerCase().contains(text))
        .toList();
  }

  double get _subTotal =>
      _cart.values.fold(0.0, (sum, item) => sum + (item.product.price * item.quantity) - item.discount);
  double get _vat => _cart.values.fold(
      0.0, (sum, item) => sum + (((item.product.price * item.quantity) - item.discount) * item.product.vatRate / 100));
  double get _total => _subTotal + _vat;

  void _addToCart(_Product product, int quantity, double discount) {
    final current = _cart[product.id];
    setState(() {
      if (current == null) {
        _cart[product.id] = _CartItem(product: product, quantity: quantity, discount: discount);
      } else {
        _cart[product.id] =
            current.copyWith(quantity: current.quantity + quantity, discount: current.discount + discount);
      }
    });
  }

  void _removeFromCart(String productId) {
    setState(() {
      _cart.remove(productId);
    });
  }

  void _updateCartItem(String productId, {int? quantity, double? discount}) {
    final current = _cart[productId];
    if (current == null) return;
    setState(() {
      _cart[productId] =
          current.copyWith(quantity: quantity ?? current.quantity, discount: discount ?? current.discount);
    });
  }

  void _openCartSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Theme.of(context).bottomSheetTheme.backgroundColor,
      builder: (context) {
        return CartSheet(
          items: _cart.values
              .map((e) => CartSheetItem(
                    id: e.product.id,
                    title: e.product.name,
                    note: e.product.sku,
                    price: e.product.price,
                    vatRate: e.product.vatRate,
                    quantity: e.quantity,
                    discount: e.discount,
                  ))
              .toList(),
          onQuantityChanged: (id, q) => _updateCartItem(id, quantity: q),
          onDiscountChanged: (id, d) => _updateCartItem(id, discount: d),
          onRemove: _removeFromCart,
          subTotal: _subTotal,
          vatTotal: _vat,
          grandTotal: _total,
        );
      },
    );
  }

  @override
  void dispose() {
    _barcodeOrSearchController.dispose();
    _productSearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: SizedBox(
          height: 44,
          child: TextField(
            controller: _barcodeOrSearchController,
            decoration: InputDecoration(
              hintText: 'Barkod girin veya taratın…',
              prefixIcon: const Icon(Icons.qr_code_scanner_rounded),
              suffixIcon: IconButton(
                icon: const Icon(Icons.search_rounded),
                onPressed: () {},
              ),
            ),
            onSubmitted: (_) {},
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            tooltip: 'Varsayılan Kasa',
            icon: const Icon(Icons.point_of_sale_rounded),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: () {},
            tooltip: 'Müşteri Seç',
            icon: const Icon(Icons.person_search_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _productSearchController,
              decoration: const InputDecoration(
                hintText: 'Ürün ara…',
                prefixIcon: Icon(Icons.search_rounded),
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: .45,
              ),
              itemCount: _filteredProducts.length,
              itemBuilder: (context, index) {
                final p = _filteredProducts[index];
                final inCart = _cart.containsKey(p.id);
                final existing = _cart[p.id];
                return ProductCard(
                  barcode: p.barcode,
                  title: p.name,
                  sku: p.sku,
                  price: p.price,
                  vatRate: p.vatRate,
                  stockInfo: 'Stok: ${p.stock} Adet',
                  initialQuantity: inCart ? existing!.quantity : 1,
                  onAddToCart: (q, d) => _addToCart(p, q, d),
                  onRemoveFromCart: inCart ? () => _removeFromCart(p.id) : null,
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: _cart.isEmpty
          ? null
          : FloatingActionButton.extended(
              backgroundColor: AppColors.primary,
              onPressed: _openCartSheet,
              icon: const Icon(Icons.shopping_cart_rounded, color: Colors.white),
              label: Text(
                'Sepet • ${_cart.length} • ${_total.toStringAsFixed(2)} TRY',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
              ),
            ),
    );
  }
}

class _Product {
  final String id;
  final String name;
  final String sku;
  final String barcode;
  final double price;
  final int stock;
  final int vatRate;

  const _Product({
    required this.id,
    required this.name,
    required this.sku,
    required this.barcode,
    required this.price,
    required this.stock,
    required this.vatRate,
  });
}

class _CartItem {
  final _Product product;
  final int quantity;
  final double discount;

  const _CartItem({required this.product, required this.quantity, required this.discount});

  _CartItem copyWith({_Product? product, int? quantity, double? discount}) {
    return _CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      discount: discount ?? this.discount,
    );
  }
}
