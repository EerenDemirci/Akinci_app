import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:synclist/src/core/enums/time_range.dart';
import 'package:synclist/src/features/Accounting/data/models/accounting_data_model.dart';
import 'package:synclist/src/features/Accounting/data/repositories/accounting_repository.dart';
import 'package:synclist/src/features/Accounting/presentation/bloc/accounting_bloc.dart';

class AccountingReportPage extends StatefulWidget {
  const AccountingReportPage({super.key});

  @override
  State<AccountingReportPage> createState() => _AccountingReportPageState();
}

class AccountingReportPageWrapper extends StatelessWidget {
  const AccountingReportPageWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AccountingBloc(
        accountingRepository: AccountingRepository(),
      )..add(_getInitialEvent()),
      child: const AccountingReportPage(),
    );
  }

  LoadAccountingDataEvent _getInitialEvent() {
    final now = DateTime.now();
    final startDate = now.subtract(const Duration(days: 30));
    final endDate = now;
    return LoadAccountingDataEvent(startDate: startDate, endDate: endDate);
  }
}

class _AccountingReportPageState extends State<AccountingReportPage> {
  TimeRange _selectedRange = TimeRange.month; // Default matches initial event

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocBuilder<AccountingBloc, AccountingState>(
        builder: (context, state) {
          if (state is AccountingLoading) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFF7B2CBF)));
          }

          if (state is AccountingError) {
            return _buildErrorState(state.message);
          }

          AccountingData? data;
          if (state is AccountingLoaded) {
            data = state.accountingData;
          }

          return RefreshIndicator(
            onRefresh: () async {
              _dispatchDateEvent(context, _selectedRange);
            },
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeaderActions(_selectedRange),
                  const SizedBox(height: 24),
                  _buildMainTotal(data, _selectedRange),
                  const SizedBox(height: 10),
                  _buildLargeWaveChart(data),
                  const SizedBox(height: 30),
                  _buildSummaryGrid(data),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeaderActions(TimeRange selectedRange) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        PopupMenuButton<TimeRange>(
          onSelected: (range) {
            setState(() => _selectedRange = range);
            _dispatchDateEvent(context, range);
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
                const Icon(Icons.calendar_today_outlined, size: 14, color: Color(0xFF7B2CBF)),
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

  void _dispatchDateEvent(BuildContext context, TimeRange range) {
    final now = DateTime.now();
    DateTime startDate;
    switch (range) {
      case TimeRange.today:
        startDate = DateTime(now.year, now.month, now.day);
        break;
      case TimeRange.week:
        startDate = now.subtract(const Duration(days: 7));
        break;
      case TimeRange.month:
        startDate = now.subtract(const Duration(days: 30));
        break;
      case TimeRange.year:
        startDate = DateTime(now.year, 1, 1);
        break;
    }
    context.read<AccountingBloc>().add(LoadAccountingDataEvent(startDate: startDate, endDate: now));
  }

  String _getTimeRangeLabel(TimeRange range) {
    switch (range) {
      case TimeRange.today: return 'Bugün';
      case TimeRange.week: return 'Bu Hafta';
      case TimeRange.month: return 'Bu Ay';
      case TimeRange.year: return 'Bu Yıl';
    }
  }

  Widget _buildMainTotal(AccountingData? data, TimeRange range) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Toplam Satış (${_getTimeRangeLabel(range)})',
          style: TextStyle(color: Colors.grey[500], fontSize: 16, fontFamily: 'Inter'),
        ),
        const SizedBox(height: 4),
        Text(
          '₺${NumberFormat("#,##0.00", "tr_TR").format(data?.totalSales ?? 0)}',
          style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold, letterSpacing: -1, fontFamily: 'Inter'),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.list_alt_rounded, size: 16, color: Color(0xFF7B2CBF)),
            const SizedBox(width: 6),
            Text(
              '${data?.transactionCount ?? 0} işlem ',
              style: const TextStyle(color: Color(0xFF7B2CBF), fontWeight: FontWeight.w600, fontFamily: 'Inter'),
            ),
            Text('gerçekleşti', style: TextStyle(color: Colors.grey[500], fontFamily: 'Inter')),
          ],
        ),
      ],
    );
  }

  Widget _buildLargeWaveChart(AccountingData? data) {
    if (data == null || data.dailyTrend.isEmpty) return const SizedBox(height: 150);
    final amounts = data.dailyTrend.map((e) => (e['value'] as num).toDouble()).toList();

    return SizedBox(
      height: 150,
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: const FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: List.generate(amounts.length, (i) => FlSpot(i.toDouble(), amounts[i])),
              isCurved: true,
              color: const Color(0xFF7B2CBF),
              barWidth: 4,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [const Color(0xFF7B2CBF).withOpacity(0.4), const Color(0xFF7B2CBF).withOpacity(0.0)],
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

  Widget _buildSummaryGrid(AccountingData? data) {
    return Column(
      children: [
        _buildReportCard('Ortalama Satış', data?.averageSale ?? 0, const Color(0xFF2E7D32), Icons.trending_up, [10, 15, 12, 18, 14, 20]),
        const SizedBox(height: 16),
        _buildReportCard('Gelen Faturalar', data?.incomingInvoices ?? 0, const Color(0xFFFFA000), Icons.receipt_long, [5, 8, 15, 12, 18, 22]),
        const SizedBox(height: 16),
        _buildReportCard('Toplam Gider', data?.totalExpense ?? 0, const Color(0xFFD32F2F), Icons.account_balance_wallet_outlined, [20, 15, 18, 12, 14, 10]),
        const SizedBox(height: 16),
        _buildReportCard('Müşteri Bakiyesi', data?.customerBalance ?? 0, const Color(0xFF1976D2), Icons.account_circle_outlined, [12, 14, 16, 18, 20, 22], isCurrent: true),
      ],
    );
  }

  Widget _buildReportCard(String title, double amount, Color color, IconData icon, List<double> chartPoints, {bool isCurrent = false}) {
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
                    Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 15, fontFamily: 'Inter')),
                  ],
                ),
                const SizedBox(height: 8),
                Text(isCurrent ? 'Güncel Durum' : 'Son 30 Gün', style: TextStyle(color: Colors.grey[400], fontSize: 13, fontFamily: 'Inter')),
                const SizedBox(height: 6),
                Text(
                  '₺${NumberFormat("#,##0.00", "tr_TR").format(amount)}',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'Inter'),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 100,
            height: 40,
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

  RefreshAccountingDataEvent _getRefreshEvent() {
    final now = DateTime.now();
    return RefreshAccountingDataEvent(startDate: now.subtract(const Duration(days: 30)), endDate: now);
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(message, style: const TextStyle(color: Colors.red, fontFamily: 'Inter')),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => context.read<AccountingBloc>().add(_getRefreshEvent()),
            child: const Text('Yeniden Dene', style: TextStyle(fontFamily: 'Inter')),
          ),
        ],
      ),
    );
  }
}
