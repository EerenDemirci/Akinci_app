import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:synclist/src/constant/app_dimensions.dart';
import 'package:synclist/src/widgets/app_button.dart';

import '../../../../widgets/app_card.dart';

class RetailPage extends StatefulWidget {
  const RetailPage({super.key});

  @override
  State<RetailPage> createState() => _RetailPageState();
}

class _RetailPageState extends State<RetailPage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'Tümü';

  // Mock data for sales
  final List<Map<String, dynamic>> _salesData = [
    {
      'id': 'EAS-2025-00001',
      'date': '04.09.2025 11:18',
      'customer': 'Kerim Altun',
      'total': '100 ₺',
      'paymentStatus': 'Ödendi',
      'orderStatus': 'Tamamlandı',
      'items': ['Perakende Müşteri (Merkez Şube)'],
    },
    {
      'id': 'EAS-2025-00002',
      'date': '04.09.2025 10:30',
      'customer': 'Ayşe Yılmaz',
      'total': '250 ₺',
      'paymentStatus': 'Bekliyor',
      'orderStatus': 'Hazırlanıyor',
      'items': ['Süt', 'Ekmek', 'Yumurta'],
    },
    {
      'id': 'EAS-2025-00003',
      'date': '04.09.2025 09:15',
      'customer': 'Mehmet Demir',
      'total': '75 ₺',
      'paymentStatus': 'Ödendi',
      'orderStatus': 'Tamamlandı',
      'items': ['Çay', 'Şeker'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredSales = _getFilteredSales();

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: SafeArea(
        child: Column(
          children: [
            // Header Section
            _buildHeader(),

            // Search and Filter Section
            _buildSearchAndFilter(),

            // Sales List
            Expanded(
              child: _buildSalesList(filteredSales),
            ),

            // Bottom Statistics
            _buildBottomStats(filteredSales),
          ],
        ),
      ),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(AppDimensions.paddingL),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Perakende Satışlar',
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: AppDimensions.spacingXS),
                    Text(
                      'Tüm perakende satışlarınızı görüntüleyin, filtreleyin ve yönetin.',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppDimensions.spacingM),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilter() {
    return Container(
      padding: EdgeInsets.all(AppDimensions.paddingL),
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Perakende Satışlar Listesi',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: AppDimensions.spacingM),

          // Search Bar
          Container(
            decoration: BoxDecoration(
              color: AppColors.grey50,
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              border: Border.all(color: AppColors.grey200),
            ),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Satış no, müşteri adı veya kasiyer ara...',
                hintStyle: TextStyle(
                  color: AppColors.textTertiary,
                  fontSize: 14.sp,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: AppColors.textTertiary,
                  size: 20.sp,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingM,
                  vertical: AppDimensions.paddingM,
                ),
              ),
            ),
          ),

          SizedBox(height: AppDimensions.spacingM),

          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterChip('Tümü'),
                SizedBox(width: AppDimensions.spacingS),
                _buildFilterChip('Ödendi'),
                SizedBox(width: AppDimensions.spacingS),
                _buildFilterChip('Bekliyor'),
                SizedBox(width: AppDimensions.spacingS),
                _buildFilterChip('Tamamlandı'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _selectedFilter == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = label),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingM,
          vertical: AppDimensions.paddingS,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.grey300,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppColors.white : AppColors.textSecondary,
            fontSize: 12.sp,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildSalesList(List<Map<String, dynamic>> sales) {
    if (sales.isEmpty) {
      return _buildEmptyState();
    }

    return Container(
      color: AppColors.white,
      child: ListView.separated(
        padding: EdgeInsets.all(AppDimensions.paddingL),
        itemCount: sales.length,
        separatorBuilder: (context, index) => SizedBox(height: AppDimensions.spacingM),
        itemBuilder: (context, index) => _buildSaleCard(sales[index]),
      ),
    );
  }

  Widget _buildSaleCard(Map<String, dynamic> sale) {
    return AppCard(
      padding: EdgeInsets.all(AppDimensions.paddingL),
      backgroundColor: AppColors.white,
      hasShadow: true,
      elevation: AppDimensions.elevationS,
      onTap: () => _showSaleDetails(sale),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  sale['id'],
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              _buildStatusChip(sale['orderStatus']),
            ],
          ),

          SizedBox(height: AppDimensions.spacingS),

          // Date and Customer
          Row(
            children: [
              Icon(
                Icons.access_time,
                size: 16.sp,
                color: AppColors.textTertiary,
              ),
              SizedBox(width: AppDimensions.spacingXS),
              Text(
                sale['date'],
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),

          SizedBox(height: AppDimensions.spacingXS),

          Row(
            children: [
              Icon(
                Icons.person,
                size: 16.sp,
                color: AppColors.textTertiary,
              ),
              SizedBox(width: AppDimensions.spacingXS),
              Expanded(
                child: Text(
                  sale['customer'],
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textTertiary,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: AppDimensions.spacingM),

          // Total and Payment Status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                sale['total'],
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              _buildPaymentStatusChip(sale['paymentStatus']),
            ],
          ),

          SizedBox(height: AppDimensions.spacingM),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: AppButton(
                  backgroundColor: AppColors.white,
                  text: 'Görüntüle',
                  type: AppButtonType.outline,
                  height: 36,
                  fontSize: 12.sp,
                  onPressed: () => context.push("/retail-detail"),
                ),
              ),
              SizedBox(width: AppDimensions.spacingS),
              Expanded(
                child: AppButton(
                  text: 'Fiş Yazdır',
                  type: AppButtonType.primary,
                  height: 36,
                  fontSize: 12.sp,
                  textColor: AppColors.black,
                  backgroundColor: AppColors.primary,
                  onPressed: () => _printReceipt(sale),
                ),
              ),
              SizedBox(width: AppDimensions.spacingS),
              IconButton(
                onPressed: () => _showMoreOptions(sale),
                icon: Icon(
                  Icons.more_vert,
                  color: AppColors.textSecondary,
                  size: 20.sp,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    Color color;
    switch (status) {
      case 'Tamamlandı':
        color = AppColors.success;
        break;
      case 'Hazırlanıyor':
        color = AppColors.warning;
        break;
      case 'İptal':
        color = AppColors.error;
        break;
      default:
        color = AppColors.info;
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingS,
        vertical: AppDimensions.paddingXS,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusS),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 10.sp,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    );
  }

  Widget _buildPaymentStatusChip(String status) {
    Color color = status == 'Ödendi' ? AppColors.success : AppColors.warning;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingS,
        vertical: AppDimensions.paddingXS,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusS),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 10.sp,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.receipt_long,
            size: 64.sp,
            color: AppColors.textTertiary,
          ),
          SizedBox(height: AppDimensions.spacingL),
          Text(
            'Henüz satış kaydı yok',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: AppDimensions.spacingS),
          Text(
            'İlk satışınızı yapmak için "Yeni Satış" butonuna tıklayın',
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.textTertiary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomStats(List<Map<String, dynamic>> sales) {
    final totalSales = sales.length;

    return Container(
      padding: EdgeInsets.all(AppDimensions.paddingL),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Toplam $totalSales kayıttan ${totalSales > 0 ? '1-${totalSales > 10 ? 10 : totalSales}' : '0'} arası gösteriliyor',
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.textTertiary,
              ),
            ),
          ),
          Text(
            'Sayfa 1 / ${((totalSales / 10).ceil()).toString()}',
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton.extended(
      onPressed: () => context.go("/fast-sale"),
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.white,
      icon: const Icon(Icons.add, color: AppColors.black),
      label: Text(
        'Yeni Satış',
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.black,
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _getFilteredSales() {
    var filtered = _salesData.where((sale) {
      // Search filter
      if (_searchController.text.isNotEmpty) {
        final query = _searchController.text.toLowerCase();
        if (!sale['id'].toLowerCase().contains(query) && !sale['customer'].toLowerCase().contains(query)) {
          return false;
        }
      }

      // Status filter
      if (_selectedFilter != 'Tümü') {
        if (_selectedFilter == 'Ödendi' && sale['paymentStatus'] != 'Ödendi') {
          return false;
        }
        if (_selectedFilter == 'Bekliyor' && sale['paymentStatus'] != 'Bekliyor') {
          return false;
        }
        if (_selectedFilter == 'Tamamlandı' && sale['orderStatus'] != 'Tamamlandı') {
          return false;
        }
      }

      return true;
    }).toList();

    return filtered;
  }

  void _showNewSaleDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Yeni Satış'),
        content: const Text('Yeni satış işlemi başlatılacak.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('İptal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              // TODO: Navigate to new sale page
            },
            child: const Text('Başlat'),
          ),
        ],
      ),
    );
  }

  void _showSaleDetails(Map<String, dynamic> sale) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Satış Detayları'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Satış No: ${sale['id']}'),
            Text('Müşteri: ${sale['customer']}'),
            Text('Tarih: ${sale['date']}'),
            Text('Toplam: ${sale['total']}'),
            Text('Durum: ${sale['orderStatus']}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Kapat'),
          ),
        ],
      ),
    );
  }

  void _printReceipt(Map<String, dynamic> sale) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${sale['id']} fiş yazdırılıyor...'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  void _showMoreOptions(Map<String, dynamic> sale) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(AppDimensions.paddingL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('Düzenle'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Edit sale
              },
            ),
            ListTile(
              leading: const Icon(Icons.copy),
              title: const Text('Kopyala'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Copy sale
              },
            ),
            ListTile(
              leading: Icon(Icons.delete, color: AppColors.error),
              title: Text('Sil', style: TextStyle(color: AppColors.error)),
              onTap: () {
                Navigator.pop(context);
                // TODO: Delete sale
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
