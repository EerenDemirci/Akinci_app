import 'dart:ui';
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
  String? _selectedCustomerId; // Müşteri ID'si (API için gerekli)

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
  
  // Ödeme modalı için state değişkenleri
  bool _isPartialPaymentEnabled = false;
  String _selectedPaymentMethod = '';
  Map<String, double> _paymentAmounts = {
    'Nakit': 0.0,
    'Kredi Kartı': 0.0,
    'Havale/EFT': 0.0,
    'Veresiye': 0.0,
  };
  // TextField controller'ları (parçalı ödeme için)
  final Map<String, TextEditingController> _paymentControllers = {};
  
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
                _selectedCustomerId = customer.id;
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

  // Toplam tutarı hesaplayan getter
  double get _totalAmount {
    final cartItemList = _cartItems.entries
        .where((entry) => entry.value > 0)
        .map((entry) {
      try {
        final product = widget.products.firstWhere((p) => p.id == entry.key);
        final productPrice = (product.retailSellingPrice ?? 0).toDouble();
        final quantity = entry.value;
        final productDiscount = _productDiscounts[entry.key.toString()] ?? 0.0;
        return (productPrice * quantity) - productDiscount;
      } catch (e) {
        return 0.0;
      }
    }).toList();
    
    final subtotal = cartItemList.fold(0.0, (sum, item) => sum + item);
    return (subtotal - _cartDiscount).clamp(0, double.infinity);
  }

  // Ödeme modalını göster
  void _showPaymentModal(BuildContext context) {
    // Sepet boşsa uyarı göster
    final itemCount = _cartItems.entries.where((entry) => entry.value > 0).length;
    if (itemCount == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: Colors.white,
                size: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'En az bir ürün eklemelisiniz',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
              ),
            ],
          ),
          backgroundColor: Colors.orange[600],
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.all(16),
        ),
      );
      return;
    }

    // Controller'ları başlat
    _initializePaymentControllers();

    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (BuildContext dialogContext) {
        return _buildPaymentModalDialog(dialogContext);
      },
    );
    // Modal kapandığında controller'ları dispose etme, sadece widget dispose edildiğinde dispose edilecek
  }

  // Payment controller'ları başlat
  void _initializePaymentControllers() {
    final paymentMethods = ['Nakit', 'Kredi Kartı', 'Havale/EFT', 'Veresiye'];
    for (final method in paymentMethods) {
      if (!_paymentControllers.containsKey(method)) {
        _paymentControllers[method] = TextEditingController(
          text: _paymentAmounts[method]! > 0 
              ? _paymentAmounts[method]!.toStringAsFixed(2) 
              : '',
        );
      } else {
        // Mevcut controller'ı güncelle
        final amount = _paymentAmounts[method] ?? 0.0;
        _paymentControllers[method]!.text = amount > 0 ? amount.toStringAsFixed(2) : '';
      }
    }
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
                                fontFamily: 'Inter',
                                letterSpacing: -0.2,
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
                                fontFamily: 'Inter',
                                letterSpacing: -0.2,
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
                                fontFamily: 'Inter',
                                letterSpacing: -0.2,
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
                                fontFamily: 'Inter',
                                letterSpacing: -0.2,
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
                                fontFamily: 'Inter',
                                letterSpacing: -0.2,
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
                              fontFamily: 'Inter',
                              letterSpacing: -0.2,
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
                                fontFamily: 'Inter',
                                letterSpacing: -0.2,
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
                                      fontFamily: 'Inter',
                                      letterSpacing: -0.2,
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
                              fontFamily: 'Inter',
                              letterSpacing: -0.2,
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
                              fontFamily: 'Inter',
                              letterSpacing: -0.2,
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
                                      fontFamily: 'Inter',
                                      letterSpacing: -0.2,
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
            GestureDetector(
              onTap: () {
                if (itemCount > 0) {
                  _showPaymentModal(context);
                } else {
                  // Sepette ürün yoksa uyarı göster
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Sepetiniz boş. Lütfen önce ürün ekleyin.',
                        style: TextStyle(
                          fontFamily: 'Inter', letterSpacing: -0.2,
                        ),
                      ),
                      backgroundColor: Colors.red,
                      duration: Duration(seconds: 2),
                    ),
                  );
                }
              },
              child: Container(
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
                child: Center(
                  child: Text(
                    'Ödemeye Geç',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: itemCount > 0 ? Colors.white : Colors.white70,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
              ),
            ),
            // NavBar için alt boşluk
            const SizedBox(height: 60),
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
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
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
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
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
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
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
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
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
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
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

  // Ödeme modalı dialog widget'ı
  Widget _buildPaymentModalDialog(BuildContext dialogContext) {
    return StatefulBuilder(
      builder: (context, setModalState) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: const EdgeInsets.all(20),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: GestureDetector(
                onTap: () {
                  // Klavyeyi kapat
                  FocusScope.of(context).unfocus();
                },
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Header
                      _buildPaymentHeader(dialogContext, setModalState),
                      // Payment Summary
                      _buildPaymentSummary(),
                      // Partial Payment Toggle
                      _buildPartialPaymentToggle(setModalState),
                      // Payment Methods
                      _buildPaymentMethods(setModalState),
                      // Action Buttons
                      _buildPaymentActionButtons(dialogContext, setModalState),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Ödeme modalı header
  Widget _buildPaymentHeader(
      BuildContext dialogContext, StateSetter setModalState) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Ödeme',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
          Row(
            children: [
              Text(
                '${_totalAmount.toInt()}',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF2E7D32),
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              Text(
                ' TRY',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(width: 16),
              GestureDetector(
                onTap: () {
                  Navigator.pop(dialogContext);
                },
                child: Icon(
                  Icons.close,
                  size: 24,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Ödeme özeti
  Widget _buildPaymentSummary() {
    // KDV ve ara toplam hesaplama
    final cartItemList = _cartItems.entries
        .where((entry) => entry.value > 0)
        .map((entry) {
      try {
        final product = widget.products.firstWhere((p) => p.id == entry.key);
        final productPrice = (product.retailSellingPrice ?? 0).toDouble();
        final quantity = entry.value;
        final productDiscount = _productDiscounts[entry.key.toString()] ?? 0.0;
        final vatRate = product.retailTaxRate?.percentage ?? 0;
        final itemSubtotal = (productPrice * quantity) - productDiscount;
        final itemVat = itemSubtotal * (vatRate / 100);
        final itemTotal = itemSubtotal + itemVat;
        return {
          'subtotal': itemSubtotal,
          'vat': itemVat,
          'total': itemTotal,
        };
      } catch (e) {
        return {'subtotal': 0.0, 'vat': 0.0, 'total': 0.0};
      }
    }).toList();
    
    final subtotal = cartItemList.fold(0.0, (sum, item) => sum + (item['subtotal'] as double));
    final vatTotal = cartItemList.fold(0.0, (sum, item) => sum + (item['vat'] as double));
    final totalAfterDiscount = (subtotal + vatTotal - _cartDiscount).clamp(0, double.infinity);
    final remaining = totalAfterDiscount - _paymentAmounts.values.fold(0.0, (sum, amount) => sum + amount);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Ara toplam',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              Text(
                '${subtotal.toStringAsFixed(2)} TRY',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'KDV',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              Text(
                '${vatTotal.toStringAsFixed(2)} TRY',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
          if (_cartDiscount > 0) ...[
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Sepet İndirimi',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
                Text(
                  '-${_cartDiscount.toStringAsFixed(2)} TRY',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.red[600],
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Kalan Tutar',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.red[600],
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              Text(
                '${remaining.toStringAsFixed(2)} TRY',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.red[600],
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            height: 1,
            color: Colors.grey[300],
          ),
        ],
      ),
    );
  }

  // Parçalı ödeme toggle
  Widget _buildPartialPaymentToggle(StateSetter setModalState) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Switch(
            value: _isPartialPaymentEnabled,
            onChanged: (value) {
              setModalState(() {
                _isPartialPaymentEnabled = value;
                if (!value) {
                  _selectedPaymentMethod = '';
                  _paymentAmounts = {
                    'Nakit': 0.0,
                    'Kredi Kartı': 0.0,
                    'Havale/EFT': 0.0,
                    'Veresiye': 0.0,
                  };
                  // Controller'ları temizle
                  for (final controller in _paymentControllers.values) {
                    controller.clear();
                  }
                } else {
                  // Parçalı ödeme açıldığında controller'ları başlat
                  _initializePaymentControllers();
                }
              });
            },
            activeColor: const Color(0xFF2E7D32),
          ),
          const SizedBox(width: 12),
          Text(
            'Parçalı Ödeme',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
        ],
      ),
    );
  }

  // Ödeme yöntemleri
  Widget _buildPaymentMethods(StateSetter setModalState) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          // İlk satır
          Row(
            children: [
              Expanded(
                  child: _buildPaymentMethodCard(
                      'Nakit', Icons.account_balance_wallet, setModalState)),
              const SizedBox(width: 8),
              Expanded(
                  child: _buildPaymentMethodCard(
                      'Kredi Kartı', Icons.credit_card, setModalState)),
            ],
          ),
          const SizedBox(height: 8),
          // İkinci satır
          Row(
            children: [
              Expanded(
                  child: _buildPaymentMethodCard(
                      'Havale/EFT', Icons.account_balance, setModalState)),
              const SizedBox(width: 8),
              Expanded(
                  child: _buildPaymentMethodCard(
                      'Veresiye', Icons.receipt, setModalState)),
            ],
          ),
        ],
      ),
    );
  }

  // Ödeme yöntemi kartı
  Widget _buildPaymentMethodCard(
      String title, IconData icon, StateSetter setModalState) {
    final isSelected = _selectedPaymentMethod == title;

    return GestureDetector(
      onTap: () {
        setModalState(() {
          _selectedPaymentMethod = title;

          // Parçalı ödeme kapalıysa, seçilen yönteme otomatik toplam tutarı ata
          if (!_isPartialPaymentEnabled) {
            // Önce tüm tutarları sıfırla
            _paymentAmounts = {
              'Nakit': 0.0,
              'Kredi Kartı': 0.0,
              'Havale/EFT': 0.0,
              'Veresiye': 0.0,
            };
            // Seçilen yönteme toplam tutarı ata
            _paymentAmounts[title] = _totalAmount;
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE8F5E8) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF2E7D32).withOpacity(0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 2),
                  ),
                  BoxShadow(
                    color: const Color(0xFF2E7D32).withOpacity(0.15),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 24,
              color: isSelected ? const Color(0xFF2E7D32) : Colors.grey[600],
            ),
            const SizedBox(height: 6),
            Text(
              title,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: isSelected ? const Color(0xFF2E7D32) : Colors.black87,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
              textAlign: TextAlign.center,
            ),
            if (_isPartialPaymentEnabled) ...[
              const SizedBox(height: 6),
              SizedBox(
                width: double.infinity,
                height: 32,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: TextField(
                    key: ValueKey('payment_$title'),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    textInputAction: TextInputAction.done,
                    onTapOutside: (_) => FocusScope.of(context).unfocus(),
                    onSubmitted: (_) => FocusScope.of(context).unfocus(),
                    controller: _paymentControllers[title] ?? TextEditingController(),
                    decoration: InputDecoration(
                      hintText: '0.00',
                      hintStyle: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[500],
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: TextStyle(fontSize: 12, fontFamily: 'Inter', letterSpacing: -0.2),
                    onChanged: (value) {
                      // Sadece sayısal karakterleri al (nokta ve rakamlar)
                      final numericValue = value.replaceAll(RegExp(r'[^0-9.]'), '');
                      
                      setModalState(() {
                        // Tutarı güncelle
                        _paymentAmounts[title] = double.tryParse(numericValue) ?? 0.0;
                        
                        // Controller'ı güncelle (eğer farklıysa)
                        final controller = _paymentControllers[title];
                        if (controller != null && controller.text != numericValue) {
                          final cursorPosition = controller.selection.baseOffset;
                          controller.value = TextEditingValue(
                            text: numericValue,
                            selection: TextSelection.collapsed(
                              offset: cursorPosition > numericValue.length 
                                  ? numericValue.length 
                                  : cursorPosition,
                            ),
                          );
                        }
                      });
                    },
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // Ödeme action butonları
  Widget _buildPaymentActionButtons(
      BuildContext dialogContext, StateSetter setModalState) {
    final totalPaid = _paymentAmounts.values
        .fold(0.0, (sum, amount) => sum + amount);
    final remaining = _totalAmount - totalPaid;
    final canComplete = _isPartialPaymentEnabled
        ? (totalPaid - _totalAmount).abs() < 0.01
        : totalPaid >= _totalAmount && totalPaid > 0;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          if (_isPartialPaymentEnabled) ...[
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  if (remaining > 0 && _selectedPaymentMethod.isNotEmpty) {
                    setModalState(() {
                      _paymentAmounts[_selectedPaymentMethod] = remaining;
                      // Controller'ı da güncelle
                      final controller = _paymentControllers[_selectedPaymentMethod];
                      if (controller != null) {
                        controller.text = remaining.toStringAsFixed(2);
                      }
                    });
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF2E7D32),
                  side: BorderSide(color: const Color(0xFF2E7D32)),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Kalan Tutarı Doldur',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: ElevatedButton(
              onPressed: canComplete
                  ? () async {
                      // Önce modal'ı kapat
                      Navigator.pop(dialogContext);
                      
                      // Kısa bir delay ekle (modal'ın tamamen kapanması için)
                      await Future.delayed(const Duration(milliseconds: 100));
                      
                      // API çağrısını yap
                      await _completeSale();
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: canComplete
                    ? const Color(0xFF2E7D32)
                    : Colors.grey[300],
                foregroundColor: canComplete
                    ? Colors.white
                    : Colors.grey[600],
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
                disabledBackgroundColor: Colors.grey[300],
                disabledForegroundColor: Colors.grey[600],
              ),
              child: Text(
                'Satışı Tamamla',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Satışı tamamla
  Future<void> _completeSale() async {
    if (!mounted) return;
    
    // Loading göster - context'i kaydet ve dialog'u aç
    BuildContext? loadingDialogContext;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        loadingDialogContext = dialogContext;
        return const Center(
          child: CircularProgressIndicator(),
        );
      },
    );

    try {
      // Sepet verilerini hazırla
      final cartItemList = _cartItems.entries
          .where((entry) => entry.value > 0)
          .map((entry) {
        try {
          final product = widget.products.firstWhere((p) => p.id == entry.key);
          final productPrice = (product.retailSellingPrice ?? 0).toDouble();
          final quantity = entry.value;
          final productDiscount = _productDiscounts[entry.key.toString()] ?? 0.0;
          final vatRate = product.retailTaxRate?.percentage ?? 0;
          final unitPrice = productPrice;
          final lineTotal = (productPrice * quantity) - productDiscount;
          
          return {
            'product_id': product.id,
            'product_variation_id': null,
            'variation_name': null,
            'quantity': quantity.toDouble(),
            'unit_price': unitPrice,
            'discount_per_unit': productDiscount / quantity,
            'discount_type': 'amount', // API "percentage" veya "amount" bekliyor
            'tax_rate': vatRate,
            'line_total': lineTotal,
          };
        } catch (e) {
          return null;
        }
      }).whereType<Map<String, dynamic>>().toList();

      // Ödeme detaylarını hazırla
      final paymentDetails = <Map<String, dynamic>>[];
      final now = DateTime.now().toIso8601String();
      
      for (final entry in _paymentAmounts.entries) {
        if (entry.value > 0) {
          String paymentMethodType;
          switch (entry.key) {
            case 'Nakit':
              paymentMethodType = 'cash';
              break;
            case 'Kredi Kartı':
              paymentMethodType = 'credit_card'; // API "credit_card" bekliyor
              break;
            case 'Havale/EFT':
              paymentMethodType = 'bank_transfer'; // API "bank_transfer" bekliyor
              break;
            case 'Veresiye':
              paymentMethodType = 'deferred';
              break;
            default:
              paymentMethodType = 'cash';
          }
          
          paymentDetails.add({
            'payment_method_type': paymentMethodType,
            'amount': entry.value,
            'transaction_date': now,
            'description': '${entry.key} ödeme',
          });
        }
      }

      // API request body
      final requestData = {
        'customer_id': _selectedCustomerId != null ? int.tryParse(_selectedCustomerId!) ?? 0 : 0,
        'sale_date': now,
        'currency': 'TRY',
        'discount_amount': _cartDiscount,
        'cart_discount_type': 'amount', // API "percentage" veya "amount" bekliyor
        'notes': null,
        'status': 'completed',
        'eod_cash_box_id': _selectedCashBoxId ?? 0,
        'items': cartItemList,
        'payment_details': paymentDetails,
      };

      print('🛒 [CartPage] Satış API çağrısı yapılıyor...');
      print('📦 Request Data: $requestData');

      // API çağrısı
      final response = await _repository.createRetailSale(requestData);

      // Loading'i kapat - dialog context'ini kullan
      if (mounted && loadingDialogContext != null && Navigator.canPop(loadingDialogContext!)) {
        Navigator.pop(loadingDialogContext!);
      }

      if (response != null && response.success == true) {
        // Başarılı - Güzel bir başarı dialog'u göster
        if (mounted) {
          // Sepeti temizle
          setState(() {
            _cartItems.clear();
            _productDiscounts.clear();
            _cartDiscount = 0.0;
            _paymentAmounts = {
              'Nakit': 0.0,
              'Kredi Kartı': 0.0,
              'Havale/EFT': 0.0,
              'Veresiye': 0.0,
            };
            _selectedPaymentMethod = '';
          });

          // Başarı dialog'u göster
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (successContext) => Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Başarı ikonu
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 50,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Başlık
                    const Text(
                      'Satış Tamamlandı!',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Mesaj
                    Text(
                      response.message ?? 'Satış başarıyla tamamlandı.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Tamam butonu
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(successContext);
                          // Geri dön (sepet sayfasından çık)
                          if (mounted && Navigator.canPop(context)) {
                            Navigator.pop(context, _cartItems);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2E7D32),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Tamam',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
      } else {
        // Hata - Güzel bir hata dialog'u göster
        if (mounted) {
          String errorMessage = response?.message ?? 'Satış tamamlanırken bir hata oluştu';
          String errorDetails = '';
          
          // Validation hatalarını ekle
          if (response?.data != null && response!.data is Map) {
            final errors = response.data['errors'];
            if (errors != null && errors is Map) {
              final errorList = <String>[];
              errors.forEach((key, value) {
                if (value is List) {
                  errorList.addAll(value.map((e) => e.toString()));
                } else {
                  errorList.add(value.toString());
                }
              });
              if (errorList.isNotEmpty) {
                errorDetails = errorList.join('\n');
              }
            }
          }
          
          // Hata dialog'u göster
          showDialog(
            context: context,
            barrierDismissible: true,
            builder: (errorContext) => Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Hata ikonu
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.error_outline,
                        color: Colors.red,
                        size: 50,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Başlık
                    const Text(
                      'Satış Tamamlanamadı',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Mesaj
                    Text(
                      errorMessage,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                      ),
                    ),
                    if (errorDetails.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          errorDetails,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.red,
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                    // Tamam butonu
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(errorContext);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Tamam',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
      }
    } catch (e) {
      // Loading'i kapat - dialog context'ini kullan
      if (mounted && loadingDialogContext != null && Navigator.canPop(loadingDialogContext!)) {
        Navigator.pop(loadingDialogContext!);
      }

      // Hata dialog'u göster
      if (mounted) {
        showDialog(
          context: context,
          barrierDismissible: true,
          builder: (errorContext) => Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Hata ikonu
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 50,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Başlık
                  const Text(
                    'Bir Hata Oluştu',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Mesaj
                  Text(
                    'Satış tamamlanırken bir hata oluştu:\n${e.toString()}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Tamam butonu
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(errorContext);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Tamam',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }
      
      print('❌ [CartPage] Satış tamamlama hatası: $e');
    }
  }

  @override
  void dispose() {
    // Payment controller'ları temizle
    for (final controller in _paymentControllers.values) {
      controller.dispose();
    }
    _paymentControllers.clear();
    super.dispose();
  }

}

