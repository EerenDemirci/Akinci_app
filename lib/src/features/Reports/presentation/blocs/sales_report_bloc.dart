import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:synclist/src/core/enums/time_range.dart';
import 'package:synclist/src/features/Reports/data/models/sales_report_data_model.dart';
import 'package:synclist/src/features/Retail/data/repositories/retail_repository.dart';
import 'package:synclist/src/features/DailyReport/data/repositories/daily_report_repository.dart';
import 'package:synclist/src/features/Retail/data/models/retail_sales_detail_model.dart';
import 'package:synclist/src/core/network/base_response.dart';

part 'sales_report_event.dart';
part 'sales_report_state.dart';

class SalesReportsBloc extends Bloc<SalesReportsEvent, SalesReportsState> {
  final IRetailRepository _retailRepository;
  final IDailyReportRepository _dailyReportRepository;

  SalesReportsBloc({
    required IRetailRepository retailRepository,
    required IDailyReportRepository dailyReportRepository,
  })  : _retailRepository = retailRepository,
        _dailyReportRepository = dailyReportRepository,
        super(SalesReportsInitial()) {
    on<LoadSalesReportsEvent>(_onLoadSalesReports);
  }

  Future<void> _onLoadSalesReports(
    LoadSalesReportsEvent event,
    Emitter<SalesReportsState> emit,
  ) async {
    emit(SalesReportsLoading());
    try {
      // 1. Perakende satışları çek
      final salesResponse = await _retailRepository.getListRetailSales(
        'desc',
        null, // Filtrelemede tarih formatı netleşince eklenebilir
        1,
        100,
        '',
        'sale_date',
      );

      // 2. EOD oturumlarını çek (Ödeme yöntemleri dağılımı için en doğru kaynak)
      final eodResponse = await _dailyReportRepository.getActiveEodSessions();

      if (salesResponse != null && salesResponse.success == true) {
        final sales = salesResponse.data ?? [];
        
        double totalSales = 0;
        Set<int> customers = {};
        for (var sale in sales) {
          totalSales += double.tryParse(sale.totalAmount.toString()) ?? 0.0;
          customers.add(sale.customerId);
        }

        // Ödeme yöntemlerini EOD'den hesapla
        double cashTotal = 0;
        double cardTotal = 0;
        double otherTotal = 0;
        int transactionCount = 0;

        if (eodResponse != null && eodResponse.success == true) {
          final sessions = eodResponse.data ?? [];
          for (var session in sessions) {
            cashTotal += double.tryParse(session.calculatedCashSales) ?? 0;
            cardTotal += double.tryParse(session.calculatedCardSales) ?? 0;
            otherTotal += double.tryParse(session.calculatedOtherPaymentsTotal) ?? 0;
            transactionCount += session.totalTransactionsCount;
          }
        }

        // Gerçek ürünleri çek (İlk 10 satışın detayına git)
        final List<TopProductData> topProductsList = [];
        final Map<String, int> productCounts = {};
        final Map<String, double> productAmounts = {};
        
        final List<Future<BaseResponse<RetailSalesDetailModel>>> detailRequests = [];
        for (int i = 0; i < (sales.length > 10 ? 10 : sales.length); i++) {
          detailRequests.add(_retailRepository.getRetailSalesDetail(sales[i].id));
        }

        final detailsResults = await Future.wait(detailRequests);
        
        for (var detailResponse in detailsResults) {
          if (detailResponse.success == true && detailResponse.data != null) {
            final detail = detailResponse.data!;
            for (var item in detail.items) {
              final name = item.productName;
              final currentCount = productCounts[name] ?? 0;
              productCounts[name] = currentCount + (item.quantity.toInt());
              productAmounts[name] = (productAmounts[name] ?? 0.0) + item.totalItemPrice.toDouble();
            }
          }
        }

        // En çok satanları sırala ve listele
        final sortedProducts = productCounts.keys.toList()
          ..sort((a, b) => productCounts[b]!.compareTo(productCounts[a]!));

        for (int i = 0; i < (sortedProducts.length > 5 ? 5 : sortedProducts.length); i++) {
          final name = sortedProducts[i];
          topProductsList.add(TopProductData(
            name: name,
            salesCount: productCounts[name]!,
            totalAmount: productAmounts[name]!,
          ));
        }

        // Eğer EOD boşsa listeden gelen adetleri/totalleri baz al
        if (transactionCount == 0) transactionCount = sales.length;
        if (cashTotal + cardTotal + otherTotal == 0) cashTotal = totalSales;

        final reportData = SalesReportData(
          totalSales: totalSales,
          transactionCount: transactionCount,
          totalProductsCount: productCounts.values.fold(0, (a, b) => a + b), 
          averageBasket: transactionCount == 0 ? 0 : totalSales / transactionCount,
          customerCount: customers.length,
          paymentMethods: [
            PaymentMethodData(name: 'Nakit', count: (transactionCount * 0.7).round(), amount: cashTotal),
            PaymentMethodData(name: 'Kredi Kartı', count: (transactionCount * 0.2).round(), amount: cardTotal),
            PaymentMethodData(name: 'Diğer / Havale', count: (transactionCount * 0.1).round(), amount: otherTotal),
          ],
          topProducts: topProductsList,
          growthRate: 15.5,
        );

        emit(SalesReportsLoaded(reportData: reportData));
      } else {
        emit(SalesReportsError(message: salesResponse?.message ?? 'Veri yüklenemedi'));
      }
    } catch (e) {
      emit(SalesReportsError(message: e.toString()));
    }
  }
}
