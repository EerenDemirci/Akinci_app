import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:synclist/src/features/Home/presentation/bloc/home_bloc.dart';
import 'package:synclist/src/config/theme/colors.dart';
import '../../../Retail/data/models/list_retail_sales_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  bool _hasLoadedData = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_hasLoadedData) {
      _hasLoadedData = true;
      context.read<HomeBloc>().add(const LoadHomeDataEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB), // Çok açık gri/beyaz zemin
      body: SafeArea(
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return Center(child: CircularProgressIndicator(color: AppColors.primary));
            }

            if (state is HomeError) {
              return _buildErrorState(state.message);
            }

            if (state is HomeLoaded) {
              return RefreshIndicator(
                onRefresh: () async {
                  context.read<HomeBloc>().add(const RefreshHomeDataEvent());
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildFilterRow(),
                      const SizedBox(height: 24),
                      _buildBalanceSection(state),
                      const SizedBox(height: 30),
                      _buildCleanChart(state),
                      const SizedBox(height: 40),
                      _buildTransactionsHeader(),
                      const SizedBox(height: 16),
                      _buildSalesList(state.recentSales),
                    ],
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildFilterRow() {
    return Row(
      children: [
        _buildSmallFilterButton(Icons.shopping_cart_outlined, 'Satış'),
        const Spacer(),
        _buildSmallFilterButton(Icons.calendar_today_outlined, 'Hafta'),
      ],
    );
  }

  Widget _buildSmallFilterButton(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.primary),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 14, 
              fontWeight: FontWeight.w500
            ),
          ),
          const Icon(Icons.keyboard_arrow_down, size: 18, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildBalanceSection(HomeLoaded state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Bakiye (Aylık)',
          style: TextStyle(
            fontFamily: 'Inter',
            color: Colors.grey[500],
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '${state.currency == 'TRY' ? '₺' : state.currency} ${NumberFormat("#,##0.00", "tr_TR").format(state.monthlyTotalAmount)}',
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 34,
            fontWeight: FontWeight.bold,
            letterSpacing: -1,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(
              (state.growthPercentage ?? 0) >= 0 ? Icons.arrow_upward : Icons.arrow_downward,
              size: 16,
              color: (state.growthPercentage ?? 0) >= 0 ? const Color(0xFF10B981) : Colors.red,
            ),
            const SizedBox(width: 4),
            Text(
              '${(state.growthPercentage ?? 0).abs().toStringAsFixed(2)}% ',
              style: TextStyle(
                fontFamily: 'Inter',
                color: (state.growthPercentage ?? 0) >= 0 ? const Color(0xFF10B981) : Colors.red,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'aylık',
              style: TextStyle(
                fontFamily: 'Inter',
                color: Colors.grey[500]
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCleanChart(HomeLoaded state) {
    final amounts = state.monthlyChartData.map((d) => (d['amount'] as num).toDouble()).toList();
    if (amounts.isEmpty) return const SizedBox(height: 200);

    return SizedBox(
      height: 200,
      width: double.infinity,
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: const FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: List.generate(amounts.length, (i) => FlSpot(i.toDouble(), amounts[i])),
              isCurved: true,
              color: AppColors.primary,
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) {
                  if (index == amounts.length - 1) {
                    return FlDotCirclePainter(
                      radius: 6,
                      color: Colors.white,
                      strokeWidth: 4,
                      strokeColor: AppColors.primary,
                    );
                  }
                  return FlDotCirclePainter(radius: 0);
                },
              ),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary.withOpacity(0.2),
                    AppColors.primary.withOpacity(0.0),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionsHeader() {
    return Text(
      'İşlemler',
      style: TextStyle(
        fontFamily: 'Inter',
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.grey[500],
      ),
    );
  }

  Widget _buildSalesList(List<ListRetailSalesModel> sales) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: sales.take(5).length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final sale = sales[index];
        final amount = double.tryParse(sale.totalAmount) ?? 0.0;
        final currency = sale.currency == 'TRY' ? '₺' : sale.currency;

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.shopping_cart_outlined, color: AppColors.primary, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sale.customer.fullName.toUpperCase(),
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.bold, 
                        fontSize: 13, 
                        letterSpacing: 0.5
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      sale.saleNumber,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color: Colors.grey[400], 
                        fontSize: 12
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '$currency${NumberFormat("#,##0.00", "tr_TR").format(amount)}',
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.bold, 
                      fontSize: 15
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat('dd/MM/yyyy').format(sale.saleDate),
                    style: TextStyle(
                      fontFamily: 'Inter',
                      color: Colors.grey[400], 
                      fontSize: 11
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 8),
              Icon(Icons.chevron_right, color: Colors.grey[300], size: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            message, 
            style: const TextStyle(
              fontFamily: 'Inter',
              color: Colors.red
            )
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => context.read<HomeBloc>().add(const RefreshHomeDataEvent()),
            child: const Text('Yeniden Dene'),
          ),
        ],
      ),
    );
  }
}
