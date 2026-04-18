import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:synclist/src/core/enums/time_range.dart';
import 'package:synclist/src/features/Reports/data/models/sales_report_data_model.dart';
import 'package:synclist/src/features/Reports/presentation/blocs/sales_report_bloc.dart';
import 'package:synclist/src/features/Retail/data/repositories/retail_repository.dart';
import 'package:synclist/src/features/DailyReport/data/repositories/daily_report_repository.dart';
import 'package:synclist/src/config/theme/colors.dart';

class SalesReportsPage extends StatefulWidget {
  const SalesReportsPage({super.key});

  @override
  State<SalesReportsPage> createState() => _SalesReportsPageState();
}

class _SalesReportsPageState extends State<SalesReportsPage> {
  String _selectedPeriod = 'Hafta';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SalesReportsBloc(
        retailRepository: context.read<IRetailRepository>(),
        dailyReportRepository: context.read<IDailyReportRepository>(),
      )..add(const LoadSalesReportsEvent(timeRange: TimeRange.week)),
      child: Scaffold(
        backgroundColor: const Color(0xFFF9FAFB),
        body: BlocBuilder<SalesReportsBloc, SalesReportsState>(
          builder: (context, state) {
            if (state is SalesReportsLoading) {
              return const Center(child: CircularProgressIndicator(color: Color(0xFF10B981)));
            }

            if (state is SalesReportsError) {
              return Center(child: Text(state.message, style: const TextStyle(color: Colors.red)));
            }

            final data = state is SalesReportsLoaded ? state.reportData : SalesReportData.empty();

            return RefreshIndicator(
              onRefresh: () async {
                context.read<SalesReportsBloc>().add(LoadSalesReportsEvent(timeRange: _parseRangeToEnum(_selectedPeriod)));
              },
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildPeriodFilter(context),
                    const SizedBox(height: 20),
                    _buildTotalSalesCard(data),
                    const SizedBox(height: 16),
                    _buildSummaryCards(data),
                    const SizedBox(height: 32),
                    _buildSectionHeader(Icons.payment_outlined, 'Ödeme Yöntemleri'),
                    const SizedBox(height: 12),
                    _buildPaymentMethods(data.paymentMethods),
                    const SizedBox(height: 32),
                    _buildSectionHeader(Icons.star_outline, 'En Çok Satan Ürünler'),
                    const SizedBox(height: 16),
                    if (data.topProducts.isEmpty)
                      _buildEmptyState('Bu dönem için ürün verisi bulunamadı.')
                    else
                      _buildTopProductsList(data.topProducts),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  TimeRange _parseRangeToEnum(String range) {
    switch (range) {
      case 'Gün': return TimeRange.today;
      case 'Hafta': return TimeRange.week;
      case 'Ay': return TimeRange.month;
      case 'Yıl': return TimeRange.year;
      default: return TimeRange.week;
    }
  }

  Widget _buildPeriodFilter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedPeriod,
          icon: Icon(Icons.keyboard_arrow_down, size: 20, color: AppColors.primary),
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 14),
          onChanged: (String? newValue) {
            if (newValue != null) {
              setState(() {
                _selectedPeriod = newValue;
              });
              context.read<SalesReportsBloc>().add(LoadSalesReportsEvent(timeRange: _parseRangeToEnum(newValue)));
            }
          },
          items: <String>['Gün', 'Hafta', 'Ay', 'Yıl'].map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildTotalSalesCard(SalesReportData data) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2D8C61), Color(0xFF45B08C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2D8C61).withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.trending_up, color: Colors.white, size: 16),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Toplam Satış',
                    style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                '₺${NumberFormat("#,##0.00", "tr_TR").format(data.totalSales)}',
                style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${data.transactionCount} işlem',
                      style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(width: 8),
                    Container(width: 4, height: 4, decoration: const BoxDecoration(color: Colors.white70, shape: BoxShape.circle)),
                    const SizedBox(width: 8),
                    Text(
                      '${data.totalProductsCount} ürün',
                      style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            right: 0,
            top: 10,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 28),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCards(SalesReportData data) {
    return Row(
      children: [
        Expanded(
          child: _buildMetricCard(
            'Ort. Sepet',
            '₺${NumberFormat("#,##0.00", "tr_TR").format(data.averageBasket)}',
            Icons.bar_chart,
            const Color(0xFFE3F2FD),
            const Color(0xFF1976D2),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildMetricCard(
            'Müşteri',
            '${data.customerCount}',
            Icons.people_outline,
            const Color(0xFFF3E5F5),
            const Color(0xFF7B1FA2),
          ),
        ),
      ],
    );
  }

  Widget _buildMetricCard(String title, String value, IconData icon, Color bgColor, Color iconColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(height: 12),
          Text(title, style: TextStyle(color: Colors.grey[500], fontSize: 13, fontWeight: FontWeight.w500)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(color: Colors.grey[800], fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildPaymentMethods(List<PaymentMethodData> methods) {
    return Column(
      children: methods.map((method) => _buildPaymentItem(method)).toList(),
    );
  }

  Widget _buildPaymentItem(PaymentMethodData method) {
    IconData icon;
    Color iconBg;
    Color iconColor;

    switch (method.name) {
      case 'Nakit':
        icon = Icons.money;
        iconBg = const Color(0xFFFFF8E1);
        iconColor = const Color(0xFFFFA000);
        break;
      case 'Kredi Kartı':
        icon = Icons.credit_card;
        iconBg = const Color(0xFFE8EAF6);
        iconColor = const Color(0xFF3F51B5);
        break;
      default:
        icon = Icons.sync_alt;
        iconBg = const Color(0xFFE0F2F1);
        iconColor = const Color(0xFF00897B);
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(method.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Text('${method.count} işlem', style: TextStyle(color: Colors.grey[500], fontSize: 12)),
              ],
            ),
          ),
          Text(
            '₺${NumberFormat("#,##0.00", "tr_TR").format(method.amount)}',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
        ],
      ),
    );
  }

  Widget _buildTopProductsList(List<TopProductData> products) {
    return Column(
      children: products.asMap().entries.map((entry) => _buildProductItem(entry.value, entry.key + 1)).toList(),
    );
  }

  Widget _buildProductItem(TopProductData product, int rank) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: const Color(0xFF10B981).withOpacity(0.1), shape: BoxShape.circle),
            child: Text('$rank', style: const TextStyle(color: Color(0xFF10B981), fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                Text('${product.salesCount} adet satıldı', style: TextStyle(color: Colors.grey[500], fontSize: 12)),
              ],
            ),
          ),
          Text(
            '₺${NumberFormat("#,##0.00", "tr_TR").format(product.totalAmount)}',
            style: const TextStyle(color: Color(0xFF10B981), fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withAlpha(20)),
      ),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.grey[400], fontSize: 14, fontWeight: FontWeight.w500),
      ),
    );
  }
}
