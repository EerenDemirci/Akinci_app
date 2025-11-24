import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/models/list_products_model.dart';
import '../widgets/customer_selection_sheet.dart';
import '../widgets/cashier_selection_sheet.dart';
import '../../data/repositories/fast_sale_repository.dart';

class CartPage extends StatefulWidget {
  final Map<int, int> cartItems; // productId -> quantity (int olarak)
  final List<ListProductsModel> products; // Ürün listesi (model objesi)

  const CartPage({
    super.key,
    required this.cartItems,
    required this.products,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // Müşteri seçimi
  String _selectedCustomerName = 'Perakende Müşteri';
  String _selectedCustomerSubtitle = '(Depo)';

  // Kasa durumu
  bool _isCashierOpen = false;
  String _selectedCashier = 'Varsayılan Kasa';
  int? _selectedCashBoxId;

  // Sepetteki indirim
  double _cartDiscount = 0.0;

  // Her ürün için indirim
  final Map<String, double> _productDiscounts = {};
  
  // Sepet miktarları (state olarak tutuluyor - güncellemeler burada yapılacak)
  late Map<int, int> _cartItems;
  
  final FastSaleRepository _repository = FastSaleRepository();
  
  @override
  void initState() {
    super.initState();
    // Widget'tan gelen cartItems'ı kopyala (state için)
    _cartItems = Map<int, int>.from(widget.cartItems);
    // Son seçilen kasayı yükle
    _loadLastSelectedCashier();
  }
  
  Future<void> _loadLastSelectedCashier() async {
    try {
      print('🔵 [CartPage] _loadLastSelectedCashier başladı...');
      final prefs = await SharedPreferences.getInstance();
      final lastCashBoxId = prefs.getInt('last_selected_cash_box_id');
      print('🔵 [CartPage] Son seçilen kasa ID: $lastCashBoxId');
      
      // Kasaları çek
      final cashBoxesResponse = await _repository.getListCashBoxes();
      
      if (cashBoxesResponse != null && cashBoxesResponse.success == true) {
        final cashBoxes = cashBoxesResponse.data ?? [];
        print('🔵 [CartPage] ${cashBoxes.length} kasa bulundu');
        
        if (cashBoxes.isEmpty) {
          print('⚠️ [CartPage] Hiç kasa yok!');
          return;
        }
        
        // Varsayılan kasayı bul (ismi "Varsayılan" içeren)
        final defaultCashBox = cashBoxes.firstWhere(
          (c) => c.name.contains('Varsayılan'),
          orElse: () => cashBoxes.first,
        );
        print('🔵 [CartPage] Varsayılan kasa: ${defaultCashBox.name} (ID: ${defaultCashBox.id})');
        
        // Eğer daha önce işlem yapıldıysa (lastCashBoxId varsa)
        if (lastCashBoxId != null) {
          // Son seçilen kasayı bul
          final lastCashBox = cashBoxes.firstWhere(
            (c) => c.id == lastCashBoxId,
            orElse: () => defaultCashBox,
          );
          print('🔵 [CartPage] Son işlem yapılan kasa: ${lastCashBox.name} (ID: ${lastCashBox.id}, active: ${lastCashBox.hasActiveSession})');
          
          if (mounted) {
            setState(() {
              _selectedCashBoxId = lastCashBox.id;
              _selectedCashier = lastCashBox.name;
              _isCashierOpen = lastCashBox.hasActiveSession;
            });
            print('✅ [CartPage] State güncellendi (son işlem yapılan kasa)');
          }
        } else {
          // İlk açılış - varsayılan kasayı göster
          print('🔵 [CartPage] İlk açılış - varsayılan kasa gösteriliyor');
          if (mounted) {
            setState(() {
              _selectedCashBoxId = defaultCashBox.id;
              _selectedCashier = defaultCashBox.name;
              _isCashierOpen = defaultCashBox.hasActiveSession;
            });
            print('✅ [CartPage] State güncellendi (varsayılan kasa)');
          }
        }
      }
    } catch (e) {
      print('❌ [CartPage] Kasa bilgisi yüklenirken hata: $e');
    }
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
            if (customer != null) {
              setState(() {
                _selectedCustomerName = customer.name;
                _selectedCustomerSubtitle = customer.code ?? '(Depo)';
              });
            }
          },
        ),
      ),
    );
  }

  void _showCashierSelection() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: CashierSelectionSheet(
          isCashierOpen: _isCashierOpen,
          selectedCashBoxId: _selectedCashBoxId,
          onCashierSelected: (cashier, openingBalance) async {
            if (cashier != null) {
              print('🔵 [CartPage] onCashierSelected çağrıldı: ${cashier.name}, active: ${cashier.hasActiveSession}');
              
              // ÖNCE setState yap (UI hemen güncellenir)
              setState(() {
                _selectedCashBoxId = cashier.id;
                _selectedCashier = cashier.name;
                _isCashierOpen = cashier.hasActiveSession;
              });
              print('✅ [CartPage] State güncellendi');
              
              // SONRA locale kaydet (arka planda)
              try {
                final prefs = await SharedPreferences.getInstance();
                await prefs.setInt('last_selected_cash_box_id', cashier.id);
                print('✅ [CartPage] SharedPreferences\'a kaydedildi: ${cashier.id}');
              } catch (e) {
                print('⚠️ [CartPage] SharedPreferences kayıt hatası: $e');
              }
            }
          },
          onCloseDay: () async {
            print('🔵 [CartPage] onCloseDay çağrıldı');
            
            // ÖNCE setState yap
            setState(() {
              _isCashierOpen = false;
            });
            print('✅ [CartPage] State güncellendi (kasa kapatıldı)');
            
            // SONRA locale kaydet
            if (_selectedCashBoxId != null) {
              try {
                final prefs = await SharedPreferences.getInstance();
                await prefs.setInt('last_selected_cash_box_id', _selectedCashBoxId!);
                print('✅ [CartPage] SharedPreferences\'a kaydedildi (kapatılan kasa): $_selectedCashBoxId');
              } catch (e) {
                print('⚠️ [CartPage] SharedPreferences kayıt hatası: $e');
              }
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // _cartItems state'inden oku (güncel miktarlar burada)
    final cartItemList = _cartItems.entries
        .where((entry) => entry.value > 0)
        .map((entry) {
      try {
        final product = widget.products.firstWhere((p) => p.id == entry.key);
        return {
          'product': product,
          'quantity': entry.value,
          'discount': _productDiscounts[entry.key.toString()] ?? 0.0,
        };
      } catch (e) {
        // Ürün bulunamadı, atla
        print('⚠️ Product not found in cart: ${entry.key}');
        return null;
      }
    }).whereType<Map<String, dynamic>>().toList();

    final itemCount = cartItemList.length;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Müşteri ve Kasa seçimi kartları
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  // Müşteri seçimi kartı
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        _showCustomerSelection();
                      },
                      child: Container(
                        height: 140,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.12),
                              blurRadius: 16,
                              offset: const Offset(0, 4),
                              spreadRadius: 1,
                            ),
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // İkon - ortada
                            SvgPicture.asset(
                              'assets/icons/customer.svg',
                              width: 32,
                              height: 32,
                              colorFilter: ColorFilter.mode(
                                Colors.grey[700]!,
                                BlendMode.srcIn,
                              ),
                            ),
                            const SizedBox(height: 6),
                            // Başlık - ortada
                            Text(
                              _selectedCustomerName,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            // Alt başlık - ortada
                            Text(
                              _selectedCustomerSubtitle,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[700],
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            // Açıklama - ortada
                            Text(
                              'Müşteri değiştirmek için tıklayın',
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey[600],
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Kasa seçimi kartı
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        _showCashierSelection();
                      },
                      child: Container(
                        height: 140,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        decoration: BoxDecoration(
                          color: _isCashierOpen
                              ? Colors.green[50]
                              : Colors.red[50],
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.12),
                              blurRadius: 16,
                              offset: const Offset(0, 4),
                              spreadRadius: 1,
                            ),
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // İkon - ortada
                            SvgPicture.asset(
                              'assets/icons/safe.svg',
                              width: 32,
                              height: 32,
                              fit: BoxFit.contain,
                              colorFilter: ColorFilter.mode(
                                _isCashierOpen
                                    ? Colors.green[700]!
                                    : Colors.red[700]!,
                                BlendMode.srcIn,
                              ),
                            ),
                            const SizedBox(height: 6),
                            // Başlık - ortada
                            Text(
                              _selectedCashier,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            // Açıklama - ortada
                            Text(
                              _isCashierOpen
                                  ? 'Kasa açık - Kapatmak için tıklayın'
                                  : 'Kasa kapalı - Açmak için tıklayın',
                              style: TextStyle(
                                fontSize: 10,
                                color: _isCashierOpen
                                    ? Colors.green[700]
                                    : Colors.red[700],
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Sepet içeriği
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                      spreadRadius: 2,
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.10),
                      blurRadius: 12,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Sepet başlığı
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          // Geri butonu
                          GestureDetector(
                            onTap: () {
                              // Güncellenmiş sepet miktarlarını geri döndür
                              context.pop(_cartItems);
                            },
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.arrow_back,
                                size: 20,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          // Sepet başlığı
                          const Text(
                            'Sepet',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(width: 8),
                          // Ürün sayısı badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '$itemCount',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                          const Spacer(),
                          // Sepeti iptal et butonu
                          GestureDetector(
                            onTap: () {
                              // Sepeti iptal et - tüm miktarları 0 yap
                              final emptyCart = <int, int>{};
                              context.pop(emptyCart);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.red[50],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.close,
                                    size: 16,
                                    color: Colors.red[600],
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Sepeti İptal Et',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.red[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // İndirim bilgisi
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        children: [
                          const Text(
                            'Sepette İndirim',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.visibility_outlined,
                            size: 16,
                            color: const Color(0xFF2E7D32),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${_cartDiscount.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2E7D32),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Ürün listesi
                    Expanded(
                      child: cartItemList.isEmpty
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.shopping_cart_outlined,
                                    size: 64,
                                    color: Colors.grey[400],
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'Sepetiniz boş',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : ListView.builder(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              itemCount: cartItemList.length,
                              itemBuilder: (context, index) {
                                final item = cartItemList[index];
                                final product = item['product'] as ListProductsModel;
                                final quantity = item['quantity'] as int;
                                final productDiscount = item['discount'] as double;
                                
                                // Fiyat direkt TL cinsinde geliyor (int olarak)
                                final productPrice = (product.retailSellingPrice ?? 0).toDouble();
                                final hasVAT = product.retailTaxRate != null && (product.retailTaxRate?.percentage ?? 0) > 0;
                                final vatRate = product.retailTaxRate?.percentage ?? 0;
                                final itemTotal = (productPrice * quantity) - productDiscount;

                                return _buildCartItem(
                                  productId: product.id.toString(),
                                  productName: product.name,
                                  productPrice: productPrice,
                                  quantity: quantity,
                                  hasVAT: hasVAT,
                                  vatRate: vatRate,
                                  discount: productDiscount,
                                  itemTotal: itemTotal,
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
            // Ödemeye Geç butonu
            Container(
              margin: const EdgeInsets.all(16),
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF2E7D32),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF2E7D32).withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: GestureDetector(
                onTap: () {
                  if (itemCount > 0) {
                    // TODO: Ödeme sayfasına git
                  } else {
                    // Sepette ürün yoksa uyarı göster
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Sepetiniz boş. Lütfen önce ürün ekleyin.'),
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }
                },
                child: Center(
                  child: Text(
                    'Ödemeye Geç',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: itemCount > 0 ? Colors.white : Colors.white70,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCartItem({
    required String productId,
    required String productName,
    required double productPrice,
    required int quantity,
    required bool hasVAT,
    required int vatRate,
    required double discount,
    required double itemTotal,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      constraints: const BoxConstraints(
        minHeight: 120, // Minimum yükseklik - iki satırlı isimler için yeterli alan
      ),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey[200]!,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 16,
            offset: const Offset(0, 4),
            spreadRadius: 1,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sol taraf: Ürün bilgileri
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Ürün adı
                Text(
                  productName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    height: 1.3, // Satır yüksekliği - iki satır için optimize
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 10),
                // Fiyat ve KDV
                Text(
                  '${productPrice.toInt()} TRY${hasVAT ? ' (%$vatRate KDV)' : ''}',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 8),
                // İndirim (göz ikonu ile) - sol aşağıda, fiyatın altında
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.visibility_outlined,
                      size: 14,
                      color: const Color(0xFF2E7D32),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      discount.toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Sağ taraf: Silme ikonu, toplam fiyat ve miktar seçici
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Sağ üst: Silme ikonu
              GestureDetector(
                onTap: () {
                  setState(() {
                    final id = int.tryParse(productId);
                    if (id != null) {
                      _cartItems[id] = 0;
                    }
                  });
                },
                child: Icon(
                  Icons.close,
                  size: 18,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 10),
              // Toplam fiyat - sağda, yeşil
              Text(
                '${itemTotal.toInt()} TRY',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D32),
                ),
              ),
              const SizedBox(height: 8),
              // Miktar seçici - sağda
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFF2E7D32),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Azalt butonu
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          final id = int.tryParse(productId);
                          if (id != null) {
                            final current = _cartItems[id] ?? 0;
                            if (current > 1) {
                              _cartItems[id] = current - 1;
                            } else {
                              _cartItems[id] = 0;
                            }
                          }
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        child: Icon(
                          Icons.remove,
                          size: 16,
                          color: const Color(0xFF2E7D32),
                        ),
                      ),
                    ),
                    // Miktar
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        quantity.toString(),
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2E7D32),
                        ),
                      ),
                    ),
                    // Artır butonu
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          final id = int.tryParse(productId);
                          if (id != null) {
                            final current = _cartItems[id] ?? 0;
                            _cartItems[id] = current + 1;
                          }
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        child: const Icon(
                          Icons.add,
                          size: 16,
                          color: Color(0xFF2E7D32),
                        ),
                      ),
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

}

