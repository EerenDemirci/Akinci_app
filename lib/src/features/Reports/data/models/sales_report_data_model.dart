import 'package:synclist/src/features/Retail/data/models/list_retail_sales_model.dart';

class SalesReportData {
  final double totalSales;
  final int transactionCount;
  final int totalProductsCount;
  final double averageBasket;
  final int customerCount;
  final List<PaymentMethodData> paymentMethods;
  final List<TopProductData> topProducts;
  final double growthRate;

  SalesReportData({
    required this.totalSales,
    required this.transactionCount,
    required this.totalProductsCount,
    required this.averageBasket,
    required this.customerCount,
    required this.paymentMethods,
    required this.topProducts,
    this.growthRate = 0.0,
  });

  factory SalesReportData.empty() {
    return SalesReportData(
      totalSales: 0,
      transactionCount: 0,
      totalProductsCount: 0,
      averageBasket: 0,
      customerCount: 0,
      paymentMethods: [
        PaymentMethodData(name: 'Nakit', count: 0, amount: 0),
        PaymentMethodData(name: 'Kredi Kartı', count: 0, amount: 0),
        PaymentMethodData(name: 'Diğer / Havale', count: 0, amount: 0),
      ],
      topProducts: [],
    );
  }
}

class PaymentMethodData {
  final String name;
  final int count;
  final double amount;

  PaymentMethodData({
    required this.name,
    required this.count,
    required this.amount,
  });
}

class TopProductData {
  final String name;
  final int salesCount;
  final double totalAmount;

  TopProductData({
    required this.name,
    required this.salesCount,
    required this.totalAmount,
  });
}
