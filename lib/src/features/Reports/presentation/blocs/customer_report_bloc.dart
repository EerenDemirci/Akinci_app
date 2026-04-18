import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:synclist/src/features/Reports/data/models/customer_report_data_model.dart';
import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';

part 'customer_report_event.dart';
part 'customer_report_state.dart';

class CustomerReportsBloc extends Bloc<CustomerReportsEvent, CustomerReportsState> {
  final IFastSaleRepository _fastSaleRepository;

  CustomerReportsBloc({required IFastSaleRepository fastSaleRepository})
      : _fastSaleRepository = fastSaleRepository,
        super(CustomerReportsInitial()) {
    on<LoadCustomerReportsEvent>(_onLoadCustomerReports);
  }

  Future<void> _onLoadCustomerReports(
    LoadCustomerReportsEvent event,
    Emitter<CustomerReportsState> emit,
  ) async {
    emit(CustomerReportsLoading());
    try {
      final response = await _fastSaleRepository.getListCustomers(1, 100, event.searchQuery);

      if (response != null && response.success == true) {
        final customers = response.data ?? [];
        
        double totalReceivables = 0;
        double totalPayables = 0;
        final List<CustomerReportItem> reportItems = [];

        for (var customer in customers) {
          final balanceValue = double.tryParse(customer.balance.balance.toString()) ?? 0.0;
          
          // logic: In many ERPs, positive balance means customer owes us (Borç), negative means we owe customer (Alacak)
          // Based on screenshot colors: Red is Alacak (-), Green is Borç (+)
          final isDebt = balanceValue >= 0;
          
          if (isDebt) {
            totalPayables += balanceValue;
          } else {
            totalReceivables += balanceValue.abs();
          }

          reportItems.add(CustomerReportItem(
            id: customer.id,
            name: customer.fullName,
            balance: balanceValue,
            currency: customer.balance.currency,
            isDebt: isDebt,
            lastTransactionDate: null, // API'de liste üzerinden gelmiyor
          ));
        }

        // Filtreleme
        List<CustomerReportItem> filteredItems = reportItems;
        if (event.filter == CustomerReportFilter.payables) {
          filteredItems = reportItems.where((i) => i.isDebt).toList();
        } else if (event.filter == CustomerReportFilter.receivables) {
          filteredItems = reportItems.where((i) => !i.isDebt).toList();
        }

        final reportData = CustomerReportData(
          totalReceivables: totalReceivables,
          totalPayables: totalPayables,
          customers: filteredItems,
        );

        emit(CustomerReportsLoaded(reportData: reportData));
      } else {
        emit(CustomerReportsError(message: response?.message ?? 'Veri yüklenemedi'));
      }
    } catch (e) {
      emit(CustomerReportsError(message: e.toString()));
    }
  }
}
