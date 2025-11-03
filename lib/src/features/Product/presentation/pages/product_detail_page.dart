import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:fl_chart/fl_chart.dart';

// MOCK DATA - Ürün Detay Veri Modeli
class ProductDetailData {
  final String id;
  final String name;
  final String sku;
  final String? type;
  final String? unit;
  final String? tracked;
  final bool isWeighted;
  final bool isActive;
  final String lastUpdate;
  final String creationDate;

  ProductDetailData({
    required this.id,
    required this.name,
    required this.sku,
    this.type,
    this.unit,
    this.tracked,
    required this.isWeighted,
    required this.isActive,
    required this.lastUpdate,
    required this.creationDate,
  });
}

class ProductDetailPage extends StatefulWidget {
  final String productId;

  const ProductDetailPage({
    super.key,
    required this.productId,
  });

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  late PageController _pageController;
  int _pageIndex = 0;
  bool _isSalesDistribution = true;

  // MOCK DATA - Ürün Detayı
  late ProductDetailData _product;

  // MOCK DATA - KPI Verileri
  final double _profitMargin = 11.1;
  final double _totalSalesAmount = 945.0;
  final int _totalSalesQuantity = 21;
  final int _totalStock = 29;
  final String _lastMovement = '02.11.2025';

  // MOCK DATA - Fiyat Bilgileri
  final double _accountingBuyPrice = 20.00;
  final double _accountingSellPrice = 40.00;
  final double _accountingTaxRate = 0.0;
  final double _retailBuyPrice = 40.00;
  final double _retailSellPrice = 45.00;
  final double _retailTaxRate = 0.0;

  // MOCK DATA - Pie Chart Verileri
  List<PieChartSectionData> _buildSalesDistributionData() {
    return [
      PieChartSectionData(
        value: 100,
        color: const Color(0xFF2E7D32),
        radius: 50,
        borderSide: const BorderSide(color: Colors.white, width: 2),
        title: '100%',
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    ];
  }

  List<PieChartSectionData> _buildStockDistributionData() {
    return [
      PieChartSectionData(
        value: 100,
        color: const Color(0xFF2E7D32),
        radius: 50,
        borderSide: const BorderSide(color: Colors.white, width: 2),
        title: '100%',
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    ];
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    // MOCK DATA - Ürün detayını yükle
    _product = ProductDetailData(
      id: widget.productId,
      name: 'Bulgur',
      sku: '0003',
      type: null,
      unit: null,
      tracked: null,
      isWeighted: true,
      isActive: true,
      lastUpdate: '13.10.2025 21:40',
      creationDate: '21.06.2025 11:26',
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Geri, Düzenle, Ürünü Sil Butonları
              Row(
                children: [
                  Expanded(
                    child: _buildActionButton(
                      icon: Icons.arrow_back,
                      label: 'Geri',
                      onTap: () {
                        // Ürün listesi sayfasına geri dön
                        if (context.canPop()) {
                          context.pop();
                        } else {
                          context.go('/products');
                        }
                      },
                      isPrimary: false,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildActionButton(
                      icon: Icons.edit,
                      label: 'Düzenle',
                      onTap: () {
                        context.go('/edit-product/${widget.productId}');
                      },
                      isPrimary: false,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildActionButton(
                      icon: Icons.delete_outline,
                      label: 'Ürünü Sil',
                      onTap: () {
                        // TODO: Ürün silme dialogu göster
                      },
                      isPrimary: true,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Ürün Bilgileri Kartı (Swipeable)
              Container(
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
                  children: [
                    SizedBox(
                      height: 380,
                      child: PageView(
                        controller: _pageController,
                        onPageChanged: (index) {
                          setState(() {
                            _pageIndex = index;
                          });
                        },
                        children: [
                          _buildProductInfoCard(),
                          _buildPriceInfoCard(),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Pagination dots
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildDot(0),
                        const SizedBox(width: 6),
                        _buildDot(1),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // KPI Kartları
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.35,
                children: [
                  _buildKPICard(
                    icon: Icons.trending_down,
                    value: '%${_profitMargin.toStringAsFixed(1)}',
                    title: 'Kar Marjı',
                    badgeText: 'Düşük Performans',
                    badgeColor: Colors.red,
                    badgeIcon: Icons.arrow_downward,
                  ),
                  _buildKPICard(
                    icon: Icons.shopping_cart,
                    value: '₺${_totalSalesAmount.toStringAsFixed(0)}',
                    title: 'Toplam Satış Tutarı',
                    background: const Color(0xFF2E7D32),
                    iconBg: Colors.white,
                  ),
                  _buildKPICard(
                    icon: Icons.public,
                    value: '$_totalSalesQuantity',
                    title: 'Toplam Satış Miktarı',
                  ),
                  _buildKPICard(
                    icon: Icons.inventory_2,
                    value: '$_totalStock',
                    title: 'Toplam Stok',
                    footer: 'Son Hareket: $_lastMovement',
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Satış/Stok Dağılımı
              _buildDistributionSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required bool isPrimary,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isPrimary ? const Color(0xFF2E7D32) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isPrimary ? const Color(0xFF2E7D32) : Colors.grey[300]!,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: isPrimary ? Colors.white : const Color(0xFF2E7D32),
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isPrimary ? Colors.white : const Color(0xFF2E7D32),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductInfoCard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Ürün Bilgileri',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          // Ürün Adı - SKU
          Row(
            children: [
              Expanded(
                child: _buildInfoRow('Ürün Adı', _product.name),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildInfoRow('SKU', _product.sku),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Ürün Türü - Birim
          Row(
            children: [
              Expanded(
                child: _buildInfoRow('Ürün Türü', _product.type ?? '-'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildInfoRow('Birim', _product.unit ?? '-'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Takipli - Tartılabilir Ürün
          Row(
            children: [
              Expanded(
                child: _buildInfoRow('Takipli', _product.tracked ?? '-'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildInfoRow(
                  'Tartılabilir Ürün',
                  _product.isWeighted ? 'Evet' : 'Hayır',
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Durum
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Durum',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: _product.isActive
                            ? const Color(0xFF2E7D32).withOpacity(0.1)
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        _product.isActive ? 'Aktif' : 'Pasif',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: _product.isActive
                              ? const Color(0xFF2E7D32)
                              : Colors.grey[700],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Son güncelleme - Oluşturma Tarihi
          Row(
            children: [
              Expanded(
                child: _buildInfoRow('Son güncelleme', _product.lastUpdate),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildInfoRow('Oluşturma Tarihi', _product.creationDate),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPriceInfoCard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Fiyat Bilgileri',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          
          // Muhasebe Fiyatları
          const Text(
            'Muhasebe Fiyatları',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          
          // Alış Fiyatı (Net) - Satış Fiyatı (Net) - KDV Oranı
          Row(
            children: [
              Expanded(
                child: _buildInfoRow(
                  'Alış Fiyatı (Net)',
                  '${_accountingBuyPrice.toStringAsFixed(2)}₺',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildInfoRow(
                  'Satış Fiyatı (Net)',
                  '${_accountingSellPrice.toStringAsFixed(2)}₺',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildInfoRow(
                  'KDV Oranı',
                  '%${_accountingTaxRate.toStringAsFixed(0)}',
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 6),
          
          // Brüt Fiyatlar (Pill şeklinde)
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  'Brüt Alış Fiyatı: ${(_accountingBuyPrice * (1 + _accountingTaxRate / 100)).toStringAsFixed(2)}₺',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  'Brüt Satış Fiyatı: ${(_accountingSellPrice * (1 + _accountingTaxRate / 100)).toStringAsFixed(2)}₺',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
          
          const Divider(height: 24),
          
          // Perakende Fiyatları
          const Text(
            'Perakende Fiyatları',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          
          // Alış Fiyatı (Net) - Satış Fiyatı (Net) - KDV Oranı
          Row(
            children: [
              Expanded(
                child: _buildInfoRow(
                  'Alış Fiyatı (Net)',
                  '${_retailBuyPrice.toStringAsFixed(2)}₺',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildInfoRow(
                  'Satış Fiyatı (Net)',
                  '${_retailSellPrice.toStringAsFixed(2)}₺',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildInfoRow(
                  'KDV Oranı',
                  '%${_retailTaxRate.toStringAsFixed(0)}',
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 6),
          
          // Brüt Fiyatlar (Pill şeklinde)
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  'Brüt Alış Fiyatı: ${(_retailBuyPrice * (1 + _retailTaxRate / 100)).toStringAsFixed(2)}₺',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  'Brüt Satış Fiyatı: ${(_retailSellPrice * (1 + _retailTaxRate / 100)).toStringAsFixed(2)}₺',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildDot(int index) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _pageIndex == index
            ? const Color(0xFF2E7D32)
            : Colors.grey[300],
      ),
    );
  }

  Widget _buildKPICard({
    required IconData icon,
    required String value,
    required String title,
    Color background = Colors.white,
    Color? iconBg,
    String? badgeText,
    Color badgeColor = const Color(0xFF2E7D32),
    IconData? badgeIcon,
    String? footer,
  }) {
    final bool filled = background != Colors.white;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: background,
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconBg ??
                      (filled
                          ? Colors.white
                          : const Color(0xFF2E7D32).withOpacity(0.1)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: filled ? Colors.black87 : const Color(0xFF2E7D32),
                  size: 20,
                ),
              ),
              const Spacer(),
              if (footer != null)
                Flexible(
                  child: Text(
                    footer,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 9,
                      color: Colors.grey[600],
                    ),
                  ),
                )
              else if (badgeText != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: badgeColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        badgeIcon ?? Icons.arrow_upward,
                        size: 10,
                        color: badgeColor,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        badgeText,
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                          color: badgeColor,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: filled ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: filled ? Colors.white.withOpacity(0.87) : Colors.grey[700],
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDistributionSection() {
    return Container(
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
          // Segmented Switch
          Container(
            height: 36,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(24),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final segmentWidth = constraints.maxWidth / 2;
                return Stack(
                  children: [
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 220),
                      left: _isSalesDistribution ? 0 : segmentWidth,
                      top: 0,
                      child: Container(
                        width: segmentWidth,
                        height: 36,
                        decoration: BoxDecoration(
                          color: const Color(0xFF2E7D32),
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              if (!_isSalesDistribution) {
                                setState(() {
                                  _isSalesDistribution = true;
                                });
                              }
                            },
                            child: Center(
                              child: Text(
                                'Satış Dağılımı',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: _isSalesDistribution
                                      ? Colors.white
                                      : Colors.grey[700],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              if (_isSalesDistribution) {
                                setState(() {
                                  _isSalesDistribution = false;
                                });
                              }
                            },
                            child: Center(
                              child: Text(
                                'Stok Dağılımı',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: _isSalesDistribution
                                      ? Colors.grey[700]
                                      : Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              _isSalesDistribution
                  ? 'Şubelerin satış performansı karşılaştırması'
                  : 'Şubelerin stok dağılımı karşılaştırması',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 16),
          // Pie Chart
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                // Pie Chart
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    height: 200,
                    child: PieChart(
                      PieChartData(
                        sections: _isSalesDistribution
                            ? _buildSalesDistributionData()
                            : _buildStockDistributionData(),
                        centerSpaceRadius: 40,
                        sectionsSpace: 2,
                        startDegreeOffset: -90,
                        borderData: FlBorderData(show: false),
                        pieTouchData: PieTouchData(enabled: false),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // Legend
                Expanded(
                  flex: 1,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              color: Color(0xFF2E7D32),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Merkez Şube',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

