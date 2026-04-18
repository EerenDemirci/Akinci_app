import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:synclist/src/core/enums/time_range.dart';
import 'package:synclist/src/features/Accounting/data/models/accounting_data_model.dart';
import 'package:synclist/src/features/Accounting/data/repositories/accounting_repository.dart';
import 'package:synclist/src/features/Accounting/presentation/bloc/accounting_bloc.dart';

class FinancialReportsPage extends StatefulWidget {
  const FinancialReportsPage({super.key});

  @override
  State<FinancialReportsPage> createState() => _FinancialReportsPageState();
}

class _FinancialReportsPageState extends State<FinancialReportsPage> {
  String _selectedPeriod = 'Hafta';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AccountingBloc(
        accountingRepository: context.read<IAccountingRepository>(),
      )..add(LoadAccountingDataEvent(
          startDate: DateTime.now().subtract(const Duration(days: 7)),
          endDate: DateTime.now(),
        )),
      child: Scaffold(
        backgroundColor: const Color(0xFFF9FAFB),
        body: BlocBuilder<AccountingBloc, AccountingState>(
        builder: (context, state) {
          if (state is AccountingLoading) {
            return const Center(child: CircularProgressIndicator(color: Colors.green));
          }

          if (state is AccountingError) {
            return Center(child: Text(state.message, style: const TextStyle(color: Colors.red)));
          }

          AccountingData? data;
          if (state is AccountingLoaded) {
            data = state.accountingData;
          }

          final income = data?.totalSales ?? 0;
          final expense = data?.totalExpense ?? 0;
          final netProfit = income - expense;
          final margin = (income > 0) ? (netProfit / income) * 100 : 0.0;

          return RefreshIndicator(
            onRefresh: () async {
              _dispatchDateEvent(context, _parseRangeToEnum(_selectedPeriod));
            },
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPeriodFilter(),
                  const SizedBox(height: 20),
                  _buildNetProfitCard(netProfit, margin),
                  const SizedBox(height: 16),
                  _buildSummaryCards(income, expense, data?.transactionCount ?? 0, data?.activities.where((a) => !a.isIncome).length ?? 0),
                  const SizedBox(height: 32),
                  _buildSectionHeader(Icons.pie_chart_outline, 'Gider Dağılımı'),
                  const SizedBox(height: 12),
                  if (expense == 0)
                    _buildEmptyState('Bu dönem için gider kaydı bulunamadı.')
                  else
                    _buildExpenseDistribution(data),
                  const SizedBox(height: 32),
                  _buildSectionHeader(Icons.calendar_today_outlined, 'Finansal Hareketler'),
                  const SizedBox(height: 16),
                  _buildActivityList(data?.activities ?? []),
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

  // TimeRange enum'ına dönüştür (consistency için)
  TimeRange _parseRangeToEnum(String range) {
    switch (range) {
      case 'Gün': return TimeRange.today;
      case 'Hafta': return TimeRange.week;
      case 'Ay': return TimeRange.month;
      case 'Yıl': return TimeRange.year;
      default: return TimeRange.month;
    }
  }

  void _dispatchDateEvent(BuildContext context, TimeRange range) {
    final now = DateTime.now();
    DateTime startDate = now; // Varsayılan değer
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

  Widget _buildPeriodFilter() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green.withOpacity(0.2)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedPeriod,
          icon: const Icon(Icons.keyboard_arrow_down, size: 20, color: Colors.green),
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 14),
          onChanged: (String? newValue) {
            if (newValue != null) {
              setState(() => _selectedPeriod = newValue);
              _dispatchDateEvent(context, _parseRangeToEnum(newValue));
            }
          },
          items: <String>['Gün', 'Hafta', 'Ay', 'Yıl']
              .map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Row(
                children: [
                  const Icon(Icons.calendar_today_outlined, size: 14, color: Colors.green),
                  const SizedBox(width: 8),
                  Text(value),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildNetProfitCard(double netProfit, double margin) {
    final isNegative = netProfit < 0;
    
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isNegative 
              ? [const Color(0xFFD32F2F), const Color(0xFFEF5350)]
              : [const Color(0xFF2D8C61), const Color(0xFF42B983)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: (isNegative ? const Color(0xFFD32F2F) : const Color(0xFF2D8C61)).withOpacity(0.3), 
            blurRadius: 15, 
            offset: const Offset(0, 8)
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Net Kar/Zarar',
                style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              Text(
                '₺${NumberFormat("#,##0.00", "tr_TR").format(netProfit)}',
                style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(isNegative ? Icons.trending_down : Icons.trending_up, color: Colors.white, size: 16),
                  Text(
                    ' %${margin.toStringAsFixed(1)} kar marjı',
                    style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ],
          ),
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Text('\$', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCards(double income, double expense, int incomeCount, int expenseCount) {
    return Row(
      children: [
        Expanded(
          child: _buildSummaryItem(
            'Toplam Gelir',
            '₺${NumberFormat("#,##0.00", "tr_TR").format(income)}',
            '$incomeCount işlem',
            const Color(0xFFE8F5E9),
            const Color(0xFF2D8C61),
            Icons.trending_up,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildSummaryItem(
            'Toplam Gider',
            '₺${NumberFormat("#,##0.00", "tr_TR").format(expense)}',
            '$expenseCount işlem',
            const Color(0xFFFFEBEE),
            const Color(0xFFD32F2F),
            Icons.trending_down,
          ),
        ),
      ],
    );
  }

  Widget _buildExpenseDistribution(AccountingData? data) {
    // Şimdilik grup bazlı basit bir özet (Gider Dağılımı için her zaman hazır yapı)
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _buildExpenseCategoryItem('Faturalar', data?.totalExpense ?? 0, 1.0),
        ],
      ),
    );
  }

  Widget _buildExpenseCategoryItem(String title, double amount, double percentage) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
            Text('₺${NumberFormat("#,##0.00", "tr_TR").format(amount)}', style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: percentage,
          backgroundColor: Colors.grey[200],
          color: Colors.red[400],
          minHeight: 6,
          borderRadius: BorderRadius.circular(10),
        ),
      ],
    );
  }

  Widget _buildActivityList(List<FinancialActivity> activities) {
    if (activities.isEmpty) {
      return _buildEmptyState('Herhangi bir finansal hareket bulunamadı.');
    }
    
    return Column(
      children: activities.map((activity) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: _buildActivityItem(
          activity.title,
          activity.subTitle,
          DateFormat('d.M.yyyy').format(activity.date),
          '${activity.isIncome ? '+' : '-'}₺${NumberFormat("#,##0.00", "tr_TR").format(activity.amount)}',
          activity.isIncome,
        ),
      )).toList().cast<Widget>(),
    );
  }

  Widget _buildActivityItem(String name, String type, String date, String amount, bool isIncome) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 10, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isIncome ? const Color(0xFFE8F5E9) : const Color(0xFFFFEBEE), 
              borderRadius: BorderRadius.circular(12)
            ),
            child: Icon(
              isIncome ? Icons.shopping_bag_outlined : Icons.receipt_long_outlined, 
              color: isIncome ? const Color(0xFF2D8C61) : const Color(0xFFD32F2F), 
              size: 22
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Text('$type • $date', style: TextStyle(color: Colors.grey[500], fontSize: 12)),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              color: isIncome ? const Color(0xFF2D8C61) : const Color(0xFFD32F2F), 
              fontWeight: FontWeight.bold, 
              fontSize: 15
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String title, String amount, String sub, Color bgColor, Color iconColor, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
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
          const SizedBox(height: 16),
          Text(title, style: TextStyle(color: Colors.grey[600], fontSize: 13, fontWeight: FontWeight.w500)),
          const SizedBox(height: 4),
          Text(amount, style: const TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(sub, style: TextStyle(color: iconColor.withOpacity(0.7), fontSize: 12, fontWeight: FontWeight.w600)),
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
          style: TextStyle(color: Colors.black.withOpacity(0.8), fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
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

