import 'package:synclist/src/features/FastSale/data/models/list_customers_model.dart';

class CustomerReportData {
  final double totalReceivables; // Toplam Alacak (Red in screenshot - minus balances)
  final double totalPayables;    // Toplam Borç (Green in screenshot - positive balances)
  final List<CustomerReportItem> customers;

  CustomerReportData({
    required this.totalReceivables,
    required this.totalPayables,
    required this.customers,
  });
}

class CustomerReportItem {
  final int id;
  final String name;
  final double balance;
  final String currency;
  final DateTime? lastTransactionDate;
  final bool isDebt; // True for positive (Borç), False for negative (Alacak)

  CustomerReportItem({
    required this.id,
    required this.name,
    required this.balance,
    required this.currency,
    this.lastTransactionDate,
    required this.isDebt,
  });
}
