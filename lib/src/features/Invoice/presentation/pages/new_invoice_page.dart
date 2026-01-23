import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import '../../../FastSale/presentation/widgets/customer_selection_sheet.dart';
import '../widgets/product_selection_sheet.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../data/repositories/invoice_repository.dart';
import '../../../../widgets/app_dialog.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../FastSale/data/repositories/fast_sale_repository.dart';
import '../../../../constant/custom_toast_notification.dart';
import 'package:toastification/toastification.dart';

class NewInvoicePage extends StatefulWidget {
  const NewInvoicePage({super.key});

  @override
  State<NewInvoicePage> createState() => _NewInvoicePageState();
}

class _NewInvoicePageState extends State<NewInvoicePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final InvoiceRepository _repository = InvoiceRepository();
  final FastSaleRepository _fastSaleRepository = FastSaleRepository();
  bool _isSaving = false;

  // Müşteri/Tedarikçi
  String? _selectedCustomerName;
  String? _selectedCustomerId;
  Map<String, dynamic>? _selectedCustomerDetail;

  // MOCK DATA - Fatura Bilgileri
  String _invoiceType = 'Satış Faturası';
  String _currency = '₺ Türk Lirası';

  // MOCK DATA - Ürün satırları
  final List<InvoiceItem> _invoiceItems = [
    InvoiceItem(
      productName: null,
      quantity: 1,
      unit: 'Adet',
      unitPrice: 0.0,
      vatRate: 20,
    ),
  ];

  final List<String> _invoiceTypes = ['Satış Faturası', 'Alış Faturası'];
  final List<String> _currencies = ['₺ Türk Lirası', 'USD', 'EUR'];
  final List<String> _units = ['Adet', 'Kg', 'Litre', 'M²', 'M³'];
  final List<int> _vatRates = [0, 1, 10, 20];

  // Fatura Detayları - Cihazın o anlık tarih ve saatiyle başlatılacak
  late String _invoiceDate;
  late String _invoiceTime;
  late String _dueDate;
  String _orderNumber = '';
  String _orderDate = '';
  final List<String> _waybillReferences = [];
  String? _description;
  String? _balanceInfo;

  // Miktar input controller'ları - her satır için ayrı controller
  final Map<int, TextEditingController> _quantityControllers = {};
  final Map<int, TextEditingController> _unitPriceControllers = {};
  // Focus node'lar - unfocus olduğunda kontrol için
  final Map<int, FocusNode> _quantityFocusNodes = {};
  final Map<int, FocusNode> _unitPriceFocusNodes = {};
  // Default değerler - unfocus olduğunda geri dönmek için
  final Map<int, int> _defaultQuantities = {};
  final Map<int, double> _defaultUnitPrices = {};
  // Miktar validasyon hataları
  final Map<int, String?> _quantityErrors = {};
  // Birim fiyat validasyon hataları
  final Map<int, String?> _unitPriceErrors = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    
    // Cihazın o anlık tarih ve saatini al
    final now = DateTime.now();
    _invoiceDate = '${now.day} ${_getMonthName(now.month)} ${now.year}';
    _invoiceTime = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    _dueDate = '${now.day} ${_getMonthName(now.month)} ${now.year}';
    
    // İlk satır için controller ve focus node oluştur - default değerlerle başlat
    _setupRowControllers(0);
  }
  
  void _setupRowControllers(int index) {
    // Controller'ları oluştur
    if (!_quantityControllers.containsKey(index)) {
      _quantityControllers[index] = TextEditingController(text: _invoiceItems[index].quantity.toString());
    }
    if (!_unitPriceControllers.containsKey(index)) {
      _unitPriceControllers[index] = TextEditingController(text: _invoiceItems[index].unitPrice.toStringAsFixed(0));
    }
    
    // Default değerleri kaydet
    _defaultQuantities[index] = _invoiceItems[index].quantity;
    _defaultUnitPrices[index] = _invoiceItems[index].unitPrice;
    
    // Focus node'ları oluştur ve listener ekle (sadece bir kez)
    if (!_quantityFocusNodes.containsKey(index)) {
      _quantityFocusNodes[index] = FocusNode();
      _quantityFocusNodes[index]!.addListener(() {
        print('🔍 [MİKTAR FOCUS DEĞİŞİMİ] Satır: $index, HasFocus: ${_quantityFocusNodes[index]!.hasFocus}');
        if (!_quantityFocusNodes[index]!.hasFocus) {
          final controller = _quantityControllers[index];
          if (controller != null) {
            final currentText = controller.text.trim();
            print('   📝 Controller text: "$currentText" (isEmpty: ${currentText.isEmpty})');
            if (currentText.isEmpty) {
              final defaultQuantity = _defaultQuantities[index] ?? 1;
              print('🔄 [MİKTAR UNFOCUS] Satır: $index -> Boş bırakıldı, default değere dönülüyor: $defaultQuantity');
              controller.text = defaultQuantity.toString();
              if (mounted) {
                setState(() {
                  _invoiceItems[index].quantity = defaultQuantity;
                  _quantityErrors[index] = null;
                });
                print('   ✅ Miktar default değere döndürüldü: $defaultQuantity (Controller: ${controller.text})');
              }
            } else {
              print('🔄 [MİKTAR UNFOCUS] Satır: $index -> Değer korunuyor: $currentText');
            }
          } else {
            print('   ⚠️ Controller bulunamadı!');
          }
        }
      });
      print('   📌 Miktar FocusNode listener eklendi: Satır $index');
    }
    
    if (!_unitPriceFocusNodes.containsKey(index)) {
      _unitPriceFocusNodes[index] = FocusNode();
      _unitPriceFocusNodes[index]!.addListener(() {
        print('🔍 [BİRİM FİYAT FOCUS DEĞİŞİMİ] Satır: $index, HasFocus: ${_unitPriceFocusNodes[index]!.hasFocus}');
        if (!_unitPriceFocusNodes[index]!.hasFocus) {
          final controller = _unitPriceControllers[index];
          if (controller != null) {
            final currentText = controller.text.trim();
            print('   📝 Controller text: "$currentText" (isEmpty: ${currentText.isEmpty})');
            if (currentText.isEmpty) {
              final defaultUnitPrice = _defaultUnitPrices[index] ?? 0.0;
              print('🔄 [BİRİM FİYAT UNFOCUS] Satır: $index -> Boş bırakıldı, default değere dönülüyor: $defaultUnitPrice');
              controller.text = defaultUnitPrice.toStringAsFixed(0);
              if (mounted) {
                setState(() {
                  _invoiceItems[index].unitPrice = defaultUnitPrice;
                  _unitPriceErrors[index] = null;
                });
                print('   ✅ Birim fiyat default değere döndürüldü: $defaultUnitPrice (Controller: ${controller.text})');
              }
            } else {
              print('🔄 [BİRİM FİYAT UNFOCUS] Satır: $index -> Değer korunuyor: $currentText');
            }
          } else {
            print('   ⚠️ Controller bulunamadı!');
          }
        }
      });
      print('   📌 Birim Fiyat FocusNode listener eklendi: Satır $index');
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    // Tüm controller'ları temizle
    for (var controller in _quantityControllers.values) {
      controller.dispose();
    }
    for (var controller in _unitPriceControllers.values) {
      controller.dispose();
    }
    // Tüm focus node'ları temizle
    for (var focusNode in _quantityFocusNodes.values) {
      focusNode.dispose();
    }
    for (var focusNode in _unitPriceFocusNodes.values) {
      focusNode.dispose();
    }
    _quantityControllers.clear();
    _unitPriceControllers.clear();
    _quantityFocusNodes.clear();
    _unitPriceFocusNodes.clear();
    _defaultQuantities.clear();
    _defaultUnitPrices.clear();
    super.dispose();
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
          onCustomerSelected: (customer) async {
            if (customer != null) {
              setState(() {
                _selectedCustomerName = customer.name;
                _selectedCustomerId = customer.id;
                _selectedCustomerDetail = null;
              });

              try {
                final customerId = int.tryParse(customer.id);
                if (customerId != null) {
                  final detailResult = await _fastSaleRepository.getCustomerDetail(customerId);
                  if (detailResult?.success == true && detailResult?.data != null) {
                    setState(() {
                      _selectedCustomerDetail = detailResult!.data as Map<String, dynamic>;
                    });
                  }
                }
              } catch (e) {
                if (mounted) {
                  print('⚠️ Müşteri detayları yüklenemedi: $e');
                }
              }
            }
          },
        ),
      ),
    );
  }

  void _showProductSelection(int index) {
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
        child: ProductSelectionSheet(
          onProductSelected: (product) {
            if (product != null) {
              print('🛒 [ÜRÜN SEÇİLDİ] Satır: $index');
              print('   Ürün ID: ${product.id}');
              print('   Ürün Adı: ${product.name}');
              print('   Birim Fiyat: ${product.retailSellingPrice}');
              print('   KDV Oranı: ${product.retailTaxRate?.percentage}');
              print('   Birim: ${product.unitCode?.label}');
              
              setState(() {
                final item = _invoiceItems[index];
                // Ürün bilgilerini doldur
                item.productName = product.name;
                item.productId = product.id;
                
                // Fiyat bilgisi varsa birim fiyatı ayarla
                double defaultUnitPrice = 0.0;
                if (product.retailSellingPrice != null) {
                  defaultUnitPrice = product.retailSellingPrice!.toDouble();
                  item.unitPrice = defaultUnitPrice;
                }
                
                // KDV oranı varsa ayarla
                if (product.retailTaxRate?.percentage != null) {
                  item.vatRate = product.retailTaxRate!.percentage!;
                }
                
                // Birim kodu varsa ayarla
                if (product.unitCode?.label != null) {
                  final unitLabel = product.unitCode!.label!;
                  // Birim listesinde varsa seç, yoksa default olarak bırak
                  if (_units.contains(unitLabel)) {
                    item.unit = unitLabel;
                  }
                }
                
                // Default değerleri güncelle
                _defaultQuantities[index] = item.quantity;
                _defaultUnitPrices[index] = defaultUnitPrice;
                
                // Controller'ları ürünün default değerleriyle güncelle
                // Eğer kullanıcı daha önce değer girmişse, o değer korunur
                // Sadece controller boşsa veya default değerle aynıysa güncelle
                final oldQuantityText = _quantityControllers[index]?.text;
                final oldUnitPriceText = _unitPriceControllers[index]?.text;
                
                if (!_quantityControllers.containsKey(index)) {
                  _quantityControllers[index] = TextEditingController(text: item.quantity.toString());
                  print('   ✅ Miktar Controller oluşturuldu: ${item.quantity}');
                } else if (_quantityControllers[index]!.text.isEmpty || 
                           _quantityControllers[index]!.text == '1') {
                  // Controller varsa ama boşsa veya default değerse, güncelle
                  _quantityControllers[index]!.text = item.quantity.toString();
                  print('   ✅ Miktar Controller güncellendi: $oldQuantityText -> ${item.quantity}');
                } else {
                  print('   ⚠️ Miktar Controller korundu (kullanıcı değiştirmiş): ${_quantityControllers[index]!.text}');
                }
                
                if (!_unitPriceControllers.containsKey(index)) {
                  _unitPriceControllers[index] = TextEditingController(text: defaultUnitPrice.toStringAsFixed(0));
                  print('   ✅ Birim Fiyat Controller oluşturuldu: ${defaultUnitPrice.toStringAsFixed(0)}');
                } else if (_unitPriceControllers[index]!.text.isEmpty || 
                           _unitPriceControllers[index]!.text == '0') {
                  // Controller varsa ama boşsa veya default değerse, güncelle
                  _unitPriceControllers[index]!.text = defaultUnitPrice.toStringAsFixed(0);
                  print('   ✅ Birim Fiyat Controller güncellendi: $oldUnitPriceText -> ${defaultUnitPrice.toStringAsFixed(0)}');
                } else {
                  print('   ⚠️ Birim Fiyat Controller korundu (kullanıcı değiştirmiş): ${_unitPriceControllers[index]!.text}');
                }
                
                print('   📊 Kaydedilen Değerler:');
                print('      - Miktar: ${item.quantity}');
                print('      - Birim Fiyat: ${item.unitPrice}');
                print('      - KDV: ${item.vatRate}%');
                print('      - Birim: ${item.unit}');
                print('      - Default Miktar: ${_defaultQuantities[index]}');
                print('      - Default Birim Fiyat: ${_defaultUnitPrices[index]}');
                print('   ✅ Ürün seçimi tamamlandı!\n');
              });
            }
          },
        ),
      ),
    );
  }

  void _addNewRow() {
    setState(() {
      final newIndex = _invoiceItems.length;
      final newItem = InvoiceItem(
        productName: null,
        quantity: 1,
        unit: 'Adet',
        unitPrice: 0.0,
        vatRate: 20,
      );
      _invoiceItems.add(newItem);
      
      // Yeni satır için controller ve focus node oluştur
      _setupRowControllers(newIndex);
      
      print('➕ [YENİ SATIR EKLENDİ] Satır: $newIndex');
      print('   Miktar: ${newItem.quantity}');
      print('   Birim Fiyat: ${newItem.unitPrice}');
      print('   Birim: ${newItem.unit}');
      print('   KDV: ${newItem.vatRate}%');
      print('   Default Miktar: ${_defaultQuantities[newIndex]}');
      print('   Default Birim Fiyat: ${_defaultUnitPrices[newIndex]}\n');
    });
  }

  void _removeRow(int index) {
    if (_invoiceItems.length > 1) {
      setState(() {
        // Controller ve focus node'ları temizle
        _quantityControllers[index]?.dispose();
        _unitPriceControllers[index]?.dispose();
        _quantityFocusNodes[index]?.dispose();
        _unitPriceFocusNodes[index]?.dispose();
        _quantityControllers.remove(index);
        _unitPriceControllers.remove(index);
        _quantityFocusNodes.remove(index);
        _unitPriceFocusNodes.remove(index);
        _defaultQuantities.remove(index);
        _defaultUnitPrices.remove(index);
        
        _invoiceItems.removeAt(index);
        
        // Controller indexlerini yeniden düzenle (silinen satırdan sonraki tüm indexler 1 azalıyor)
        final keysToUpdate = _quantityControllers.keys.where((key) => key > index).toList()..sort();
        for (var oldKey in keysToUpdate) {
          final newKey = oldKey - 1;
          _quantityControllers[newKey] = _quantityControllers.remove(oldKey)!;
          _unitPriceControllers[newKey] = _unitPriceControllers.remove(oldKey)!;
        }
      });
    }
  }

  double _calculateItemTotal(InvoiceItem item) {
    final subtotal = item.quantity * item.unitPrice;
    final vatAmount = subtotal * (item.vatRate / 100);
    return subtotal + vatAmount;
  }

  double _calculateSubtotal() {
    return _invoiceItems.fold(0.0, (sum, item) {
      return sum + (item.quantity * item.unitPrice);
    });
  }

  double _calculateVatTotal() {
    return _invoiceItems.fold(0.0, (sum, item) {
      final subtotal = item.quantity * item.unitPrice;
      return sum + (subtotal * (item.vatRate / 100));
    });
  }

  double _calculateTotal() {
    return _calculateSubtotal() + _calculateVatTotal();
  }

  void _showComingSoonSnackBar(String feature) {
    customToastNotification(
      context,
      '$feature özelliği yakında eklenecek!',
      ToastificationType.info,
    );
  }

  // Selection Box Widget
  Widget _buildSelectionBox({
    required IconData icon,
    required String placeholder,
    required String? value,
    required VoidCallback onTap,
  }) {
    final bool hasValue = value != null && value.isNotEmpty;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: hasValue ? const Color(0xFF2E7D32) : Colors.white,
          borderRadius: BorderRadius.circular(16),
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
            Icon(
              icon,
              size: 20,
              color: hasValue ? Colors.white : Colors.grey[600],
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                hasValue ? value : placeholder,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 13,
                  fontWeight: hasValue ? FontWeight.w600 : FontWeight.w400,
                  color: hasValue ? Colors.white : Colors.grey[600],
                  letterSpacing: -0.2,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down,
              size: 20,
              color: hasValue ? Colors.white70 : Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }

  // Fatura Türü Selection Sheet
  void _showInvoiceTypeSelectionSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Fatura Türü',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 16),
            ...List.generate(_invoiceTypes.length, (index) {
              final isSelected = _invoiceType == _invoiceTypes[index];
              return ListTile(
                leading: Icon(
                  isSelected ? Icons.check_circle : Icons.circle_outlined,
                  color: isSelected ? const Color(0xFF2E7D32) : Colors.grey,
                ),
                title: Text(
                  _invoiceTypes[index],
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? const Color(0xFF2E7D32) : Colors.black87,
                  ),
                ),
                onTap: () {
                  setState(() {
                    _invoiceType = _invoiceTypes[index];
                  });
                  Navigator.pop(context);
                },
              );
            }),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  // Para Birimi Selection Sheet
  void _showCurrencySelectionSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Para Birimi',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 16),
            ...List.generate(_currencies.length, (index) {
              final isSelected = _currency == _currencies[index];
              return ListTile(
                leading: Icon(
                  isSelected ? Icons.check_circle : Icons.circle_outlined,
                  color: isSelected ? const Color(0xFF2E7D32) : Colors.grey,
                ),
                title: Text(
                  _currencies[index],
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? const Color(0xFF2E7D32) : Colors.black87,
                  ),
                ),
                onTap: () {
                  setState(() {
                    _currency = _currencies[index];
                  });
                  Navigator.pop(context);
                },
              );
            }),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Tab Navigation - Sabit üstte
            Padding(
              padding: const EdgeInsets.all(16),
              child: _buildSegmentedControl(),
            ),
            
            // Content
            Expanded(
              child: IndexedStack(
                index: _tabController.index,
                children: [
                  _buildMainInfoTab(),
                  _buildInvoiceDetailsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSegmentedControl() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                _tabController.animateTo(0);
                setState(() {});
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _tabController.index == 0 ? const Color(0xFF2E7D32) : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    'Ana Bilgiler',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: _tabController.index == 0 ? Colors.white : Colors.grey[700],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                _tabController.animateTo(1);
                setState(() {});
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _tabController.index == 1 ? const Color(0xFF2E7D32) : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    'Fatura Detayları',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: _tabController.index == 1 ? Colors.white : Colors.grey[700],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainInfoTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: _showCustomerSelection,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/icons/customer.svg',
                    width: 20,
                    height: 20,
                    colorFilter: const ColorFilter.mode(
                      Colors.black87,
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    _selectedCustomerName ?? 'Müşteri Veya Tedarikçi Ekle',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                      color: _selectedCustomerName != null ? Colors.black87 : Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Fatura Bilgileri',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildSelectionBox(
                        icon: Icons.receipt_long_outlined,
                        placeholder: 'Fatura Türü Seçin',
                        value: _invoiceType,
                        onTap: () => _showInvoiceTypeSelectionSheet(),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildSelectionBox(
                        icon: Icons.currency_exchange_outlined,
                        placeholder: 'Para Birimi Seçin',
                        value: _currency,
                        onTap: () => _showCurrencySelectionSheet(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ürün ve Hizmetler',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                ..._invoiceItems.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;
                  return Padding(
                    padding: EdgeInsets.only(bottom: index < _invoiceItems.length - 1 ? 16 : 16),
                    child: _buildProductCard(index, item),
                  );
                }),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: _addNewRow,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add, color: Colors.grey[600], size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'Yeni Satır Ekle',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Fatura Toplamları',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.add, size: 18, color: const Color(0xFF2E7D32)),
                            const SizedBox(width: 6),
                            Text(
                              'İndirim Vergi',
                              style: TextStyle(
                                fontSize: 13,
                                fontFamily: 'Inter',
                                letterSpacing: -0.2,
                                color: const Color(0xFF2E7D32),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildTotalRow('Ara Toplam', _calculateSubtotal()),
                const SizedBox(height: 8),
                _buildTotalRow('Net Toplam', _calculateSubtotal()),
                const SizedBox(height: 8),
                _buildTotalRow('%20 KDV', _calculateVatTotal()),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Toplam',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        '${_calculateTotal().toStringAsFixed(2)} ₺',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF2E7D32),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Kalem Sayısı',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        '${_invoiceItems.length}',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[700],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.yellow[50],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Özet: ${_invoiceItems.length} farklı KDV oranı, indirimsiz fatura',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                            fontSize: 12,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: _isSaving ? null : _saveInvoice,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2E7D32),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (_isSaving)
                                const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              else
                                const Icon(
                                  Icons.receipt,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              const SizedBox(width: 8),
                              Text(
                                _isSaving ? 'Kaydediliyor...' : 'Faturayı Kaydet',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  letterSpacing: -0.2,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // NavBar için alt boşluk
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildInvoiceDetailsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Fatura Tarihleri',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: _buildDateInputField(
                        label: 'Fatura Tarihi',
                        value: _invoiceDate,
                        icon: Icons.calendar_today,
                        onTap: () async {
                          final DateTime? picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2030),
                          );
                          if (picked != null) {
                            setState(() {
                              _invoiceDate = '${picked.day} ${_getMonthName(picked.month)} ${picked.year}';
                            });
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: _buildDateInputField(
                        label: 'Fatura Saati',
                        value: _invoiceTime,
                        icon: Icons.access_time,
                        onTap: () async {
                          final TimeOfDay? picked = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay.now(),
                          );
                          if (picked != null) {
                            setState(() {
                              _invoiceTime = '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
                            });
                          }
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                
                // Vade Tarihi
                _buildDateInputField(
                  label: 'Vade Tarihi',
                  value: _dueDate,
                  icon: Icons.calendar_today,
                  onTap: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null) {
                      setState(() {
                        _dueDate = '${picked.day} ${_getMonthName(picked.month)} ${picked.year}';
                      });
                    }
                  },
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Sipariş Bilgileri
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sipariş Bilgileri',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                
                // Sipariş Numarası
                _buildInputField(
                  label: 'Sipariş Numarası',
                  value: _orderNumber,
                  onChanged: (value) {
                    setState(() {
                      _orderNumber = value;
                    });
                  },
                ),
                
                const SizedBox(height: 16),
                
                // Sipariş Tarihi
                _buildDateInputField(
                  label: 'Sipariş Tarihi',
                  value: _orderDate.isEmpty ? 'Tarih Seçin' : _orderDate,
                  icon: Icons.calendar_today,
                  onTap: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null) {
                      setState(() {
                        _orderDate = '${picked.day} ${_getMonthName(picked.month)} ${picked.year}';
                      });
                    }
                  },
                ),
                
                const SizedBox(height: 16),
                
                // Divider
                Divider(
                  color: Colors.grey[300],
                  thickness: 1,
                ),
                
                const SizedBox(height: 16),
                
                // İrsaliye Referansları
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'İrsaliye Referansları',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        _showComingSoonSnackBar('İrsaliye Referansları');
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.grey[300]!),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 4,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.add, size: 16, color: const Color(0xFF2E7D32)),
                            const SizedBox(width: 4),
                            Text(
                              'Ekle',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                letterSpacing: -0.2,
                                fontSize: 12,
                                color: const Color(0xFF2E7D32),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                
                if (_waybillReferences.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  ..._waybillReferences.map((ref) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            ref,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              letterSpacing: -0.2,
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _waybillReferences.remove(ref);
                              });
                            },
                            child: Icon(Icons.close, size: 18, color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    ),
                  )),
                ],
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Belge Açıklama
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Belge Açıklama',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                
                // İki buton yan yana
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          _showComingSoonSnackBar('Cari Bakiye Bilgisi');
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.grey[300]!),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 4,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.add, size: 16, color: const Color(0xFF2E7D32)),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  'Cari Bakiye Bilgisi Ekle',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    letterSpacing: -0.2,
                                    fontSize: 12,
                                    color: const Color(0xFF2E7D32),
                                    fontWeight: FontWeight.w600,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          _showComingSoonSnackBar('Açıklama');
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.grey[300]!),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 4,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.add, size: 16, color: const Color(0xFF2E7D32)),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  'Açıklama Ekle',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    letterSpacing: -0.2,
                                    fontSize: 12,
                                    color: const Color(0xFF2E7D32),
                                    fontWeight: FontWeight.w600,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Açıklama durumu
                if (_description == null && _balanceInfo == null)
                  Text(
                    'Henüz açıklama eklenmedi. Faturanıza özel notlar eklemek için "Açıklama Ekle" butonunu kullanın.',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                
                if (_description != null || _balanceInfo != null) ...[
                  if (_description != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                _description!,
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  letterSpacing: -0.2,
                                  fontSize: 14,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _description = null;
                                });
                              },
                              child: Icon(Icons.close, size: 18, color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (_balanceInfo != null)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              _balanceInfo!,
                              style: TextStyle(
                                fontFamily: 'Inter',
                                letterSpacing: -0.2,
                                fontSize: 14,
                                color: Colors.grey[700],
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _balanceInfo = null;
                              });
                            },
                            child: Icon(Icons.close, size: 18, color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    ),
                ],
                
                const SizedBox(height: 16),
                
                // Bilgi kutusu
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.yellow[50],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    'Bilgi: Buraya eklediğiniz açıklamalar fatura üzerinde görüntülenecek ve e-Fatura/e-Arşiv sistemine gönderilecektir. Her açıklama en fazla 255 karakter olabilir.',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                      fontSize: 12,
                      color: Colors.grey[700],
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Fatura Toplamları (Ana bilgiler ile aynı)
          _buildInvoiceTotalsCard(),
        ],
      ),
    );
  }

  String _getMonthName(int month) {
    const months = [
      'Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran',
      'Temmuz', 'Ağustos', 'Eylül', 'Ekim', 'Kasım', 'Aralık'
    ];
    return months[month - 1];
  }

  Widget _buildDateInputField({
    required String label,
    required String value,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Inter',
            letterSpacing: -0.2,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(icon, size: 18, color: Colors.grey[600]),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    value,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                      fontSize: 14,
                      color: value.contains('Seçin') ? Colors.grey[600] : Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInvoiceTotalsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Fatura Toplamları',
                style: TextStyle(
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              GestureDetector(
                onTap: () {
                  // TODO: İndirim Vergi modalı
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.add, size: 18, color: const Color(0xFF2E7D32)),
                      const SizedBox(width: 6),
                      Text(
                        'İndirim Vergi',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                          fontSize: 13,
                          color: const Color(0xFF2E7D32),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          _buildTotalRow('Ara Toplam', _calculateSubtotal()),
          const SizedBox(height: 8),
          _buildTotalRow('Net Toplam', _calculateSubtotal()),
          const SizedBox(height: 8),
          _buildTotalRow('%20 KDV', _calculateVatTotal()),
          const SizedBox(height: 12),
          
          // Toplam (yeşil kutu)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Toplam',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  '${_calculateTotal().toStringAsFixed(2)} ₺',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF2E7D32),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 12),
          
          // Kalem Sayısı
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Kalem Sayısı',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  '${_invoiceItems.length}',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[700],
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Özet ve Faturayı Kaydet - Yan yana
          Row(
            children: [
              // Özet
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.yellow[50],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Özet: ${_invoiceItems.length} farklı KDV oranı, indirimsiz fatura',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                      fontSize: 12,
                      color: Colors.grey[700],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Faturayı Kaydet butonu
              Expanded(
                child: GestureDetector(
                  onTap: _isSaving ? null : () {
                    _saveInvoice();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E7D32),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (_isSaving)
                          const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        else
                          const Icon(
                            Icons.receipt,
                            color: Colors.white,
                            size: 20,
                          ),
                        const SizedBox(width: 8),
                        Text(
                          _isSaving ? 'Kaydediliyor...' : 'Faturayı Kaydet',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          
          // NavBar için alt boşluk
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Inter',
            letterSpacing: -0.2,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            underline: const SizedBox(),
            icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey[600]),
            items: items.map((item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                    fontSize: 14,
                  ),
                ),
              );
            }).toList(),
            onChanged: onChanged,
            isDense: true,
          ),
        ),
      ],
    );
  }

  Widget _buildProductCard(int index, InvoiceItem item) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ürün seçim alanı ve ikonlar
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    _showProductSelection(index);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.productName ?? 'Ürün Seç',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              letterSpacing: -0.2,
                              fontSize: 14,
                              color: item.productName != null ? Colors.black87 : Colors.grey[600],
                            ),
                          ),
                        ),
                        Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey[400]),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Çöp ikonu
              GestureDetector(
                onTap: () => _removeRow(index),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  child: Icon(
                    Icons.delete_outline,
                    color: Colors.red[400],
                    size: 20,
                  ),
                ),
              ),
              //TODO: Artı ikonu (indirim, tevkifat ötv vs ekleyeceğiz)
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Input alanları
          Row(
            children: [
              // Miktar
              Expanded(
                child: _buildQuantityInputField(
                  index: index,
                  label: 'Miktar',
                  value: item.quantity,
                ),
              ),
              const SizedBox(width: 12),
              // Birim
              Expanded(
                child: _buildDropdownField(
                  label: 'Birim',
                  value: item.unit,
                  items: _units,
                  onChanged: (value) {
                    setState(() {
                      _invoiceItems[index].unit = value!;
                    });
                  },
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          Row(
            children: [
              // Birim Fiyat
              Expanded(
                child: _buildUnitPriceInputField(
                  index: index,
                  label: 'Birim Fiyat',
                  value: item.unitPrice,
                ),
              ),
              const SizedBox(width: 12),
              // KDV
              Expanded(
                child: _buildDropdownField(
                  label: 'KDV (%)',
                  value: '%${item.vatRate}',
                  items: _vatRates.map((rate) => '%$rate').toList(),
                  onChanged: (value) {
                    setState(() {
                      _invoiceItems[index].vatRate = int.tryParse(value!.replaceAll('%', '')) ?? 20;
                    });
                  },
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          // Toplam
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'Toplam: ',
                style: TextStyle(
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              Text(
                '${_calculateItemTotal(item).toStringAsFixed(2)} ₺',
                style: TextStyle(
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF2E7D32),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityInputField({
    required int index,
    required String label,
    required int value,
  }) {
    // Controller ve focus node'ları _setupRowControllers'da oluşturuluyor
    // Burada sadece var olduklarından emin ol
    if (!_quantityControllers.containsKey(index)) {
      _setupRowControllers(index);
    }
    
    final controller = _quantityControllers[index]!;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Inter',
            letterSpacing: -0.2,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: TextField(
                controller: controller,
                focusNode: _quantityFocusNodes[index],
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                onChanged: (text) {
                  // Controller'ı hiç güncelleme - kullanıcı ne yazarsa yazsın, o kalır
                  // Sadece state'i güncelle
                  if (text.isEmpty) {
                    // Boş bırakıldığında state'te 1 yap (hesaplamalar için)
                    // Ama controller'da boş kalır, kullanıcı yazmaya devam edebilir
                    setState(() {
                      _invoiceItems[index].quantity = 1;
                      _quantityErrors[index] = 'Miktar giriniz';
                    });
                    print('✏️ [MİKTAR DEĞİŞTİRİLDİ] Satır: $index -> Boş (default: 1)');
                  } else {
                    final parsedValue = int.tryParse(text);
                    if (parsedValue != null) {
                      final oldValue = _invoiceItems[index].quantity;
                      setState(() {
                        _invoiceItems[index].quantity = parsedValue > 0 ? parsedValue : 1;
                        _quantityErrors[index] = null;
                      });
                      print('✏️ [MİKTAR DEĞİŞTİRİLDİ] Satır: $index -> $oldValue -> ${_invoiceItems[index].quantity} (Controller: $text)');
                    }
                  }
                },
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
                style: const TextStyle(
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                  fontSize: 14,
                ),
              ),
            ),
            if (_quantityErrors[index] != null)
              Padding(
                padding: const EdgeInsets.only(top: 4, left: 4),
                child: Text(
                  _quantityErrors[index]!,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                    color: Colors.red,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildUnitPriceInputField({
    required int index,
    required String label,
    required double value,
  }) {
    // Controller ve focus node'ları _setupRowControllers'da oluşturuluyor
    // Burada sadece var olduklarından emin ol
    if (!_unitPriceControllers.containsKey(index)) {
      _setupRowControllers(index);
    }
    
    final controller = _unitPriceControllers[index]!;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Inter',
            letterSpacing: -0.2,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: TextField(
                controller: controller,
                focusNode: _unitPriceFocusNodes[index],
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                ],
                onChanged: (text) {
                  // Controller'ı hiç güncelleme - kullanıcı ne yazarsa yazsın, o kalır
                  // Sadece state'i güncelle
                  if (text.isEmpty) {
                    // Boş bırakıldığında state'te 0 yap (hesaplamalar için)
                    // Ama controller'da boş kalır, kullanıcı yazmaya devam edebilir
                    setState(() {
                      _invoiceItems[index].unitPrice = 0.0;
                      _unitPriceErrors[index] = 'Birim fiyat giriniz';
                    });
                    print('✏️ [BİRİM FİYAT DEĞİŞTİRİLDİ] Satır: $index -> Boş (default: 0.0)');
                  } else {
                    final parsedValue = double.tryParse(text);
                    if (parsedValue != null) {
                      final oldValue = _invoiceItems[index].unitPrice;
                      setState(() {
                        _invoiceItems[index].unitPrice = parsedValue >= 0 ? parsedValue : 0.0;
                        _unitPriceErrors[index] = null;
                      });
                      print('✏️ [BİRİM FİYAT DEĞİŞTİRİLDİ] Satır: $index -> $oldValue -> ${_invoiceItems[index].unitPrice} (Controller: $text)');
                    }
                  }
                },
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
                style: const TextStyle(
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                  fontSize: 14,
                ),
              ),
            ),
            if (_unitPriceErrors[index] != null)
              Padding(
                padding: const EdgeInsets.only(top: 4, left: 4),
                child: Text(
                  _unitPriceErrors[index]!,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                    color: Colors.red,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildInputField({
    required String label,
    required String value,
    required ValueChanged<String> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Inter',
            letterSpacing: -0.2,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: TextField(
            controller: TextEditingController(text: value)
              ..selection = TextSelection.collapsed(offset: value.length),
            keyboardType: TextInputType.number,
            onChanged: onChanged,
            decoration: const InputDecoration(
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
            style: const TextStyle(
              fontFamily: 'Inter',
              letterSpacing: -0.2,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTotalRow(String label, double amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Inter',
            letterSpacing: -0.2,
            fontSize: 14,
            color: Colors.grey[700],
          ),
        ),
        Text(
          '${amount.toStringAsFixed(2)} ₺',
          style: TextStyle(
            fontFamily: 'Inter',
            letterSpacing: -0.2,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Future<void> _saveInvoice() async {
    // Validasyon
    if (_selectedCustomerId == null) {
      await AppDialog.showError(
        context: context,
        title: 'Müşteri Seçimi Gerekli',
        message: 'Lütfen bir müşteri veya tedarikçi seçin.',
        confirmLabel: 'Tamam',
      );
      return;
    }

    // Ürün kontrolü
    final validItems = _invoiceItems.where((item) => item.productId != null && item.quantity > 0 && item.unitPrice > 0).toList();
    if (validItems.isEmpty) {
      await AppDialog.showError(
        context: context,
        title: 'Ürün Gerekli',
        message: 'Lütfen en az bir ürün ekleyin ve ürün bilgilerini doldurun.',
        confirmLabel: 'Tamam',
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      // Tarih formatlarını parse et
      final invoiceDateParts = _invoiceDate.split(' ');
      final invoiceDay = int.tryParse(invoiceDateParts[0]) ?? DateTime.now().day;
      final invoiceMonth = _getMonthIndex(invoiceDateParts[1]);
      final invoiceYear = int.tryParse(invoiceDateParts[2]) ?? DateTime.now().year;
      final invoiceDateTime = DateTime(invoiceYear, invoiceMonth, invoiceDay);
      
      final timeParts = _invoiceTime.split(':');
      final invoiceHour = int.tryParse(timeParts[0]) ?? 0;
      final invoiceMinute = int.tryParse(timeParts[1]) ?? 0;
      final invoiceDateTimeWithTime = DateTime(invoiceYear, invoiceMonth, invoiceDay, invoiceHour, invoiceMinute);

      final dueDateParts = _dueDate.split(' ');
      final dueDay = int.tryParse(dueDateParts[0]) ?? DateTime.now().day;
      final dueMonth = _getMonthIndex(dueDateParts[1]);
      final dueYear = int.tryParse(dueDateParts[2]) ?? DateTime.now().year;
      final dueDateTime = DateTime(dueYear, dueMonth, dueDay);

      // Para birimi kodunu çıkar
      String currencyCode = 'TRY';
      if (_currency.contains('USD')) {
        currencyCode = 'USD';
      } else if (_currency.contains('EUR')) {
        currencyCode = 'EUR';
      }

      // Fatura tipini belirle
      String type = 'SATIS'; // Satış Faturası (büyük harf)
      String direction = 'outgoing'; // Giden
      if (_invoiceType == 'Alış Faturası') {
        type = 'ALIS';
        direction = 'incoming'; // Gelen
      }

      // Birim kodlarını map et (unit -> unit_code)
      String getUnitCode(String unit) {
        const unitMap = {
          'Adet': 'C62',
          'Kg': 'KGM',
          'Litre': 'LTR',
          'M²': 'MTK',
          'M³': 'MTQ',
        };
        return unitMap[unit] ?? 'C62'; // Varsayılan: Adet
      }

      // Müşteri bilgilerini hazırla
      final customerId = int.tryParse(_selectedCustomerId ?? '') ?? 0;
      final customerData = <String, dynamic>{
        'id': customerId,
        'is_new': false,
      };
      
      // Müşteri adı - önce _selectedCustomerName'den, yoksa detail'den
      if (_selectedCustomerName != null && _selectedCustomerName!.isNotEmpty) {
        customerData['name'] = _selectedCustomerName!;
      }
      
      // Eğer müşteri detayları varsa, diğer alanları da ekle
      if (_selectedCustomerDetail != null) {
        final detail = _selectedCustomerDetail!;
        
        // Müşteri adı (eğer _selectedCustomerName yoksa)
        if (!customerData.containsKey('name') && detail['name'] != null) {
          customerData['name'] = detail['name'].toString();
        }
        
        // Vergi numarası
        if (detail['tax_number'] != null) {
          customerData['tax_number'] = detail['tax_number'].toString();
        }
        
        // Email
        if (detail['email'] != null) {
          customerData['email'] = detail['email'].toString();
        }
        
        // Müşteri tipi (corporate veya individual)
        if (detail['type'] != null) {
          final customerType = detail['type'].toString();
          // API'de "corporate" veya "individual" bekliyor
          if (customerType == 'corporate' || customerType == 'individual') {
            customerData['customer_type'] = customerType;
          } else {
            // Eğer farklı bir format varsa, varsayılan olarak corporate yap
            customerData['customer_type'] = 'corporate';
          }
        } else {
          // Type yoksa varsayılan olarak corporate
          customerData['customer_type'] = 'corporate';
        }
        
        // Takma ad (alias)
        if (detail['alias'] != null) {
          customerData['alias'] = detail['alias'].toString();
        }
      } else {
        // Detay yoksa varsayılan customer_type ekle
        customerData['customer_type'] = 'corporate';
      }

      // API'ye gönderilecek veri - API dokümantasyonuna göre düzenlendi
      final detailsData = <String, dynamic>{
        'direction': direction, // 'incoming' veya 'outgoing' - required
        'invoice_type': type, // 'ALIS', 'SATIS', 'IADE', vb. - required
        'profile': 'EARSIVFATURA', // Geçerli profil değerleri: TEMELFATURA, TICARIFATURA, EARSIVFATURA, IHRACAT, YOLCUBERABERFATURA, OZELFATURA, KAMU - required
        'invoice_date': DateFormat('yyyy-MM-dd').format(invoiceDateTime), // required - date format (yyyy-MM-dd)
        'issue_time': DateFormat('HH:mm').format(invoiceDateTimeWithTime), // required - time format (HH:mm)
        'currency': currencyCode, // 'TRY', 'USD', 'EUR', 'GBP' - required
        'exchange_rate': currencyCode == 'TRY' ? 1.0 : 1.0, // >= 0.0001 - required (TRY için 1.0, diğer para birimleri için güncel kur gerekli)
      };
      
      // due_date optional - sadece doluysa gönder
      if (_dueDate.isNotEmpty) {
        detailsData['due_date'] = DateFormat('yyyy-MM-dd').format(dueDateTime);
      }
      
      // notes optional
      if (_description != null && _description!.isNotEmpty) {
        detailsData['notes'] = [_description!];
      }
      
      final linesData = validItems.map((item) {
        // Ürün adı kontrolü - <= 255 characters
        final productName = (item.productName ?? '').length > 255 
            ? (item.productName ?? '').substring(0, 255) 
            : (item.productName ?? '');
        
        // Quantity kontrolü - >= 0.001 (biz integer kullandığımız için minimum 1)
        final quantity = item.quantity > 0 ? item.quantity.toDouble() : 1.0;
        
        // Unit price kontrolü - >= 0
        final unitPrice = item.unitPrice >= 0 ? item.unitPrice : 0.0;
        
        // Tax rate kontrolü - >= 0, <= 100
        final taxRate = item.vatRate.clamp(0, 100).toDouble();
        
        final lineData = <String, dynamic>{
          'name': productName, // required - string, <= 255 characters
          'quantity': quantity, // required - number, >= 0.001
          'unit_code': getUnitCode(item.unit), // required - string (C62, KGM, LTR, vb.)
          'unit_price': unitPrice, // required - number, >= 0
          'tax_rate': taxRate, // required - number, >= 0, <= 100
        };
        
        // product_id optional
        if (item.productId != null) {
          lineData['product_id'] = item.productId;
        }
        
        return lineData;
      }).toList();
      
      final invoiceData = <String, dynamic>{
        'customer': customerData,
        'details': detailsData,
        'lines': linesData,
      };
      
      // meta optional
      if (_orderNumber.isNotEmpty || _orderDate.isNotEmpty) {
        final metaData = <String, dynamic>{};
        if (_orderNumber.isNotEmpty) {
          metaData['original_invoice_number'] = _orderNumber.length > 16 
              ? _orderNumber.substring(0, 16) 
              : _orderNumber;
        }
        if (_orderDate.isNotEmpty) {
          metaData['original_invoice_issue_date'] = _orderDate;
        }
        invoiceData['meta'] = metaData;
      }
      
      // DETAYLI DEBUG LOGLARI
      print('\n🔍 ========== FATURA OLUŞTURMA DEBUG ==========');
      print('📋 Customer Data:');
      print('   ID: ${customerData['id']}');
      print('   is_new: ${customerData['is_new']}');
      print('   name: ${customerData['name'] ?? 'YOK'}');
      print('   tax_number: ${customerData['tax_number'] ?? 'YOK'}');
      print('   email: ${customerData['email'] ?? 'YOK'}');
      print('   customer_type: ${customerData['customer_type'] ?? 'YOK'}');
      print('   alias: ${customerData['alias'] ?? 'YOK'}');
      
      print('\n📋 Details Data:');
      detailsData.forEach((key, value) {
        print('   $key: $value (${value.runtimeType})');
      });
      
      print('\n📋 Lines Data (${linesData.length} adet):');
      for (int i = 0; i < linesData.length; i++) {
        print('   Line ${i + 1}:');
        linesData[i].forEach((key, value) {
          print('      $key: $value (${value.runtimeType})');
        });
      }
      
      if (invoiceData.containsKey('meta')) {
        print('\n📋 Meta Data:');
        invoiceData['meta'].forEach((key, value) {
          print('   $key: $value');
        });
      }
      
      print('\n📤 JSON Format:');
      try {
        final jsonString = jsonEncode(invoiceData);
        print('   ${jsonString.substring(0, jsonString.length > 500 ? 500 : jsonString.length)}${jsonString.length > 500 ? '...' : ''}');
      } catch (e) {
        print('   ❌ JSON encode hatası: $e');
      }
      
      print('===============================================\n');

      final result = await _repository.createInvoice(invoiceData);

      setState(() {
        _isSaving = false;
      });

      if (result?.success == true && result?.data != null) {
        if (mounted) {
          await AppDialog.showSuccess(
            context: context,
            title: 'Başarılı',
            message: 'Fatura başarıyla oluşturuldu.',
            confirmLabel: 'Tamam',
          );
          
          // Fatura detay sayfasına yönlendir
          if (mounted) {
            context.go('/invoice-detail/${result!.data!.id}');
          }
        }
      } else {
        if (mounted) {
          await AppDialog.showError(
            context: context,
            title: 'Hata',
            message: result?.message ?? 'Fatura oluşturulurken bir hata oluştu.',
            confirmLabel: 'Tamam',
          );
        }
      }
    } catch (e) {
      setState(() {
        _isSaving = false;
      });
      
      if (mounted) {
        await AppDialog.showError(
          context: context,
          title: 'Hata',
          message: 'Fatura oluşturulurken bir hata oluştu: ${e.toString()}',
          confirmLabel: 'Tamam',
        );
      }
    }
  }

  int _getMonthIndex(String monthName) {
    const months = {
      'Ocak': 1, 'Şubat': 2, 'Mart': 3, 'Nisan': 4, 'Mayıs': 5, 'Haziran': 6,
      'Temmuz': 7, 'Ağustos': 8, 'Eylül': 9, 'Ekim': 10, 'Kasım': 11, 'Aralık': 12
    };
    return months[monthName] ?? DateTime.now().month;
  }
}

class InvoiceItem {
  String? productName;
  int quantity;
  String unit;
  double unitPrice;
  int vatRate;
  int? productId; // Seçilen ürünün ID'si

  InvoiceItem({
    this.productName,
    required this.quantity,
    required this.unit,
    required this.unitPrice,
    required this.vatRate,
    this.productId,
  });
}