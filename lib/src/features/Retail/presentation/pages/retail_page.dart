import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:synclist/src/constant/app_dimensions.dart';
import 'package:synclist/src/widgets/app_button.dart';
import '../../data/models/list_retail_sales_model.dart';
import '../../data/repositories/retail_repository.dart';
import '../bloc/retail_bloc.dart';
import '../../../../widgets/app_card.dart';

class RetailPage extends StatefulWidget {
  const RetailPage({super.key});

  @override
  State<RetailPage> createState() => _RetailPageState();
}

class RetailPageWrapper extends StatelessWidget {
  const RetailPageWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RetailBloc(retailRepository: RetailRepository())..add(const LoadRetailSalesEvent()),
      child: const RetailPage(),
    );
  }
}

class _RetailPageState extends State<RetailPage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'Tümü';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    // Debounce search to avoid too many API calls
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        _loadRetailSales();
      }
    });
  }

  void _loadRetailSales() {
    List<String>? filters;
    if (_selectedFilter != 'Tümü') {
      filters = [_selectedFilter];
    }

    context.read<RetailBloc>().add(LoadRetailSalesEvent(
          search: _searchController.text.trim(),
          filters: filters,
          page: 1,
          perPage: 20,
        ));
  }

  @override
  Widget build(BuildContext context) {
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
              child: BlocBuilder<RetailBloc, RetailState>(
                builder: (context, state) {
                  if (state is RetailLoading) {
                    return _buildLoadingState();
                  } else if (state is RetailLoaded) {
                    return _buildSalesList(state.sales);
                  } else if (state is RetailError) {
                    return _buildErrorState(state.message);
                  }
                  return _buildEmptyState();
                },
              ),
            ),

            // Bottom Statistics
            BlocBuilder<RetailBloc, RetailState>(
              builder: (context, state) {
                if (state is RetailLoaded) {
                  return _buildBottomStats(state);
                }
                return const SizedBox.shrink();
              },
            ),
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
      onTap: () {
        setState(() => _selectedFilter = label);
        _loadRetailSales();
      },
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

  Widget _buildSalesList(List<ListRetailSalesModel> sales) {
    if (sales.isEmpty) {
      return _buildEmptyState();
    }

    return Container(
      color: AppColors.white,
      child: RefreshIndicator(
        onRefresh: () async {
          context.read<RetailBloc>().add(RefreshRetailSalesEvent(
                search: _searchController.text.trim(),
                filters: _selectedFilter != 'Tümü' ? [_selectedFilter] : null,
              ));
        },
        child: ListView.separated(
          padding: EdgeInsets.all(AppDimensions.paddingL),
          itemCount: sales.length,
          separatorBuilder: (context, index) => SizedBox(height: AppDimensions.spacingM),
          itemBuilder: (context, index) => _buildSaleCard(sales[index]),
        ),
      ),
    );
  }

  Widget _buildSaleCard(ListRetailSalesModel sale) {
    final formattedDate =
        '${sale.saleDate.day.toString().padLeft(2, '0')}.${sale.saleDate.month.toString().padLeft(2, '0')}.${sale.saleDate.year} ${sale.saleDate.hour.toString().padLeft(2, '0')}:${sale.saleDate.minute.toString().padLeft(2, '0')}';
    final customerName = sale.customer.fullName;
    final totalAmount = '${sale.totalAmount} ${sale.currency}';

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
                  sale.saleNumber,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              _buildStatusChip(sale.status),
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
                formattedDate,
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
                  customerName,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textTertiary,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: AppDimensions.spacingXS),

          // Cashier Info
          Row(
            children: [
              Icon(
                Icons.badge,
                size: 16.sp,
                color: AppColors.textTertiary,
              ),
              SizedBox(width: AppDimensions.spacingXS),
              Expanded(
                child: Text(
                  'Kasiyer: ${sale.user.name}',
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
                totalAmount,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              _buildPaymentStatusChip(sale.paymentStatus),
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
                  onPressed: () => context.push("/retail-detail/${sale.id}"),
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
    final hasSearch = _searchController.text.trim().isNotEmpty;
    final hasFilter = _selectedFilter != 'Tümü';

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            hasSearch || hasFilter ? Icons.search_off : Icons.receipt_long,
            size: 64.sp,
            color: AppColors.textTertiary,
          ),
          SizedBox(height: AppDimensions.spacingL),
          Text(
            hasSearch || hasFilter ? 'Arama sonucu bulunamadı' : 'Henüz satış kaydı yok',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: AppDimensions.spacingS),
          Text(
            hasSearch || hasFilter
                ? 'Aradığınız kriterlere uygun satış bulunamadı. Arama terimini değiştirmeyi veya filtreleri temizlemeyi deneyin.'
                : 'İlk satışınızı yapmak için "Yeni Satış" butonuna tıklayın',
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.textTertiary,
            ),
            textAlign: TextAlign.center,
          ),
          if (hasSearch || hasFilter) ...[
            SizedBox(height: AppDimensions.spacingL),
            AppButton(
              text: 'Filtreleri Temizle',
              type: AppButtonType.outline,
              onPressed: () {
                _searchController.clear();
                setState(() => _selectedFilter = 'Tümü');
                _loadRetailSales();
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64.sp,
            color: AppColors.error,
          ),
          SizedBox(height: AppDimensions.spacingL),
          Text(
            'Hata',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: AppDimensions.spacingS),
          Text(
            message,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.textTertiary,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppDimensions.spacingL),
          AppButton(
            text: 'Tekrar Dene',
            type: AppButtonType.primary,
            onPressed: _loadRetailSales,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomStats(RetailLoaded state) {
    final totalSales = state.totalItems;
    final currentPage = state.currentPage;
    final totalPages = state.totalPages;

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
              'Toplam $totalSales kayıt gösteriliyor',
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.textTertiary,
              ),
            ),
          ),
          Text(
            'Sayfa $currentPage / $totalPages',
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

  void _showSaleDetails(ListRetailSalesModel sale) {
    final formattedDate =
        '${sale.saleDate.day.toString().padLeft(2, '0')}.${sale.saleDate.month.toString().padLeft(2, '0')}.${sale.saleDate.year} ${sale.saleDate.hour.toString().padLeft(2, '0')}:${sale.saleDate.minute.toString().padLeft(2, '0')}';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Satış Detayları'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Satış No: ${sale.saleNumber}'),
            Text('Müşteri: ${sale.customer.fullName}'),
            Text('Tarih: $formattedDate'),
            Text('Ara Toplam: ${sale.subtotalAmount} ${sale.currency}'),
            Text('İndirim: ${sale.discountAmount} ${sale.currency}'),
            Text('Vergi: ${sale.taxAmount} ${sale.currency}'),
            Text('Toplam: ${sale.totalAmount} ${sale.currency}'),
            Text('Ödeme Durumu: ${sale.paymentStatus}'),
            Text('Durum: ${sale.status}'),
            Text('Kasiyer: ${sale.user.name}'),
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

  void _printReceipt(ListRetailSalesModel sale) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${sale.saleNumber} fiş yazdırılıyor...'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  void _showMoreOptions(ListRetailSalesModel sale) {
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
