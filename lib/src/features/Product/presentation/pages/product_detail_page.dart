import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:synclist/src/features/FastSale/data/models/list_products_model.dart';
import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/widgets/app_dialog.dart';
import 'package:intl/intl.dart';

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

  final FastSaleRepository _repository = FastSaleRepository();
  ListProductsModel? _product;
  bool _isLoading = true;
  String? _errorMessage;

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
          fontFamily: 'Inter',
          letterSpacing: -0.2,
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
          fontFamily: 'Inter',
          letterSpacing: -0.2,
        ),
      ),
    ];
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _loadProductDetail();
  }

  Future<void> _loadProductDetail() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final productId = int.tryParse(widget.productId);
      if (productId == null) {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Geçersiz ürün ID';
        });
        return;
      }

      final result = await _repository.getProductDetail(productId);

      if (result?.success == true && result?.data != null) {
        setState(() {
          _product = result!.data;
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = result?.message ?? 'Ürün detayı yüklenemedi';
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Ürün detayı yüklenirken hata oluştu: $e';
      });
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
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

    if (_errorMessage != null || _product == null) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  _errorMessage ?? 'Ürün bulunamadı',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF616161),
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                  textAlign: TextAlign.center,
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
                        context.push('/edit-product/${widget.productId}');
                      },
                      isPrimary: true,
                      isDelete: false,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildActionButton(
                      icon: Icons.delete_outline,
                      label: 'Ürünü Sil',
                      onTap: () {
                        _showDeleteProductDialog();
                      },
                      isPrimary: true,
                      isDelete: true,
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
                    value: '%0.0',
                    title: 'Kar Marjı',
                    badgeText: 'Hesaplanamadı',
                    badgeColor: Colors.grey,
                    badgeIcon: Icons.help_outline,
                  ),
                  _buildKPICard(
                    icon: Icons.shopping_cart,
                    value: '₺0',
                    title: 'Toplam Satış Tutarı',
                    background: const Color(0xFF2E7D32),
                    iconBg: Colors.white,
                  ),
                  _buildKPICard(
                    icon: Icons.public,
                    value: '0',
                    title: 'Toplam Satış Miktarı',
                  ),
                  _buildKPICard(
                    icon: Icons.inventory_2,
                    value: '${_product?.stockQuantity ?? 0}',
                    title: 'Toplam Stok',
                    footer: _product?.updatedAt != null
                        ? 'Son Güncelleme: ${DateFormat('dd.MM.yyyy').format(_product!.updatedAt!)}'
                        : null,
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
    bool isDelete = false,
  }) {
    final backgroundColor = isDelete
        ? Colors.red
        : (isPrimary ? const Color(0xFF2E7D32) : Colors.white);
    final borderColor = isDelete
        ? Colors.red
        : (isPrimary ? const Color(0xFF2E7D32) : Colors.grey[300]!);
    final textColor = isDelete
        ? Colors.white
        : (isPrimary ? Colors.white : const Color(0xFF2E7D32));
    final iconColor = isDelete
        ? Colors.white
        : (isPrimary ? Colors.white : const Color(0xFF2E7D32));

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: borderColor,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: iconColor,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: textColor,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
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
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 16),
          // İki kolonlu layout
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Sol kolon
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoRow('Ürün Adı', _product?.name ?? '-'),
                    const SizedBox(height: 16),
                    // Barkod
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Barkod',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _product?.barcode ?? '-',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                        if (_product?.barcode != null &&
                            _product!.barcode!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: ElevatedButton.icon(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Barkod yazdırma özelliği yakında eklenecek',
                                      style: TextStyle(
                                          fontFamily: 'Inter',
                                          letterSpacing: -0.2,
                                      )),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.print, size: 16),
                              label: const Text('Barkod Yazdır',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    letterSpacing: -0.2,
                                  )),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2E7D32),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                textStyle: const TextStyle(
                                  fontFamily: 'Inter',
                                  letterSpacing: -0.2,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildInfoRow('Birim', _product?.unitCode?.label ?? '-'),
                    const SizedBox(height: 16),
                    // Tartılabilir Ürün
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tartılabilir Ürün',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            _product?.isWeighted == true ? 'Evet' : 'Hayır',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                              fontFamily: 'Inter',
                              letterSpacing: -0.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildInfoRow(
                      'Oluşturulma Tarihi',
                      _product?.createdAt != null
                          ? DateFormat('dd MMMM yyyy HH:mm', 'tr_TR').format(_product!.createdAt!)
                          : '-',
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 24),
              // Sağ kolon
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInfoRow('SKU', _product?.sku ?? '-'),
                    const SizedBox(height: 16),
                    _buildInfoRow('Ürün Türü', _product?.type?.label ?? '-'),
                    const SizedBox(height: 16),
                    // Durum
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Durum',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: _product?.isActive == true
                                ? const Color(0xFF2E7D32).withOpacity(0.1)
                                : Colors.grey[200],
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            _product?.isActive == true ? 'Aktif' : 'Pasif',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: _product?.isActive == true
                                  ? const Color(0xFF2E7D32)
                                  : Colors.grey[700],
                              fontFamily: 'Inter',
                              letterSpacing: -0.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildInfoRow('Kategoriler', 'Kategori yok'),
                    const SizedBox(height: 16),
                    _buildInfoRow(
                      'Son Güncelleme',
                      _product?.updatedAt != null
                          ? DateFormat('dd MMMM yyyy HH:mm', 'tr_TR').format(_product!.updatedAt!)
                          : '-',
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
              fontFamily: 'Inter',
              letterSpacing: -0.2,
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
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 6),

          // Alış Fiyatı (Net) - Satış Fiyatı (Net) - KDV Oranı
          Row(
            children: [
              Expanded(
                child: _buildInfoRow(
                  'Alış Fiyatı (Net)',
                  '${((_product?.accountBuyingPrice ?? 0)).toStringAsFixed(2)} ${_product?.accountCurrency?.symbol ?? '₺'}',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildInfoRow(
                  'Satış Fiyatı (Net)',
                  '${((_product?.accountSellingPrice ?? 0)).toStringAsFixed(2)} ${_product?.accountCurrency?.symbol ?? '₺'}',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildInfoRow(
                  'KDV Oranı',
                  '%${_product?.accountTaxRate?.percentage ?? 0}',
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          // Brüt Fiyatlar (Pill şeklinde)
          if (_product != null)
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
                    'Brüt Alış Fiyatı: ${((_product!.accountBuyingPrice ?? 0) * (1 + (_product!.accountTaxRate?.percentage ?? 0) / 100)).toStringAsFixed(2)} ${_product!.accountCurrency?.symbol ?? '₺'}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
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
                    'Brüt Satış Fiyatı: ${((_product!.accountSellingPrice ?? 0) * (1 + (_product!.accountTaxRate?.percentage ?? 0) / 100)).toStringAsFixed(2)} ${_product!.accountCurrency?.symbol ?? '₺'}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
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
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 6),

          // Alış Fiyatı (Net) - Satış Fiyatı (Net) - KDV Oranı
          Row(
            children: [
              Expanded(
                child: _buildInfoRow(
                  'Alış Fiyatı (Net)',
                  '${((_product?.retailBuyingPrice ?? 0)).toStringAsFixed(2)} ${_product?.retailCurrency?.symbol ?? '₺'}',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildInfoRow(
                  'Satış Fiyatı (Net)',
                  '${((_product?.retailSellingPrice ?? 0)).toStringAsFixed(2)} ${_product?.retailCurrency?.symbol ?? '₺'}',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildInfoRow(
                  'KDV Oranı',
                  '%${_product?.retailTaxRate?.percentage ?? 0}',
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          // Brüt Fiyatlar (Pill şeklinde)
          if (_product != null)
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
                    'Brüt Alış Fiyatı: ${((_product!.retailBuyingPrice ?? 0) * (1 + (_product!.retailTaxRate?.percentage ?? 0) / 100)).toStringAsFixed(2)} ${_product!.retailCurrency?.symbol ?? '₺'}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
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
                    'Brüt Satış Fiyatı: ${((_product!.retailSellingPrice ?? 0) * (1 + (_product!.retailTaxRate?.percentage ?? 0) / 100)).toStringAsFixed(2)} ${_product!.retailCurrency?.symbol ?? '₺'}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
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
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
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
      padding: const EdgeInsets.all(12),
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
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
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
                  size: 18,
                ),
              ),
              const Spacer(),
              if (footer != null)
                Flexible(
                  child: Text(
                    footer,
                    textAlign: TextAlign.right,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 8,
                      color: Colors.grey[600],
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                )
              else if (badgeText != null)
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      color: badgeColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          badgeIcon ?? Icons.arrow_upward,
                          size: 9,
                          color: badgeColor,
                        ),
                        const SizedBox(width: 3),
                        Flexible(
                          child: Text(
                            badgeText,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.w600,
                              color: badgeColor,
                              fontFamily: 'Inter',
                              letterSpacing: -0.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Flexible(
            child: Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: filled ? Colors.white : Colors.black87,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Flexible(
            child: Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                color: filled ? Colors.white.withOpacity(0.87) : Colors.grey[700],
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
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
                                  fontFamily: 'Inter',
                                  letterSpacing: -0.2,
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
                                  fontFamily: 'Inter',
                                  letterSpacing: -0.2,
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
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF757575),
                fontWeight: FontWeight.w500,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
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
                              fontFamily: 'Inter',
                              letterSpacing: -0.2,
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
          SizedBox(height: 50),
        ],
      ),
    );
  }

  Future<void> _showDeleteProductDialog() async {
    final confirmed = await AppDialog.showConfirm(
      context: context,
      title: 'Ürünü Sil',
      message: 'Bu ürünü silmek istediğinizden emin misiniz? Bu işlem geri alınamaz.',
      confirmLabel: 'Sil',
      cancelLabel: 'İptal',
      icon: Icons.delete_outline,
      iconColor: Colors.red,
    );

    if (confirmed == true && mounted) {
      await _deleteProduct();
    }
  }

  Future<void> _deleteProduct() async {
    BuildContext? dialogContext;

    try {
      final productId = int.tryParse(widget.productId);
      if (productId == null) {
        await AppDialog.showError(
          context: context,
          title: 'Hata',
          message: 'Geçersiz ürün ID',
          confirmLabel: 'Tamam',
        );
        return;
      }

      // Loading göster
      if (mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (dialogBuildContext) {
            dialogContext = dialogBuildContext;
            return WillPopScope(
              onWillPop: () async => false,
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            );
          },
        );
      }

      // API çağrısı yap
      final result = await _repository.deleteProduct(productId);

      // Loading dialog'u güvenli şekilde kapat
      if (mounted && dialogContext != null) {
        try {
          if (Navigator.of(dialogContext!, rootNavigator: true).canPop()) {
            Navigator.of(dialogContext!, rootNavigator: true).pop();
          }
        } catch (e) {
          print('Dialog kapatma hatası: $e');
        }
      }

      if (mounted) {
        if (result?.success == true) {
          // Başarı mesajı göster
          await AppDialog.showSuccess(
            context: context,
            title: 'Başarılı',
            message: 'Ürün başarıyla silindi',
            confirmLabel: 'Tamam',
          );
          // Geri dön
          if (mounted) {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/products');
            }
          }
        } else {
          // Hata mesajını göster
          final errorMessage = result?.message ?? 'Ürün silinirken bir hata oluştu';
          await AppDialog.showError(
            context: context,
            title: 'Hata',
            message: errorMessage,
            confirmLabel: 'Tamam',
          );
        }
      }
    } catch (e) {
      // Loading dialog'u güvenli şekilde kapat
      if (mounted && dialogContext != null) {
        try {
          if (Navigator.of(dialogContext!, rootNavigator: true).canPop()) {
            Navigator.of(dialogContext!, rootNavigator: true).pop();
          }
        } catch (e2) {
          print('Dialog kapatma hatası: $e2');
        }
      }

      if (mounted) {
        await AppDialog.showError(
          context: context,
          title: 'Hata',
          message: 'Bir hata oluştu: ${e.toString()}',
          confirmLabel: 'Tamam',
        );
      }
    }
  }
}
