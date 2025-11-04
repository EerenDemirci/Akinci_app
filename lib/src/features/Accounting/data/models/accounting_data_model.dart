class AccountingData {
  final double totalSales;
  final int transactionCount;
  final double averageSale;
  final double incomingInvoices;
  final double customerBalance;
  final double totalExpense;
  final List<Map<String, dynamic>> dailyTrend;

  AccountingData({
    required this.totalSales,
    required this.transactionCount,
    required this.averageSale,
    required this.incomingInvoices,
    required this.customerBalance,
    required this.totalExpense,
    required this.dailyTrend,
  });
}

