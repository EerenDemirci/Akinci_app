import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/features/FastSale/presentation/Blocs/fastSaleBloc/handler/get_list_handler.dart';

enum ProductAddTabType {
  basicInfo, // Temel Bilgiler
  details, // Ürün Detayları
}

enum PricingAddTabType {
  accounting, // Muhasebe Fiyatları
  retail, // Perakende Fiyatları
}

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  ProductAddTabType _selectedTab = ProductAddTabType.basicInfo;
  PricingAddTabType _selectedPricingTab = PricingAddTabType.accounting;

  // API Repository
  final FastSaleRepository _repository = FastSaleRepository();
  bool _isSaving = false;

  // Temel Bilgiler form verileri
  final TextEditingController _productNameController = TextEditingController();
  final TextEditingController _skuController = TextEditingController();
  final TextEditingController _barcodeController = TextEditingController();
  String? _selectedProductType;
  String? _selectedUnit;
  bool _isWeighted = false;
  bool _isActive = true;

  // MOCK DATA - Ürün Detayları form verileri
  String? _selectedCategory;
  final TextEditingController _gtipCodeController = TextEditingController();
  final TextEditingController _originController = TextEditingController();
  final TextEditingController _shelfNumberController = TextEditingController();
  String? _selectedCriticalStockLevel;
  String? _selectedStockQuantity;

  // MOCK DATA - Fiyat bilgileri
  final TextEditingController _accountingBuyNetController = TextEditingController();
  final TextEditingController _accountingBuyGrossController = TextEditingController();
  final TextEditingController _accountingSellNetController = TextEditingController();
  final TextEditingController _accountingSellGrossController = TextEditingController();
  final TextEditingController _retailBuyNetController = TextEditingController();
  final TextEditingController _retailBuyGrossController = TextEditingController();
  final TextEditingController _retailSellNetController = TextEditingController();
  final TextEditingController _retailSellGrossController = TextEditingController();
  String? _selectedTaxRate;
  String? _selectedCurrency;

  // Listener'ları sakla (dispose için)
  late final VoidCallback _accountingBuyNetListener;
  late final VoidCallback _accountingSellNetListener;
  late final VoidCallback _retailBuyNetListener;
  late final VoidCallback _retailSellNetListener;

  // Dropdown seçenekleri
  final List<String> _productTypes = ['Takipli', 'Takipsiz'];
  final List<String> _productTypeValues = ['tracked', 'untracked'];
  final List<String> _units = ['Adet (EA)', 'Kilogram (KGM)', 'Litre (LTR)', 'Gram (GRM)', 'Metre (MTR)', 'Paket (PK)', 'Düzine (DZN)'];
  final List<String> _unitCodes = ['EA', 'KGM', 'LTR', 'GRM', 'MTR', 'PK', 'DZN'];
  final List<String> _categories = ['Kategori 1', 'Kategori 2', 'Kategori 3']; // TODO: API'den çek
  final List<int> _categoryIds = [1, 2, 3]; // TODO: API'den çek
  final List<String> _criticalStockLevels = ['0', '5', '10', '20', '50'];
  final List<String> _stockQuantities = ['0', '5', '10', '20', '50', '100'];
  final List<String> _taxRates = ['%0 KDV', '%1 KDV', '%10 KDV', '%20 KDV'];
  final List<String> _taxRateValues = ['0_kdv', '1_kdv', '10_kdv', '20_kdv'];
  final List<String> _currencies = ['Türk Lirası', 'USD', 'EUR'];
  final List<String> _currencyValues = ['TRY', 'USD', 'EUR'];

  @override
  void initState() {
    super.initState();
    // Fiyat alanlarına default 0 değeri ekle
    _accountingBuyNetController.text = '0';
    _accountingBuyGrossController.text = '0';
    _accountingSellNetController.text = '0';
    _accountingSellGrossController.text = '0';
    _retailBuyNetController.text = '0';
    _retailBuyGrossController.text = '0';
    _retailSellNetController.text = '0';
    _retailSellGrossController.text = '0';

    // KDV default olarak %0 KDV seç
    _selectedTaxRate = '%0 KDV';

    // Net fiyat değiştiğinde brüt fiyatı otomatik hesapla
    _accountingBuyNetListener = () {
      if (mounted) {
        _calculateGrossPrice('accounting', 'buy');
      }
    };
    _accountingSellNetListener = () {
      if (mounted) {
        _calculateGrossPrice('accounting', 'sell');
      }
    };
    _retailBuyNetListener = () {
      if (mounted) {
        _calculateGrossPrice('retail', 'buy');
      }
    };
    _retailSellNetListener = () {
      if (mounted) {
        _calculateGrossPrice('retail', 'sell');
      }
    };

    _accountingBuyNetController.addListener(_accountingBuyNetListener);
    _accountingSellNetController.addListener(_accountingSellNetListener);
    _retailBuyNetController.addListener(_retailBuyNetListener);
    _retailSellNetController.addListener(_retailSellNetListener);
  }

  // Brüt fiyat hesaplama
  void _calculateGrossPrice(String type, String priceType) {
    if (!mounted) return;

    // KDV oranını al
    double taxRate = 0.0;
    if (_selectedTaxRate != null) {
      final taxRateIndex = _taxRates.indexOf(_selectedTaxRate!);
      if (taxRateIndex >= 0) {
        // KDV değerini parse et (%0 KDV -> 0, %1 KDV -> 1, %10 KDV -> 10, %20 KDV -> 20)
        // Önce '% KDV' veya '%KDV' kısmını kaldır, sonra '%' işaretini kaldır
        String taxRateStr = _taxRates[taxRateIndex];
        taxRateStr = taxRateStr.replaceAll('% KDV', '');
        taxRateStr = taxRateStr.replaceAll('%KDV', '');
        taxRateStr = taxRateStr.replaceAll(' ', '');
        taxRateStr = taxRateStr.replaceAll('%', '');
        taxRate = double.tryParse(taxRateStr) ?? 0.0;
      }
    }

    // Net fiyatı al
    double netPrice = 0.0;
    TextEditingController? grossController;

    if (type == 'accounting' && priceType == 'buy') {
      netPrice = double.tryParse(_accountingBuyNetController.text.trim().replaceAll(',', '.')) ?? 0.0;
      grossController = _accountingBuyGrossController;
    } else if (type == 'accounting' && priceType == 'sell') {
      netPrice = double.tryParse(_accountingSellNetController.text.trim().replaceAll(',', '.')) ?? 0.0;
      grossController = _accountingSellGrossController;
    } else if (type == 'retail' && priceType == 'buy') {
      netPrice = double.tryParse(_retailBuyNetController.text.trim().replaceAll(',', '.')) ?? 0.0;
      grossController = _retailBuyGrossController;
    } else if (type == 'retail' && priceType == 'sell') {
      netPrice = double.tryParse(_retailSellNetController.text.trim().replaceAll(',', '.')) ?? 0.0;
      grossController = _retailSellGrossController;
    }

    if (grossController != null) {
      // Brüt fiyat = Net fiyat * (1 + KDV/100)
      // Örnek: Net 100, KDV %1 -> 100 * (1 + 1/100) = 100 * 1.01 = 101
      final grossPrice = netPrice * (1 + taxRate / 100);
      final newGrossText = grossPrice.toStringAsFixed(2);

      // Anlık değişiklik için direkt text'i güncelle (sadece değişmişse)
      if (grossController.text != newGrossText) {
        // Listener'ı geçici olarak kaldır (sonsuz döngüyü önlemek için)
        // Ama bizim brüt controller'larında listener yok, o yüzden sorun yok
        grossController.text = newGrossText;
      }
    }
  }

  // Form validasyonu
  bool _validateForm() {
    if (_productNameController.text.trim().isEmpty) {
      return false;
    }
    if (_selectedProductType == null) {
      return false;
    }
    if (_selectedUnit == null) {
      return false;
    }
    if (_selectedTaxRate == null) {
      return false;
    }
    if (_selectedCurrency == null) {
      return false;
    }
    return true;
  }

  // Formu sıfırla
  void _resetForm() {
    setState(() {
      _productNameController.clear();
      _skuController.clear();
      _barcodeController.clear();
      _selectedProductType = null;
      _selectedUnit = null;
      _isWeighted = false;
      _isActive = true;
      _selectedCategory = null;
      _gtipCodeController.clear();
      _originController.clear();
      _shelfNumberController.clear();
      _selectedCriticalStockLevel = null;
      _selectedStockQuantity = null;
      _accountingBuyNetController.text = '0';
      _accountingBuyGrossController.text = '0';
      _accountingSellNetController.text = '0';
      _accountingSellGrossController.text = '0';
      _retailBuyNetController.text = '0';
      _retailBuyGrossController.text = '0';
      _retailSellNetController.text = '0';
      _retailSellGrossController.text = '0';
      _selectedTaxRate = '%0 KDV';
      _selectedCurrency = null;
      _selectedTab = ProductAddTabType.basicInfo;
      _selectedPricingTab = PricingAddTabType.accounting;
    });
  }

  // Ürünü kaydet
  Future<void> _saveProduct() async {
    if (!_validateForm()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Lütfen zorunlu alanları doldurun',
            style: TextStyle(
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      // Fiyatları parse et (virgülü noktaya çevir)
      final accountingBuyNet = double.tryParse(_accountingBuyNetController.text.trim().replaceAll(',', '.')) ?? 0.0;
      final accountingSellNet = double.tryParse(_accountingSellNetController.text.trim().replaceAll(',', '.')) ?? 0.0;
      final retailBuyNet = double.tryParse(_retailBuyNetController.text.trim().replaceAll(',', '.')) ?? 0.0;
      final retailSellNet = double.tryParse(_retailSellNetController.text.trim().replaceAll(',', '.')) ?? 0.0;

      // Dropdown değerlerini al
      final taxRateIndex = _taxRates.indexOf(_selectedTaxRate!);
      final taxRateValue = _taxRateValues[taxRateIndex];
      final currencyIndex = _currencies.indexOf(_selectedCurrency!);
      final currencyValue = _currencyValues[currencyIndex];
      final productTypeIndex = _productTypes.indexOf(_selectedProductType!);
      final productTypeValue = _productTypeValues[productTypeIndex];
      final unitIndex = _units.indexOf(_selectedUnit!);
      final unitCodeValue = _unitCodes[unitIndex];
      final categoryIndex = _selectedCategory != null ? _categories.indexOf(_selectedCategory!) : -1;
      final categoryId = categoryIndex >= 0 ? _categoryIds[categoryIndex] : null;

      // Ürün verilerini hazırla
      final productData = <String, dynamic>{
        'name': _productNameController.text.trim(),
        'sku': _skuController.text.trim().isNotEmpty ? _skuController.text.trim() : '',
        'barcode': _barcodeController.text.trim().isNotEmpty ? _barcodeController.text.trim() : null,
        'type': productTypeValue,
        'is_weighted': _isWeighted,
        'is_active': _isActive,
        'unit_code': unitCodeValue,

        // Muhasebe Fiyatları
        'account_buying_price': accountingBuyNet,
        'account_selling_price': accountingSellNet,
        'account_tax_rate': taxRateValue,
        'account_currency': currencyValue,

        // Perakende Fiyatları
        'retail_buying_price': retailBuyNet,
        'retail_selling_price': retailSellNet,
        'retail_tax_rate': taxRateValue,
        'retail_currency': currencyValue,

        // Ürün Detayları
        'gtip_code': _gtipCodeController.text.trim().isNotEmpty ? _gtipCodeController.text.trim() : null,
        'origin': _originController.text.trim().isNotEmpty ? _originController.text.trim() : null,
        'shelf_number': _shelfNumberController.text.trim().isNotEmpty ? _shelfNumberController.text.trim() : null,
        'critical_stock_level': _selectedCriticalStockLevel != null ? int.tryParse(_selectedCriticalStockLevel!) ?? 0 : null,
        'quantity': _selectedStockQuantity != null ? _selectedStockQuantity! : '0',
        'category_ids': categoryId != null ? [categoryId] : [],
        'description': null,
        'variations': <dynamic>[],
      };

      // Null değerleri temizle
      productData.removeWhere((key, value) => value == null);

      final result = await _repository.createProduct(productData);

      if (result?.success == true) {
        // Cache'i temizle
        GetListHandler.clearProductCache();

        if (mounted) {
          // Formu sıfırla
          _resetForm();

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Ürün başarıyla eklendi',
                style: TextStyle(
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              backgroundColor: Colors.green,
            ),
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                result?.message ?? 'Ürün oluşturulurken bir hata oluştu',
                style: const TextStyle(
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 4),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Hata: $e',
              style: const TextStyle(
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  void dispose() {
    // Listener'ları kaldır
    _accountingBuyNetController.removeListener(_accountingBuyNetListener);
    _accountingSellNetController.removeListener(_accountingSellNetListener);
    _retailBuyNetController.removeListener(_retailBuyNetListener);
    _retailSellNetController.removeListener(_retailSellNetListener);

    _productNameController.dispose();
    _skuController.dispose();
    _barcodeController.dispose();
    _gtipCodeController.dispose();
    _originController.dispose();
    _shelfNumberController.dispose();
    _accountingBuyNetController.dispose();
    _accountingBuyGrossController.dispose();
    _accountingSellNetController.dispose();
    _accountingSellGrossController.dispose();
    _retailBuyNetController.dispose();
    _retailBuyGrossController.dispose();
    _retailSellNetController.dispose();
    _retailSellGrossController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),

            // Tab Navigation
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: _buildMainTabButton(
                      label: 'Temel Bilgiler',
                      type: ProductAddTabType.basicInfo,
                      isSelected: _selectedTab == ProductAddTabType.basicInfo,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildMainTabButton(
                      label: 'Ürün Detayları',
                      type: ProductAddTabType.details,
                      isSelected: _selectedTab == ProductAddTabType.details,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildTabContent(),
                    
                    const SizedBox(height: 24),
                    
                    // Kaydet Butonu
                    SizedBox(
                      width: double.infinity,
                      child: GestureDetector(
                        onTap: _isSaving ? null : _saveProduct,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          decoration: BoxDecoration(
                            color: _isSaving ? Colors.grey : const Color(0xFF2E7D32),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: _isSaving
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                    ),
                                  )
                                : const Text(
                                    'Kaydet',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      fontFamily: 'Inter',
                                      letterSpacing: -0.2,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ),
                    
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

  Widget _buildMainTabButton({
    required String label,
    required ProductAddTabType type,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTab = type;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2E7D32) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : Colors.grey[700],
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_selectedTab) {
      case ProductAddTabType.basicInfo:
        return _buildBasicInfoTab();
      case ProductAddTabType.details:
        return _buildDetailsTab();
    }
  }

  Widget _buildBasicInfoTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Ürün Adı
        _buildTextField(
          label: 'Ürün Adı *',
          controller: _productNameController,
        ),

        const SizedBox(height: 16),

        // SKU (Stok Kodu)
        _buildTextField(
          label: 'SKU (Stok Kodu)',
          controller: _skuController,
        ),

        const SizedBox(height: 16),

        // Barkod
        _buildBarcodeField(),

        const SizedBox(height: 16),

        // Ürün Türü
        _buildDropdownField(
          label: 'Ürün Türü *',
          value: _selectedProductType,
          items: _productTypes,
          placeholder: 'Seçiniz',
          onChanged: (value) {
            setState(() {
              _selectedProductType = value;
            });
          },
        ),

        const SizedBox(height: 16),

        // Birim
        _buildDropdownField(
          label: 'Birim *',
          value: _selectedUnit,
          items: _units,
          placeholder: 'Seçiniz',
          onChanged: (value) {
            setState(() {
              _selectedUnit = value;
            });
          },
        ),

        const SizedBox(height: 16),

        // Tartılabilir Ürün Toggle
        _buildToggleField(
          label: 'Tartılabilir Ürün',
          value: _isWeighted,
          onChanged: (value) {
            setState(() {
              _isWeighted = value;
            });
          },
        ),

        const SizedBox(height: 12),

        // Aktif Toggle
        _buildToggleField(
          label: 'Aktif',
          value: _isActive,
          onChanged: (value) {
            setState(() {
              _isActive = value;
            });
          },
        ),

        const SizedBox(height: 24),

        // Fiyat Bilgileri
        _buildPricingSection(),
      ],
    );
  }

  Widget _buildDetailsTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Kategori ve Sınıflandırma Kutucuğu
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Kategori ve Sınıflandırma',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 16),

              // Kategoriler
              _buildDropdownField(
                label: 'Kategoriler',
                value: _selectedCategory,
                items: _categories,
                placeholder: 'Kategori seçin...',
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value;
                  });
                },
              ),

              const SizedBox(height: 16),

              // GTİP Kodu
              _buildTextField(
                label: 'GTİP Kodu',
                controller: _gtipCodeController,
                keyboardType: TextInputType.number,
                hint: 'Gümrük Tarife İstatistik Pozisyonu - 12 haneli rakam',
              ),

              const SizedBox(height: 16),

              // Menşe ve Raf Numarası
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      label: 'Menşe',
                      controller: _originController,
                      hint: 'Ürünün Menşe Ülkesi',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      label: 'Raf Numarası',
                      controller: _shelfNumberController,
                      hint: 'Ürünün bulunduğu raf numarası',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Stok Konum Bilgileri Kutucuğu
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Stok Konum Bilgileri',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Ürünün bulunduğu raf numarası',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 16),

              // Kritik Stok Seviyesi
              _buildDropdownField(
                label: 'Kritik Stok Seviyesi',
                value: _selectedCriticalStockLevel,
                items: _criticalStockLevels,
                placeholder: 'Seçiniz',
                onChanged: (value) {
                  setState(() {
                    _selectedCriticalStockLevel = value;
                  });
                },
                hint: 'Minimum stok seviyesi (uyarı için)',
              ),

              const SizedBox(height: 16),

              // Stok Miktarı
              _buildDropdownField(
                label: 'Stok Miktarı',
                value: _selectedStockQuantity,
                items: _stockQuantities,
                placeholder: 'Seçiniz',
                onChanged: (value) {
                  setState(() {
                    _selectedStockQuantity = value;
                  });
                },
                hint: 'Stok miktarı sadece stok hareketleri ile değiştirilebilir',
              ),

              const SizedBox(height: 16),

              // + Açıklama Ekle Butonu
              GestureDetector(
                onTap: () {
                  // TODO: Açıklama ekleme dialogu
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.add,
                        size: 18,
                        color: const Color(0xFF2E7D32),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        'Açıklama Ekle',
                        style: TextStyle(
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
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Fiyat Bilgileri
        _buildPricingSection(),
      ],
    );
  }

  Widget _buildPricingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Fiyat Tab Navigation
        Container(
          height: 30,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedPricingTab = PricingAddTabType.accounting;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: _selectedPricingTab == PricingAddTabType.accounting
                          ? const Color(0xFF2E7D32)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        'Muhasebe Fiyatları',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: _selectedPricingTab == PricingAddTabType.accounting
                              ? Colors.white
                              : Colors.grey[700],
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedPricingTab = PricingAddTabType.retail;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: _selectedPricingTab == PricingAddTabType.retail
                          ? const Color(0xFF2E7D32)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        'Perakende Fiyatları',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: _selectedPricingTab == PricingAddTabType.retail
                              ? Colors.white
                              : Colors.grey[700],
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Fiyat Inputları
        if (_selectedPricingTab == PricingAddTabType.accounting)
          _buildAccountingPrices()
        else
          _buildRetailPrices(),

        const SizedBox(height: 16),

        // KDV Oranı
        _buildDropdownField(
          label: 'KDV Oranı *',
          value: _selectedTaxRate,
          items: _taxRates,
          placeholder: 'Seçiniz',
          onChanged: (value) {
            if (value != null) {
              setState(() {
                _selectedTaxRate = value;
              });
              // KDV değiştiğinde tüm brüt fiyatları yeniden hesapla (setState'ten sonra)
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _calculateGrossPrice('accounting', 'buy');
                _calculateGrossPrice('accounting', 'sell');
                _calculateGrossPrice('retail', 'buy');
                _calculateGrossPrice('retail', 'sell');
              });
            }
          },
        ),

        const SizedBox(height: 16),

        // Para Birimi
        _buildDropdownField(
          label: 'Para Birimi *',
          value: _selectedCurrency,
          items: _currencies,
          placeholder: 'Seçiniz',
          onChanged: (value) {
            setState(() {
              _selectedCurrency = value;
            });
          },
        ),
      ],
    );
  }

  Widget _buildAccountingPrices() {
    return Row(
      children: [
        // Alış Fiyatı
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Alış Fiyatı',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 8),
              _buildPriceTextField(
                label: 'Net Fiyat',
                controller: _accountingBuyNetController,
              ),
              const SizedBox(height: 8),
              _buildPriceTextField(
                label: 'Brüt Fiyat',
                controller: _accountingBuyGrossController,
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        // Satış Fiyatı
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Satış Fiyatı',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 8),
              _buildPriceTextField(
                label: 'Net Fiyat',
                controller: _accountingSellNetController,
              ),
              const SizedBox(height: 8),
              _buildPriceTextField(
                label: 'Brüt Fiyat',
                controller: _accountingSellGrossController,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRetailPrices() {
    return Row(
      children: [
        // Alış Fiyatı
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Alış Fiyatı',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 8),
              _buildPriceTextField(
                label: 'Net Fiyat',
                controller: _retailBuyNetController,
              ),
              const SizedBox(height: 8),
              _buildPriceTextField(
                label: 'Brüt Fiyat',
                controller: _retailBuyGrossController,
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        // Satış Fiyatı
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Satış Fiyatı',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 8),
              _buildPriceTextField(
                label: 'Net Fiyat',
                controller: _retailSellNetController,
              ),
              const SizedBox(height: 8),
              _buildPriceTextField(
                label: 'Brüt Fiyat',
                controller: _retailSellGrossController,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    String? hint,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        if (hint != null && (hint.contains('Gümrük') || hint.contains('Menşe') || hint.contains('raf')))
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              hint,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey[600],
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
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
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              hintText: hint != null && (hint.contains('Gümrük') || hint.contains('Menşe') || hint.contains('raf')) ? null : hint,
              hintStyle: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: EdgeInsets.zero,
              isDense: true,
            ),
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPriceTextField({
    required String label,
    required TextEditingController controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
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
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: EdgeInsets.zero,
              isDense: true,
            ),
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required String placeholder,
    required ValueChanged<String?> onChanged,
    String? hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        if (hint != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              hint,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey[600],
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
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
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            underline: const SizedBox(),
            icon: Icon(Icons.keyboard_arrow_down, size: 20, color: Colors.grey[600]),
            hint: Text(
              placeholder,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
            items: items.map((item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: const TextStyle(
                    fontSize: 14,
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                    color: Colors.black87,
                  ),
                ),
              );
            }).toList(),
            onChanged: onChanged,
            isDense: true,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildToggleField({
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: const Color(0xFF2E7D32),
        ),
      ],
    );
  }

  Widget _buildBarcodeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Barkod',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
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
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _barcodeController,
                  decoration: const InputDecoration(
                    hintText: 'Barkod girin veya taratın...',
                    hintStyle: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                    isDense: true,
                  ),
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () async {
                  final result = await context.push<String>('/barcode-scanner');
                  if (result != null && result.isNotEmpty && mounted) {
                    setState(() {
                      _barcodeController.text = result;
                    });
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E7D32),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.camera_alt,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
