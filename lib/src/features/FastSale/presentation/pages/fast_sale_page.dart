import 'package:flutter/material.dart';
import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/features/FastSale/presentation/bloc/fastsale_bloc.dart';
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
  final ScrollController _scrollController = ScrollController();
  final List<_Product> _products = [];
  int _currentPage = 1;
  final int _perPage = 20;
  bool _isLoading = false;
  bool _hasMore = true;
  Timer? _searchDebounce;
  String _lastSearch = '';
  String _requestSearchSnapshot = '';
  late final FastsaleBloc _bloc;

  final Map<String, _CartItem> _cart = {};

  @override
  void initState() {
    super.initState();
    _bloc = FastsaleBloc(fastSaleRepository: FastSaleRepository());
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(FastsaleEvent.getListProducts('desc', null, _currentPage, _perPage, '', 'id'));
    });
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

  void _onAddProduct() {
    final barcodeCtrl = TextEditingController();
    final nameCtrl = TextEditingController();
    final priceCtrl = TextEditingController(text: '0');
    final openingStockCtrl = TextEditingController(text: '0');
    String currency = 'TRY';
    int vatPercentage = 0;
    String unit = 'C62';
    String type = 'tracked';
    bool isSaving = false;

    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: Theme.of(context).bottomSheetTheme.backgroundColor,
        builder: (context) {
          return StatefulBuilder(builder: (context, setSheet) {
            Future<void> onSave() async {
              if (isSaving) return;
              setSheet(() => isSaving = true);
              final res = await FastSaleRepository().createProductWithParams(
                name: nameCtrl.text.trim(),
                barcode: barcodeCtrl.text.trim(),
                retailSellingPrice: double.tryParse(priceCtrl.text.trim()) ?? 0,
                retailCurrency: currency,
                taxRate: '${vatPercentage}_kdv',
                unitCode: unit,
                type: type,
                quantity: int.tryParse(openingStockCtrl.text.trim()) ?? 0,
                categoryIds: const <int>[],
              );
              setSheet(() => isSaving = false);
              final bool success =
                  res is Map<String, dynamic> ? (res['success'] == true) : (res is bool ? res == true : false);
              if (success) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ürün oluşturuldu')));
                  Navigator.of(context).pop();
                  _resetAndFetch();
                }
              } else {
                final String message =
                    res is Map<String, dynamic> ? (res['message']?.toString() ?? 'Kayıt başarısız') : 'Kayıt başarısız';
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
                }
              }
            }

            return SingleChildScrollView(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.add_circle_outline),
                      const SizedBox(width: 8),
                      Text('Yeni Ürün Ekle', style: Theme.of(context).textTheme.titleLarge),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('Temel bilgileri doldurup kaydedin.', style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 16),
                  Text('Barkod'),
                  TextField(controller: barcodeCtrl, decoration: const InputDecoration(hintText: 'Barkod girin...')),
                  const SizedBox(height: 12),
                  Text('Ürün Adı'),
                  TextField(controller: nameCtrl, decoration: const InputDecoration(hintText: 'Ürün adı...')),
                  const SizedBox(height: 12),
                  Text('Fiyat'),
                  TextField(
                    controller: priceCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(hintText: '0'),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          const Text('Para Birimi'),
                          DropdownButtonFormField<String>(
                            value: currency,
                            items: const [
                              DropdownMenuItem(value: 'TRY', child: Text('Türk Lirası')),
                              DropdownMenuItem(value: 'USD', child: Text('Amerikan Doları')),
                              DropdownMenuItem(value: 'EUR', child: Text('Euro')),
                              DropdownMenuItem(value: 'GBP', child: Text('İngiliz Sterlini')),
                            ],
                            onChanged: (v) => setSheet(() => currency = v ?? 'TRY'),
                          ),
                        ]),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          const Text('KDV'),
                          DropdownButtonFormField<int>(
                            value: vatPercentage,
                            items: const [
                              DropdownMenuItem(value: 0, child: Text('%0 KDV')),
                              DropdownMenuItem(value: 1, child: Text('%1 KDV')),
                              DropdownMenuItem(value: 10, child: Text('%10 KDV')),
                              DropdownMenuItem(value: 20, child: Text('%20 KDV')),
                            ],
                            onChanged: (v) => setSheet(() => vatPercentage = v ?? 0),
                          ),
                        ]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          const Text('Birim'),
                          DropdownButtonFormField<String>(
                            value: unit,
                            items: const [
                              DropdownMenuItem(value: 'C62', child: Text('C62')),
                              DropdownMenuItem(value: 'MON', child: Text('MON')),
                              DropdownMenuItem(value: '5C', child: Text('5C')),
                              DropdownMenuItem(value: 'T3', child: Text('T3')),
                              DropdownMenuItem(value: 'QB', child: Text('QB')),
                              DropdownMenuItem(value: 'PR', child: Text('PR')),
                              DropdownMenuItem(value: 'SA', child: Text('SA')),
                              DropdownMenuItem(value: 'MIN', child: Text('MIN')),
                              DropdownMenuItem(value: 'DMQ', child: Text('DMQ')),
                              DropdownMenuItem(value: 'BE', child: Text('BE')),
                              DropdownMenuItem(value: 'LM', child: Text('LM')),
                              DropdownMenuItem(value: 'DZN', child: Text('DZN')),
                              DropdownMenuItem(value: 'GRM', child: Text('GRM')),
                              DropdownMenuItem(value: 'DAY', child: Text('DAY')),
                              DropdownMenuItem(value: 'WEE', child: Text('WEE')),
                              DropdownMenuItem(value: 'H18', child: Text('H18')),
                              DropdownMenuItem(value: 'INQ', child: Text('INQ')),
                              DropdownMenuItem(value: 'CT', child: Text('CT')),
                              DropdownMenuItem(value: 'KGM', child: Text('KGM')),
                              DropdownMenuItem(value: 'B32', child: Text('B32')),
                              DropdownMenuItem(value: 'KMT', child: Text('KMT')),
                              DropdownMenuItem(value: 'KWH', child: Text('KWH')),
                              DropdownMenuItem(value: 'PK', child: Text('PK')),
                              DropdownMenuItem(value: 'BB', child: Text('BB')),
                              DropdownMenuItem(value: 'BX', child: Text('BX')),
                              DropdownMenuItem(value: 'LTR', child: Text('LTR')),
                              DropdownMenuItem(value: 'MTR', child: Text('MTR')),
                              DropdownMenuItem(value: 'MTK', child: Text('MTK')),
                              DropdownMenuItem(value: 'MTQ', child: Text('MTQ')),
                              DropdownMenuItem(value: 'MLT', child: Text('MLT')),
                              DropdownMenuItem(value: 'MMT', child: Text('MMT')),
                              DropdownMenuItem(value: 'MMK', child: Text('MMK')),
                              DropdownMenuItem(value: 'MMQ', child: Text('MMQ')),
                              DropdownMenuItem(value: 'PA', child: Text('PA')),
                              DropdownMenuItem(value: 'RO', child: Text('RO')),
                              DropdownMenuItem(value: 'HUR', child: Text('HUR')),
                              DropdownMenuItem(value: 'SEC', child: Text('SEC')),
                              DropdownMenuItem(value: 'CLT', child: Text('CLT')),
                              DropdownMenuItem(value: 'CMT', child: Text('CMT')),
                              DropdownMenuItem(value: 'CMK', child: Text('CMK')),
                              DropdownMenuItem(value: 'CMQ', child: Text('CMQ')),
                              DropdownMenuItem(value: 'NIU', child: Text('NIU')),
                              DropdownMenuItem(value: 'SET', child: Text('SET')),
                              DropdownMenuItem(value: '5B', child: Text('5B')),
                              DropdownMenuItem(value: 'EA', child: Text('EA')),
                              DropdownMenuItem(value: 'T0', child: Text('T0')),
                              DropdownMenuItem(value: 'TN', child: Text('TN')),
                              DropdownMenuItem(value: '26', child: Text('26')),
                              DropdownMenuItem(value: 'CCT', child: Text('CCT')),
                              DropdownMenuItem(value: 'SW', child: Text('SW')),
                              DropdownMenuItem(value: 'ANN', child: Text('ANN')),
                            ],
                            onChanged: (v) => setSheet(() => unit = v ?? 'C62'),
                          ),
                        ]),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          const Text('Ürün Tipi'),
                          DropdownButtonFormField<String>(
                            value: type,
                            items: const [
                              DropdownMenuItem(value: 'tracked', child: Text('Takipli')),
                              DropdownMenuItem(value: 'untracked', child: Text('Takipsiz')),
                            ],
                            onChanged: (v) => setSheet(() => type = v ?? 'tracked'),
                          ),
                        ]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text('Başlangıç Stok'),
                  TextField(
                    controller: openingStockCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(hintText: '0'),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: isSaving ? null : onSave,
                          child: isSaving
                              ? const SizedBox(height: 16, width: 16, child: CircularProgressIndicator(strokeWidth: 2))
                              : const Text('Kaydet'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Vazgeç'),
                  ),
                ],
              ),
            );
          });
        });
  }

  @override
  void dispose() {
    _barcodeOrSearchController.dispose();
    _productSearchController.dispose();
    _scrollController.dispose();
    _searchDebounce?.cancel();
    _bloc.close();
    super.dispose();
  }

  void _onScroll() {
    if (!_hasMore || _isLoading) return;
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      _fetchPage();
    }
  }

  void _resetAndFetch() {
    setState(() {
      _products.clear();
      _currentPage = 1;
      _hasMore = true;
    });
    _fetchPage(force: true);
  }

  void _fetchPage({bool force = false}) {
    if (_isLoading && !force) return;
    setState(() {
      _isLoading = true;
    });
    _requestSearchSnapshot = _productSearchController.text.trim();
    _bloc.add(FastsaleEvent.getListProducts(
      'desc',
      null,
      _currentPage,
      _perPage,
      _requestSearchSnapshot,
      'id',
    ));
  }

  void _onSearchChanged() {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 400), () {
      final q = _productSearchController.text.trim();
      if (q.isEmpty || q.length >= 2) {
        if (q == _lastSearch) return;
        _lastSearch = q;
        _resetAndFetch();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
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
                  onPressed: () {
                    _productSearchController.text = _barcodeOrSearchController.text;
                    _resetAndFetch();
                  },
                ),
              ),
              onChanged: (v) {
                _productSearchController.text = v;
                _onSearchChanged();
              },
              onSubmitted: (_) {
                _productSearchController.text = _barcodeOrSearchController.text;
                _resetAndFetch();
              },
            ),
          ),
          actions: [
            IconButton(
              onPressed: _onAddProduct,
              tooltip: 'Ürün Ekle',
              icon: const Icon(Icons.add_circle_outline),
            ),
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
        body: BlocListener<FastsaleBloc, FastsaleState>(
          listener: (context, state) {
            state.maybeWhen(
              loaded: (listProducts) {
                if (_requestSearchSnapshot != _productSearchController.text.trim()) {
                  // Stale response for a previous search; stop spinner but don't mutate list
                  setState(() {
                    _isLoading = false;
                  });
                  return;
                }
                final items = listProducts
                    .map((m) => _Product(
                          id: m.id.toString(),
                          name: m.name,
                          sku: m.sku ?? '',
                          barcode: m.barcode ?? '',
                          price: m.retailSellingPrice?.toDouble() ?? 0,
                          stock: m.stockQuantity ?? 0,
                          vatRate: m.retailTaxRate?.percentage ?? 0,
                          currency: m.retailCurrency?.symbol ?? 'TRY',
                        ))
                    .toList();
                setState(() {
                  _products.addAll(items);
                  _isLoading = false;
                  _currentPage += 1;
                  if (items.length < _perPage) {
                    _hasMore = false;
                  }
                });
              },
              error: (message) {
                // Even if stale, ensure spinner is cleared
                setState(() {
                  _isLoading = false;
                  _hasMore = false;
                });
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
              },
              orElse: () {},
            );
          },
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: TextField(
                  controller: _productSearchController,
                  decoration: InputDecoration(
                    hintText: 'Ürün ara…',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.search_rounded),
                      onPressed: _resetAndFetch,
                    ),
                  ),
                  onChanged: (_) => _onSearchChanged(),
                  onSubmitted: (_) => _resetAndFetch(),
                ),
              ),
              Expanded(
                child: Stack(
                  children: [
                    if (_products.isEmpty && !_isLoading)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.search_off_rounded,
                                size: 64,
                                color: Theme.of(context).hintColor,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Sonuç bulunamadı',
                                style: Theme.of(context).textTheme.titleMedium,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Arama kriterlerinizi değiştirip tekrar deneyin.',
                                style: Theme.of(context).textTheme.bodySmall,
                                textAlign: TextAlign.center,
                              ),
                              if (_productSearchController.text.isNotEmpty) ...[
                                const SizedBox(height: 12),
                                TextButton.icon(
                                  onPressed: () {
                                    _productSearchController.clear();
                                    _resetAndFetch();
                                  },
                                  icon: const Icon(Icons.clear_rounded),
                                  label: const Text('Aramayı temizle'),
                                ),
                              ],
                            ],
                          ),
                        ),
                      )
                    else
                      GridView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: .45,
                        ),
                        itemCount: _products.length,
                        itemBuilder: (context, index) {
                          final p = _products[index];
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
                            currency: p.currency,
                          );
                        },
                      ),
                    if (_isLoading)
                      const Align(
                        alignment: Alignment.bottomCenter,
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 16),
                          child: CircularProgressIndicator(),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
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
  final String currency;

  const _Product({
    required this.id,
    required this.name,
    required this.sku,
    required this.barcode,
    required this.price,
    required this.stock,
    required this.vatRate,
    required this.currency,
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
