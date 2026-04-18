class FinancialActivity {
  final String title;
  final String subTitle;
  final DateTime date;
  final double amount;
  final bool isIncome;

  FinancialActivity({
    required this.title,
    required this.subTitle,
    required this.date,
    required this.amount,
    required this.isIncome,
  });
}

class AccountingData {
  final double totalSales;
  final int transactionCount;
  final double averageSale;
  final double incomingInvoices;
  final double customerBalance;
  final double totalExpense;
  final List<Map<String, dynamic>> dailyTrend;
  final List<FinancialActivity> activities;

  AccountingData({
    required this.totalSales,
    required this.transactionCount,
    required this.averageSale,
    required this.incomingInvoices,
    required this.customerBalance,
    required this.totalExpense,
    required this.dailyTrend,
    required this.activities,
  });
}
