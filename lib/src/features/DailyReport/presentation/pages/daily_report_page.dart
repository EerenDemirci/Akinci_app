import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:synclist/src/core/enums/time_range.dart';
import 'package:synclist/src/features/DailyReport/presentation/blocs/daily_report_bloc.dart';
import 'package:synclist/src/features/DailyReport/data/repositories/daily_report_repository.dart';

class DailyReportPage extends StatefulWidget {
  const DailyReportPage({super.key});

  @override
  State<DailyReportPage> createState() => _DailyReportPageState();
}

class _DailyReportPageState extends State<DailyReportPage> {
  late final DailyReportBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = DailyReportBloc(repository: DailyReportRepository());
    _bloc.add(const DailyReportEvent.loadData());
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocProvider.value(
        value: _bloc,
        child: BlocBuilder<DailyReportBloc, DailyReportState>(
          builder: (context, state) {
            return state.when(
              loading: () => const Center(child: CircularProgressIndicator(color: Color(0xFF2196F3))),
          loaded: (branches, cashBoxes, eodSessions, reportData, selectedBranchId, selectedCashBoxId, selectedTimeRange) {
                return RefreshIndicator(
                  onRefresh: () async {
                    DailyReportBloc.clearCache();
                    _bloc.add(const DailyReportEvent.loadData());
                  },
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 100),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildFilterRow(selectedTimeRange),
                        const SizedBox(height: 24),
                        _buildMainStats(reportData, selectedTimeRange),
                        const SizedBox(height: 10),
                        _buildLargeBlueWave(reportData),
                        const SizedBox(height: 30),
                        _buildReportGrid(reportData),
                      ],
                    ),
                  ),
                );
              },
              error: (message) => _buildErrorState(message),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFilterRow(TimeRange selectedRange) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        PopupMenuButton<TimeRange>(
          onSelected: (range) {
            context.read<DailyReportBloc>().add(DailyReportEvent.filterByTimeRange(range));
          },
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          itemBuilder: (context) => [
            const PopupMenuItem(value: TimeRange.today, child: Text('Bugün')),
            const PopupMenuItem(value: TimeRange.week, child: Text('Bu Hafta')),
            const PopupMenuItem(value: TimeRange.month, child: Text('Bu Ay')),
            const PopupMenuItem(value: TimeRange.year, child: Text('Bu Yıl')),
          ],
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(100),
              border: Border.all(color: Colors.grey.withOpacity(0.2)),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 4)],
            ),
            child: Row(
              children: [
                const Icon(Icons.calendar_today_outlined, size: 14, color: Color(0xFF2196F3)),
                const SizedBox(width: 8),
                Text(
                  _getTimeRangeLabel(selectedRange),
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, fontFamily: 'Inter'),
                ),
                const Icon(Icons.keyboard_arrow_down, size: 18, color: Colors.grey),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _getTimeRangeLabel(TimeRange range) {
    switch (range) {
      case TimeRange.today: return 'Bugün';
      case TimeRange.week: return 'Bu Hafta';
      case TimeRange.month: return 'Bu Ay';
      case TimeRange.year: return 'Bu Yıl';
    }
  }

  Widget _buildMainStats(DailyReportData reportData, TimeRange range) {
    final isPositive = reportData.growthRate >= 0;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Satış Özeti (${_getTimeRangeLabel(range)})',
          style: TextStyle(color: Colors.grey[500], fontSize: 16, fontFamily: 'Inter'),
        ),
        const SizedBox(height: 4),
        Text(
          '₺${NumberFormat("#,##0.00", "tr_TR").format(reportData.totalSales)}',
          style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold, letterSpacing: -1, fontFamily: 'Inter'),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(
              isPositive ? Icons.arrow_upward : Icons.arrow_downward, 
              size: 16, 
              color: isPositive ? Colors.green : Colors.red
            ),
            Text(
              ' ${reportData.growthRate.toStringAsFixed(2)}% ',
              style: TextStyle(
                color: isPositive ? Colors.green : Colors.red, 
                fontWeight: FontWeight.w600, 
                fontFamily: 'Inter'
              ),
            ),
            Text('${_getTimeRangeLabel(range).toLowerCase()} • ', style: TextStyle(color: Colors.grey[500], fontFamily: 'Inter')),
            Text(
              '${reportData.transactionCount} işlem ',
              style: const TextStyle(color: Color(0xFF2196F3), fontWeight: FontWeight.w600, fontFamily: 'Inter'),
            ),
            Text('analiz edildi', style: TextStyle(color: Colors.grey[500], fontFamily: 'Inter')),
          ],
        ),
      ],
    );
  }

  Widget _buildLargeBlueWave(DailyReportData data) {
    // Veri trendi az olduğunda görselin boş kalmaması için örnek dalga formu
    List<FlSpot> spots;
    if (data.salesTrend.length < 2) {
      spots = [
        const FlSpot(0, 10),
        const FlSpot(1, 18),
        const FlSpot(2, 12),
        const FlSpot(3, 25),
        const FlSpot(4, 18),
        const FlSpot(5, 30),
      ];
    } else {
      spots = data.salesTrend.asMap().entries.map((e) => 
        FlSpot(e.key.toDouble(), (e.value['value'] as num).toDouble())
      ).toList();
    }

    return SizedBox(
      height: 180,
      width: double.infinity,
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: const FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              curveSmoothness: 0.4,
              color: const Color(0xFF2196F3).withOpacity(0.8),
              barWidth: 5,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF2196F3).withOpacity(0.4),
                    const Color(0xFF2196F3).withOpacity(0.0),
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

  Widget _buildReportGrid(DailyReportData data) {
    return Column(
      children: [
        _buildReportCard('Toplam Satış', data.totalSales, const Color(0xFF7B2CBF), Icons.poll_outlined, 'Brüt Satış', [10, 15, 12, 18, 14, 25]),
        const SizedBox(height: 16),
        _buildReportCard('Nakit Ödeme', data.cashPayment, const Color(0xFF2E7D32), Icons.money_outlined, 'Cari Dönem', [5, 12, 8, 20, 15, 18]),
        const SizedBox(height: 16),
        _buildReportCard('Kart Ödeme', data.cardPayment, const Color(0xFFFFA000), Icons.credit_card, 'Cari Dönem', [8, 14, 10, 16, 12, 22]),
        const SizedBox(height: 16),
        _buildReportCard('Net Satış', data.netSales, const Color(0xFF1976D2), Icons.account_balance, 'İade Düşülmüş', [10, 12, 14, 16, 18, 22]),
      ],
    );
  }

  Widget _buildReportCard(String title, double amount, Color color, IconData icon, String subtitle, List<double> chartPoints) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, size: 16, color: color),
                    const SizedBox(width: 8),
                    Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16, fontFamily: 'Inter')),
                  ],
                ),
                const SizedBox(height: 8),
                Text(subtitle, style: TextStyle(color: Colors.grey[400], fontSize: 13, fontFamily: 'Inter')),
                const SizedBox(height: 6),
                Text(
                  '₺${NumberFormat("#,##0.00", "tr_TR").format(amount)}',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'Inter'),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 120,
            height: 48,
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: List.generate(chartPoints.length, (i) => FlSpot(i.toDouble(), chartPoints[i])),
                    isCurved: true,
                    color: color,
                    barWidth: 3,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        colors: [color.withOpacity(0.2), color.withOpacity(0.0)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(message, style: const TextStyle(color: Colors.red, fontFamily: 'Inter')),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => _bloc.add(const DailyReportEvent.loadData()),
            child: const Text('Yeniden Dene', style: TextStyle(fontFamily: 'Inter')),
          ),
        ],
      ),
    );
  }
}
