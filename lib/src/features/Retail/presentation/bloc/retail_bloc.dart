import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/list_retail_sales_model.dart';
import '../../data/repositories/retail_repository.dart';

part 'retail_event.dart';
part 'retail_state.dart';

class RetailBloc extends Bloc<RetailEvent, RetailState> {
  final RetailRepository _retailRepository;

  RetailBloc({required RetailRepository retailRepository})
      : _retailRepository = retailRepository,
        super(RetailInitial()) {
    on<LoadRetailSalesEvent>(_onLoadRetailSales);
    on<RefreshRetailSalesEvent>(_onRefreshRetailSales);
  }

  Future<void> _onLoadRetailSales(
    LoadRetailSalesEvent event,
    Emitter<RetailState> emit,
  ) async {
    emit(RetailLoading());
    try {
      final response = await _retailRepository.getListRetailSales(
        event.direction,
        event.filters,
        event.page,
        event.perPage,
        event.search,
        event.sort,
      );

      if (response != null && response.success == true) {
        final sales = response.data ?? <ListRetailSalesModel>[];
        emit(RetailLoaded(
          sales: sales,
          currentPage: event.page,
          totalPages: 1, // TODO: Extract from response meta if available
          totalItems: sales.length,
        ));
      } else {
        emit(RetailError(
          message: response?.message ?? 'Perakende satışlar yüklenirken bir hata oluştu',
        ));
      }
    } catch (e) {
      emit(RetailError(
        message: 'Perakende satışlar yüklenirken bir hata oluştu: ${e.toString()}',
      ));
    }
  }

  Future<void> _onRefreshRetailSales(
    RefreshRetailSalesEvent event,
    Emitter<RetailState> emit,
  ) async {
    try {
      final response = await _retailRepository.getListRetailSales(
        event.direction,
        event.filters,
        1, // Reset to first page on refresh
        10, // Default per page
        event.search,
        event.sort,
      );

      if (response != null && response.success == true) {
        final sales = response.data ?? <ListRetailSalesModel>[];
        emit(RetailLoaded(
          sales: sales,
          currentPage: 1,
          totalPages: 1, // TODO: Extract from response meta if available
          totalItems: sales.length,
        ));
      } else {
        emit(RetailError(
          message: response?.message ?? 'Perakende satışlar yenilenirken bir hata oluştu',
        ));
      }
    } catch (e) {
      emit(RetailError(
        message: 'Perakende satışlar yenilenirken bir hata oluştu: ${e.toString()}',
      ));
    }
  }
}
