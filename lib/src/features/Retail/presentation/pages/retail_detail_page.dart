import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:synclist/src/constant/app_dimensions.dart';
import 'package:synclist/src/widgets/app_button.dart';
import 'package:synclist/src/widgets/app_card.dart';
import '../../data/models/retail_sales_detail_model.dart';
import '../../data/repositories/retail_repository.dart';
import '../bloc/retail_detail_bloc.dart';

class RetailDetailPageWrapper extends StatelessWidget {
  final int saleId;

  const RetailDetailPageWrapper({super.key, required this.saleId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          RetailDetailBloc(retailRepository: RetailRepository())..add(LoadRetailDetailEvent(saleId: saleId)),
      child: RetailDetailPage(saleId: saleId),
    );
  }
}

class RetailDetailPage extends StatefulWidget {
  final int saleId;

  const RetailDetailPage({super.key, required this.saleId});

  @override
  State<RetailDetailPage> createState() => _RetailDetailPageState();
}

class _RetailDetailPageState extends State<RetailDetailPage> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  bool _showDetails = false;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.elasticOut));

    // Start animations
    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: BlocBuilder<RetailDetailBloc, RetailDetailState>(
        builder: (context, state) {
          if (state is RetailDetailLoading) {
            return _buildLoadingState();
          } else if (state is RetailDetailError) {
            return _buildErrorState(state.message);
          } else if (state is RetailDetailLoaded) {
            return _buildDetailContent(state.saleDetail);
          }
          return _buildLoadingState();
        },
      ),
    );
  }

  Widget _buildDetailContent(RetailSalesDetailModel saleDetail) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(saleDetail),
          SliverToBoxAdapter(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Column(
                  children: [
                    _buildHeroSection(saleDetail),
                    _buildQuickStats(saleDetail),
                    _buildProductsList(saleDetail),
                    _buildPaymentInfo(saleDetail),
                    SizedBox(height: 100.h), // Space for FAB
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: _buildFloatingActions(saleDetail),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildLoadingState() {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hata'),
        backgroundColor: AppColors.primary,
      ),
      body: Center(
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
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
            SizedBox(height: AppDimensions.spacingS),
            Text(
              message,
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColors.textTertiary,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppDimensions.spacingL),
            AppButton(
              text: 'Tekrar Dene',
              type: AppButtonType.primary,
              onPressed: () {
                context.read<RetailDetailBloc>().add(
                      LoadRetailDetailEvent(saleId: widget.saleId),
                    );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(RetailSalesDetailModel saleDetail) {
    final formattedDate =
        '${saleDetail.saleDate.day.toString().padLeft(2, '0')}.${saleDetail.saleDate.month.toString().padLeft(2, '0')}.${saleDetail.saleDate.year} ${saleDetail.saleDate.hour.toString().padLeft(2, '0')}:${saleDetail.saleDate.minute.toString().padLeft(2, '0')}';

    return SliverAppBar(
      expandedHeight: 120.h,
      floating: false,
      pinned: true,
      elevation: 0,
      backgroundColor: AppColors.primary,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primary,
                AppColors.primaryLight2,
                AppColors.primaryLight,
              ],
            ),
          ),
        ),
        title: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              saleDetail.saleNumber,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
            Text(
              formattedDate,
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.black.withOpacity(0.8),
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ],
        ),
        titlePadding: EdgeInsets.only(left: 16.w, bottom: 16.h),
      ),
      leading: IconButton(
        icon: Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: AppColors.black.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Icon(
            Icons.arrow_back_ios,
            color: AppColors.black,
            size: 18.sp,
          ),
        ),
        onPressed: () => context.pop(),
      ),
      actions: [
        SizedBox(width: 8.w),
      ],
    );
  }

  Widget _buildHeroSection(RetailSalesDetailModel saleDetail) {
    return Container(
      margin: EdgeInsets.all(AppDimensions.paddingL),
      child: AppCard(
        backgroundColor: AppColors.white,
        elevation: AppDimensions.elevationM,
        borderRadius: BorderRadius.circular(24.r),
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            // Customer Avatar & Info
            Row(
              children: [
                Container(
                  width: 60.w,
                  height: 60.w,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.primaryLight, AppColors.primary],
                    ),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Center(
                    child: Text(
                      saleDetail.customer.fullName[0].toUpperCase(),
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        saleDetail.customer.fullName,
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        'Perakende Müşteri • ${saleDetail.user.name}',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.textSecondary,
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                        ),
                      ),
                    ],
                  ),
                ),
                _buildStatusBadge(saleDetail),
              ],
            ),

            SizedBox(height: 24.h),

            // Total Amount Display
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary.withOpacity(0.1),
                    AppColors.primaryLight2.withOpacity(0.1),
                  ],
                ),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Column(
                children: [
                  Text(
                    'Toplam Tutar',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.textSecondary,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    '${saleDetail.totalAmount} ${saleDetail.currency}',
                    style: TextStyle(
                      fontSize: 32.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                  Text(
                    'Ödeme tamamlandı',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.success,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(RetailSalesDetailModel saleDetail) {
    Color badgeColor;
    String badgeText;
    IconData badgeIcon;

    if (saleDetail.paymentStatus.toLowerCase().contains('ödendi') ||
        saleDetail.paymentStatus.toLowerCase().contains('paid')) {
      badgeColor = AppColors.success;
      badgeText = 'Ödendi';
      badgeIcon = Icons.check_circle;
    } else if (saleDetail.paymentStatus.toLowerCase().contains('bekliyor') ||
        saleDetail.paymentStatus.toLowerCase().contains('pending')) {
      badgeColor = AppColors.warning;
      badgeText = 'Bekliyor';
      badgeIcon = Icons.access_time;
    } else {
      badgeColor = AppColors.error;
      badgeText = 'İptal';
      badgeIcon = Icons.cancel;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: badgeColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: badgeColor.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            badgeIcon,
            size: 16.sp,
            color: badgeColor,
          ),
          SizedBox(width: 4.w),
          Text(
            badgeText,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: badgeColor,
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats(RetailSalesDetailModel saleDetail) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppDimensions.paddingL),
      child: Row(
        children: [
          Expanded(child: _buildStatCard('Ürün Sayısı', '${saleDetail.items.length}', Icons.shopping_bag_outlined)),
          SizedBox(width: 12.w),
          Expanded(
              child: _buildStatCard(
                  'Ara Toplam', '${saleDetail.subtotalAmount} ${saleDetail.currency}', Icons.calculate_outlined)),
          SizedBox(width: 12.w),
          Expanded(
              child: _buildStatCard('KDV', '${saleDetail.taxAmount} ${saleDetail.currency}', Icons.receipt_outlined)),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return AppCard(
      backgroundColor: AppColors.white,
      elevation: AppDimensions.elevationS,
      borderRadius: BorderRadius.circular(16.r),
      padding: EdgeInsets.all(16.w),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              icon,
              size: 20.sp,
              color: AppColors.primary,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            value,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: 11.sp,
              color: AppColors.textSecondary,
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildProductsList(RetailSalesDetailModel saleDetail) {
    return Container(
      margin: EdgeInsets.all(AppDimensions.paddingL),
      child: AppCard(
        backgroundColor: AppColors.white,
        elevation: AppDimensions.elevationS,
        borderRadius: BorderRadius.circular(20.r),
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Satış Kalemleri',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
                GestureDetector(
                  onTap: () => setState(() => _showDetails = !_showDetails),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _showDetails ? 'Gizle' : 'Detay',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Icon(
                          _showDetails ? Icons.expand_less : Icons.expand_more,
                          size: 16.sp,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            ...saleDetail.items.asMap().entries.map((entry) {
              int index = entry.key;
              Item item = entry.value;
              return _buildProductItem(item, index);
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildProductItem(Item itemData, int index) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300 + (index * 100)),
      margin: EdgeInsets.only(bottom: 16.h),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.grey50,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.grey200),
        ),
        child: Column(
          children: [
            Row(
              children: [
                // Product Image/Icon
                Container(
                  width: 50.w,
                  height: 50.w,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.primaryLight2, AppColors.primary],
                    ),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Center(
                    child: Text(
                      '📦', // Default icon since API doesn't provide image
                      style: TextStyle(fontSize: 24.sp, fontFamily: 'Inter', letterSpacing: -0.2),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),

                // Product Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        itemData.productName,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      if (_showDetails) ...[
                        Text(
                          itemData.product.name,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.textSecondary,
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: AppColors.info.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Text(
                            'Ürün',
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: AppColors.info,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Inter',
                              letterSpacing: -0.2,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                // Price & Quantity
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${itemData.totalItemPrice} TL',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        '${itemData.quantity}x',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (_showDetails) ...[
              SizedBox(height: 12.h),
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildDetailItem('Birim Fiyat', '${itemData.unitPrice} TL'),
                    _buildDetailItem('İndirim', '${itemData.totalDiscount} TL'),
                    _buildDetailItem('KDV', '${itemData.taxAmount} TL'),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 10.sp,
            color: AppColors.textSecondary,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentInfo(RetailSalesDetailModel saleDetail) {
    return Container(
      margin: EdgeInsets.all(AppDimensions.paddingL),
      child: AppCard(
        backgroundColor: AppColors.white,
        elevation: AppDimensions.elevationS,
        borderRadius: BorderRadius.circular(20.r),
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ödeme Bilgileri',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
            SizedBox(height: 16.h),
            _buildPaymentRow('Ödeme Yöntemi', 'Nakit', Icons.payment),
            _buildPaymentRow(
                'Ödeme Tarihi',
                '${saleDetail.saleDate.day.toString().padLeft(2, '0')}.${saleDetail.saleDate.month.toString().padLeft(2, '0')}.${saleDetail.saleDate.year}',
                Icons.schedule),
            _buildPaymentRow('Kasiyer', saleDetail.user.name, Icons.person),
            SizedBox(height: 16.h),
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.success.withOpacity(0.1),
                    AppColors.success.withOpacity(0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    color: AppColors.success,
                    size: 24.sp,
                  ),
                  SizedBox(width: 12.w),
                  Text(
                    'Ödeme tamamlandı',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.success,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentRow(String label, String value, IconData icon) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              icon,
              size: 16.sp,
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textSecondary,
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingActions(RetailSalesDetailModel saleDetail) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [],
    );
  }

  void _printReceipt() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.print, color: AppColors.white),
            SizedBox(width: 12.w),
            Text(
              'Fiş yazdırılıyor...',
              style: TextStyle(
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      ),
    );
  }

  void _shareReceipt(RetailSalesDetailModel saleDetail) {
    // Share functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.share, color: AppColors.white),
            SizedBox(width: 12.w),
            Text(
              '${saleDetail.saleNumber} satış bilgileri paylaşılıyor...',
              style: TextStyle(
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.info,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      ),
    );
  }

  void _showActionSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24.r),
            topRight: Radius.circular(24.r),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.grey300,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              'İşlemler',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
            SizedBox(height: 20.h),
            _buildActionItem(Icons.receipt_long, 'Fatura Oluştur', () => _createInvoice()),
            _buildActionItem(Icons.edit, 'Düzenle', () => _editSale()),
            _buildActionItem(Icons.copy, 'Kopyala', () => _copySale()),
            _buildActionItem(Icons.cancel, 'İptal Et', () => _cancelSale(), isDestructive: true),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  Widget _buildActionItem(IconData icon, String title, VoidCallback onTap, {bool isDestructive = false}) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: isDestructive ? AppColors.error.withOpacity(0.1) : AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Icon(
          icon,
          color: isDestructive ? AppColors.error : AppColors.primary,
          size: 20.sp,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
          color: isDestructive ? AppColors.error : AppColors.textPrimary,
          fontFamily: 'Inter',
          letterSpacing: -0.2,
        ),
      ),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
    );
  }

  void _createInvoice() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Fatura oluşturuluyor...',
          style: TextStyle(
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        backgroundColor: AppColors.info,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      ),
    );
  }

  void _editSale() {
    // Edit functionality
  }

  void _copySale() {
    // Copy functionality
  }

  void _cancelSale() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
        title: Text(
          'Satışı İptal Et',
          style: TextStyle(
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        content: Text(
          'Bu satışı iptal etmek istediğinizden emin misiniz?',
          style: TextStyle(
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Vazgeç',
              style: TextStyle(
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              // Cancel logic
            },
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            child: Text(
              'İptal Et',
              style: TextStyle(
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
