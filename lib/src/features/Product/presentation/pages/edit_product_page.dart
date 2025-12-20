import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/features/FastSale/data/models/list_products_model.dart';
import 'package:synclist/src/features/FastSale/presentation/Blocs/fastSaleBloc/handler/get_list_handler.dart';
import 'package:synclist/src/widgets/app_dialog.dart';

enum ProductEditTabType {
  basicInfo, // Temel Bilgiler
  details, // Ürün Detayları
}

enum PricingTabType {
  accounting, // Muhasebe Fiyatları
  retail, // Perakende Fiyatları
}

class EditProductPage extends StatefulWidget {
  final String productId;

  const EditProductPage({
    super.key,
    required this.productId,
  });

  @override
  State<EditProductPage> createState() => _EditProductPageState();
}

class _EditProductPageState extends State<EditProductPage> {
  ProductEditTabType _selectedTab = ProductEditTabType.basicInfo;
  PricingTabType _selectedPricingTab = PricingTabType.accounting;

  // API Repository
  final FastSaleRepository _repository = FastSaleRepository();
  bool _isLoading = true;
  bool _isSaving = false;
  ListProductsModel? _product;

  // Temel Bilgiler form verileri
  final TextEditingController _productNameController = TextEditingController();
  final TextEditingController _skuController = TextEditingController();
  final TextEditingController _barcodeController = TextEditingController();
  String? _selectedProductType;
  String? _selectedUnit;
  bool _isWeighted = false;
  bool _isActive = true;

  // Ürün Detayları form verileri
  String? _selectedCategory;
  final TextEditingController _gtipCodeController = TextEditingController();
  final TextEditingController _originController = TextEditingController();
  final TextEditingController _shelfNumberController = TextEditingController();
  final TextEditingController _criticalStockLevelController = TextEditingController();
  final TextEditingController _stockQuantityController = TextEditingController();

  // Fiyat bilgileri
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

  // Dropdown seçenekleri
  final List<String> _productTypes = ['Takipli', 'Takipsiz'];
  final List<String> _productTypeValues = ['tracked', 'untracked'];
  final List<String> _units = [
    'Adet (EA)',
    'Kilogram (KGM)',
    'Litre (LTR)',
    'Gram (GRM)',
    'Metre (MTR)',
    'Paket (PK)',
    'Düzine (DZN)'
  ];
  final List<String> _unitCodes = ['EA', 'KGM', 'LTR', 'GRM', 'MTR', 'PK', 'DZN'];
  final List<String> _categories = ['Kategori 1', 'Kategori 2', 'Kategori 3']; // TODO: API'den çek
  final List<String> _taxRates = ['%0 KDV', '%1 KDV', '%10 KDV', '%20 KDV'];
  final List<String> _taxRateValues = ['0_kdv', '1_kdv', '10_kdv', '20_kdv'];
  final List<String> _currencies = ['Türk Lirası', 'USD', 'EUR'];
  final List<String> _currencyValues = ['TRY', 'USD', 'EUR'];

  @override
  void initState() {
    super.initState();
    _loadProductDetail();
  }

  Future<void> _loadProductDetail() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final productId = int.tryParse(widget.productId);
      if (productId == null) {
        setState(() {
          _isLoading = false;
        });
        if (mounted) {
          AppDialog.showError(
            context: context,
            title: 'Hata',
            message: 'Geçersiz ürün ID',
          );
        }
        return;
      }

      final result = await _repository.getProductDetail(productId);

      if (result?.success == true && result?.data != null) {
        setState(() {
          _product = result!.data;
          _populateFormFields(_product!);
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
        });
        if (mounted) {
          AppDialog.showError(
            context: context,
            title: 'Hata',
            message: result?.message ?? 'Ürün detayı yüklenemedi',
          );
        }
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        AppDialog.showError(
          context: context,
          title: 'Hata',
          message: 'Ürün detayı yüklenirken hata oluştu: $e',
        );
      }
    }
  }

  void _populateFormFields(ListProductsModel product) {
    // Temel bilgiler
    _productNameController.text = product.name;
    _skuController.text = product.sku ?? '';
    _barcodeController.text = product.barcode ?? '';
    _isWeighted = product.isWeighted ?? false;
    _isActive = product.isActive ?? true;

    // Ürün türü
    if (product.type?.value != null) {
      final typeValue = product.type!.value!;
      final typeIndex = _productTypeValues.indexOf(typeValue);
      if (typeIndex >= 0) {
        _selectedProductType = _productTypes[typeIndex];
      }
    }

    // Birim
    if (product.unitCode?.value != null) {
      final unitValue = product.unitCode!.value!;
      final unitIndex = _unitCodes.indexOf(unitValue);
      if (unitIndex >= 0) {
        _selectedUnit = _units[unitIndex];
      }
    }

    // Fiyatlar
    _accountingBuyNetController.text = (product.accountBuyingPrice ?? 0).toStringAsFixed(2);
    _accountingSellNetController.text = (product.accountSellingPrice ?? 0).toStringAsFixed(2);
    _retailBuyNetController.text = (product.retailBuyingPrice ?? 0).toStringAsFixed(2);
    _retailSellNetController.text = (product.retailSellingPrice ?? 0).toStringAsFixed(2);

    // KDV oranı
    if (product.accountTaxRate?.percentage != null) {
      final taxPercentage = product.accountTaxRate!.percentage!;
      final taxIndex = _taxRates.indexWhere((rate) => rate.contains('$taxPercentage'));
      if (taxIndex >= 0) {
        _selectedTaxRate = _taxRates[taxIndex];
      }
    }

    // Para birimi
    if (product.accountCurrency?.value != null) {
      final currencyValue = product.accountCurrency!.value!;
      final currencyIndex = _currencyValues.indexOf(currencyValue);
      if (currencyIndex >= 0) {
        _selectedCurrency = _currencies[currencyIndex];
      }
    }

    // Stok bilgileri
    _stockQuantityController.text = (product.stockQuantity ?? 0).toString();
    _criticalStockLevelController.text = (product.criticalStockLevel ?? 0).toString();

    // Brüt fiyatları hesapla
    _calculateGrossPrices();
  }

  void _calculateGrossPrices() {
    if (_product == null) return;

    final taxPercentage = _product!.accountTaxRate?.percentage ?? 0;
    final accountingBuyNet = _product!.accountBuyingPrice ?? 0;
    final accountingSellNet = _product!.accountSellingPrice ?? 0;
    final retailBuyNet = _product!.retailBuyingPrice ?? 0;
    final retailSellNet = _product!.retailSellingPrice ?? 0;

    _accountingBuyGrossController.text = (accountingBuyNet * (1 + taxPercentage / 100)).toStringAsFixed(2);
    _accountingSellGrossController.text = (accountingSellNet * (1 + taxPercentage / 100)).toStringAsFixed(2);
    _retailBuyGrossController.text = (retailBuyNet * (1 + taxPercentage / 100)).toStringAsFixed(2);
    _retailSellGrossController.text = (retailSellNet * (1 + taxPercentage / 100)).toStringAsFixed(2);
  }

  @override
  void dispose() {
    _productNameController.dispose();
    _skuController.dispose();
    _barcodeController.dispose();
    _gtipCodeController.dispose();
    _originController.dispose();
    _shelfNumberController.dispose();
    _criticalStockLevelController.dispose();
    _stockQuantityController.dispose();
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
    if (_isLoading) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (_product == null) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.grey),
                const SizedBox(height: 16),
                const Text(
                  'Ürün bulunamadı',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    if (context.canPop()) {
                      context.pop();
                    } else {
                      context.go('/products');
                    }
                  },
                  child: const Text(
                    'Geri Dön',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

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
                  // Geri Butonu
                  GestureDetector(
                    onTap: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go('/products');
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.arrow_back,
                        size: 20,
                        color: Colors.grey[700],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildMainTabButton(
                      label: 'Temel Bilgiler',
                      type: ProductEditTabType.basicInfo,
                      isSelected: _selectedTab == ProductEditTabType.basicInfo,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildMainTabButton(
                      label: 'Ürün Detayları',
                      type: ProductEditTabType.details,
                      isSelected: _selectedTab == ProductEditTabType.details,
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

  Future<void> _saveProduct() async {
    if (_productNameController.text.trim().isEmpty) {
      AppDialog.showError(
        context: context,
        title: 'Hata',
        message: 'Lütfen ürün adını girin',
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final productId = int.tryParse(widget.productId);
      if (productId == null) {
        setState(() {
          _isSaving = false;
        });
        AppDialog.showError(
          context: context,
          title: 'Hata',
          message: 'Geçersiz ürün ID',
        );
        return;
      }

      // Fiyatları parse et
      final accountingBuyNet = double.tryParse(_accountingBuyNetController.text.trim().replaceAll(',', '.')) ?? 0.0;
      final accountingSellNet = double.tryParse(_accountingSellNetController.text.trim().replaceAll(',', '.')) ?? 0.0;
      final retailBuyNet = double.tryParse(_retailBuyNetController.text.trim().replaceAll(',', '.')) ?? 0.0;
      final retailSellNet = double.tryParse(_retailSellNetController.text.trim().replaceAll(',', '.')) ?? 0.0;

      // Dropdown değerlerini al
      final taxRateIndex = _selectedTaxRate != null ? _taxRates.indexOf(_selectedTaxRate!) : -1;
      final taxRateValue = taxRateIndex >= 0 ? _taxRateValues[taxRateIndex] : '0_kdv';
      final currencyIndex = _selectedCurrency != null ? _currencies.indexOf(_selectedCurrency!) : -1;
      final currencyValue = currencyIndex >= 0 ? _currencyValues[currencyIndex] : 'TRY';
      final productTypeIndex = _selectedProductType != null ? _productTypes.indexOf(_selectedProductType!) : -1;
      final productTypeValue = productTypeIndex >= 0 ? _productTypeValues[productTypeIndex] : 'untracked';
      final unitIndex = _selectedUnit != null ? _units.indexOf(_selectedUnit!) : -1;
      final unitCodeValue = unitIndex >= 0 ? _unitCodes[unitIndex] : 'EA';

      // Stok bilgilerini al (string olarak gönderilmeli)
      final stockQuantity = _stockQuantityController.text.trim();
      final criticalStockLevel = _criticalStockLevelController.text.trim();

      // Ürün verilerini hazırla
      final productData = <String, dynamic>{
        'name': _productNameController.text.trim(),
        'sku': _skuController.text.trim().isNotEmpty ? _skuController.text.trim() : '',
        'barcode': _barcodeController.text.trim().isNotEmpty ? _barcodeController.text.trim() : null,
        'type': productTypeValue,
        'is_weighted': _isWeighted,
        'is_active': _isActive,
        'unit_code': unitCodeValue,

        // Stok bilgileri (string olarak gönderilmeli)
        'quantity': stockQuantity.isNotEmpty ? stockQuantity : '0',
        'critical_stock_level': criticalStockLevel.isNotEmpty ? criticalStockLevel : '0',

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
      };

      // Null değerleri temizle
      productData.removeWhere((key, value) => value == null);

      final result = await _repository.updateProduct(productId, productData);

      if (result?.success == true) {
        // Cache'i temizle
        GetListHandler.clearProductCache();

        if (mounted) {
          AppDialog.showSuccess(
            context: context,
            title: 'Başarılı',
            message: 'Ürün başarıyla güncellendi',
          );
          // Ürün detay sayfasına geri dön
          Future.delayed(const Duration(milliseconds: 500), () {
            if (mounted) {
              if (context.canPop()) {
                context.pop();
              } else {
                // Eğer pop yapılamıyorsa, ürün detay sayfasına git
                context.go('/product-detail/${widget.productId}');
              }
            }
          });
        }
      } else {
        if (mounted) {
          AppDialog.showError(
            context: context,
            title: 'Hata',
            message: result?.message ?? 'Ürün güncellenirken bir hata oluştu',
          );
        }
      }
    } catch (e) {
      if (mounted) {
        AppDialog.showError(
          context: context,
          title: 'Hata',
          message: 'Hata: $e',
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

  Widget _buildMainTabButton({
    required String label,
    required ProductEditTabType type,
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
      case ProductEditTabType.basicInfo:
        return _buildBasicInfoTab();
      case ProductEditTabType.details:
        return _buildDetailsTab();
    }
  }

  Widget _buildBasicInfoTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Ürün Adı
        _buildTextField(
          label: 'Ürün Adı',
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
        _buildTextField(
          label: 'Barkod',
          controller: _barcodeController,
          hint: 'Barkod girin veya taratın...',
        ),

        const SizedBox(height: 16),

        // Ürün Türü
        _buildDropdownField(
          label: 'Ürün Türü',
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
          label: 'Birim',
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
              _buildTextField(
                label: 'Kritik Stok Seviyesi',
                controller: _criticalStockLevelController,
                keyboardType: TextInputType.number,
                hint: 'Minimum stok seviyesi (uyarı için)',
              ),

              const SizedBox(height: 16),

              // Stok Miktarı
              _buildTextField(
                label: 'Stok Miktarı',
                controller: _stockQuantityController,
                keyboardType: TextInputType.number,
                hint: 'Mevcut stok miktarı',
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
                      _selectedPricingTab = PricingTabType.accounting;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: _selectedPricingTab == PricingTabType.accounting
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
                          color: _selectedPricingTab == PricingTabType.accounting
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
                      _selectedPricingTab = PricingTabType.retail;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: _selectedPricingTab == PricingTabType.retail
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
                          color: _selectedPricingTab == PricingTabType.retail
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
        if (_selectedPricingTab == PricingTabType.accounting)
          _buildAccountingPrices()
        else
          _buildRetailPrices(),

        const SizedBox(height: 16),

        // KDV Oranı
        _buildDropdownField(
          label: 'KDV Oranı',
          value: _selectedTaxRate,
          items: _taxRates,
          placeholder: 'Seçiniz',
          onChanged: (value) {
            setState(() {
              _selectedTaxRate = value;
            });
          },
        ),

        const SizedBox(height: 16),

        // Para Birimi
        _buildDropdownField(
          label: 'Para Birimi',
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
              hintText: hint != null && (hint.contains('Gümrük') || hint.contains('Menşe') || hint.contains('raf'))
                  ? null
                  : hint,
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
}
