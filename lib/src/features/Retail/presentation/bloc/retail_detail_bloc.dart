import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/retail_sales_detail_model.dart';
import '../../data/repositories/retail_repository.dart';

part 'retail_detail_event.dart';
part 'retail_detail_state.dart';

class RetailDetailBloc extends Bloc<RetailDetailEvent, RetailDetailState> {
  final RetailRepository _retailRepository;

  RetailDetailBloc({required RetailRepository retailRepository})
      : _retailRepository = retailRepository,
        super(RetailDetailInitial()) {
    on<LoadRetailDetailEvent>(_onLoadRetailDetail);
    on<RefreshRetailDetailEvent>(_onRefreshRetailDetail);
  }

  Future<void> _onLoadRetailDetail(
    LoadRetailDetailEvent event,
    Emitter<RetailDetailState> emit,
  ) async {
    emit(RetailDetailLoading());
    try {
      final response = await _retailRepository.getRetailSalesDetail(event.saleId);

      if (response.success == true && response.data != null) {
        emit(RetailDetailLoaded(saleDetail: response.data!));
      } else {
        emit(RetailDetailError(
          message: response.message ?? 'Satış detayı yüklenirken bir hata oluştu',
        ));
      }
    } catch (e) {
      emit(RetailDetailError(
        message: 'Satış detayı yüklenirken bir hata oluştu: ${e.toString()}',
      ));
    }
  }

  Future<void> _onRefreshRetailDetail(
    RefreshRetailDetailEvent event,
    Emitter<RetailDetailState> emit,
  ) async {
    try {
      final response = await _retailRepository.getRetailSalesDetail(event.saleId);

      if (response.success == true && response.data != null) {
        emit(RetailDetailLoaded(saleDetail: response.data!));
      } else {
        emit(RetailDetailError(
          message: response.message ?? 'Satış detayı yenilenirken bir hata oluştu',
        ));
      }
    } catch (e) {
      emit(RetailDetailError(
        message: 'Satış detayı yenilenirken bir hata oluştu: ${e.toString()}',
      ));
    }
  }
}
