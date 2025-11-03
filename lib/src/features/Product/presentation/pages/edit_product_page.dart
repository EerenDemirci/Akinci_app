import 'package:flutter/material.dart';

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

  // MOCK DATA - Temel Bilgiler form verileri
  final TextEditingController _productNameController = TextEditingController(text: 'Satış Faturası');
  final TextEditingController _skuController = TextEditingController();
  final TextEditingController _barcodeController = TextEditingController();
  String? _selectedProductType;
  String? _selectedUnit;
  bool _isWeighted = true;
  bool _isActive = true;

  // MOCK DATA - Ürün Detayları form verileri
  String? _selectedCategory;
  final TextEditingController _gtipCodeController = TextEditingController(text: '1236589756984');
  final TextEditingController _originController = TextEditingController(text: 'Türkiye');
  final TextEditingController _shelfNumberController = TextEditingController(text: 'A1-B2-C3');
  String? _selectedCriticalStockLevel;
  String? _selectedStockQuantity;

  // MOCK DATA - Fiyat bilgileri
  final TextEditingController _accountingBuyNetController = TextEditingController(text: '0,00');
  final TextEditingController _accountingBuyGrossController = TextEditingController(text: '0,00');
  final TextEditingController _accountingSellNetController = TextEditingController(text: '0.00');
  final TextEditingController _accountingSellGrossController = TextEditingController(text: '0.00');
  final TextEditingController _retailBuyNetController = TextEditingController(text: '0,00');
  final TextEditingController _retailBuyGrossController = TextEditingController(text: '0,00');
  final TextEditingController _retailSellNetController = TextEditingController(text: '0.00');
  final TextEditingController _retailSellGrossController = TextEditingController(text: '0.00');
  String? _selectedTaxRate;
  String? _selectedCurrency;

  // MOCK DATA - Dropdown seçenekleri
  final List<String> _productTypes = ['Takipli', 'Takipsiz'];
  final List<String> _units = ['#KGM Kilogram', '#ADT Adet', '#LT Litre'];
  final List<String> _categories = ['Kategori 1', 'Kategori 2', 'Kategori 3'];
  final List<String> _criticalStockLevels = ['0', '5', '10', '20', '50'];
  final List<String> _stockQuantities = ['0', '5', '10', '20', '50', '100'];
  final List<String> _taxRates = ['%0 KDV', '%1 KDV', '%10 KDV', '%20 KDV'];
  final List<String> _currencies = ['Türk Lirası', 'USD', 'EUR'];

  @override
  void initState() {
    super.initState();
    // MOCK DATA - Varsayılan değerler
    _selectedProductType = _productTypes[0];
    _selectedUnit = _units[0];
    _selectedCriticalStockLevel = _criticalStockLevels[0];
    _selectedStockQuantity = _stockQuantities[1]; // 5
    _selectedTaxRate = _taxRates[0];
    _selectedCurrency = _currencies[0];
  }

  @override
  void dispose() {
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
                child: _buildTabContent(),
              ),
            ),

            // Kaydet Butonu
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: GestureDetector(
                  onTap: () {
                    // TODO: Ürünü kaydet
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E7D32),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Center(
                      child: Text(
                        'Kaydet',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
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
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Ürünün bulunduğu raf numarası',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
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
              ),
            ),
            items: items.map((item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: const TextStyle(fontSize: 14),
                ),
              );
            }).toList(),
            onChanged: onChanged,
            isDense: true,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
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

