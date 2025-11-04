import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/accounting_data_model.dart';
import '../../data/repositories/accounting_repository.dart';

part 'accounting_event.dart';
part 'accounting_state.dart';

class AccountingBloc extends Bloc<AccountingEvent, AccountingState> {
  final AccountingRepository _accountingRepository;

  AccountingBloc({required AccountingRepository accountingRepository})
      : _accountingRepository = accountingRepository,
        super(AccountingInitial()) {
    on<LoadAccountingDataEvent>(_onLoadAccountingData);
    on<RefreshAccountingDataEvent>(_onRefreshAccountingData);
  }

  Future<void> _onLoadAccountingData(
    LoadAccountingDataEvent event,
    Emitter<AccountingState> emit,
  ) async {
    emit(AccountingLoading());
    try {
      final response = await _accountingRepository.getAccountingData(
        event.startDate,
        event.endDate,
      );

      if (response != null && response.success == true && response.data != null) {
        emit(AccountingLoaded(accountingData: response.data!));
      } else {
        emit(AccountingError(
          message: response?.message ?? 'Muhasebe verileri yüklenirken bir hata oluştu',
        ));
      }
    } catch (e) {
      emit(AccountingError(
        message: 'Muhasebe verileri yüklenirken bir hata oluştu: ${e.toString()}',
      ));
    }
  }

  Future<void> _onRefreshAccountingData(
    RefreshAccountingDataEvent event,
    Emitter<AccountingState> emit,
  ) async {
    try {
      final response = await _accountingRepository.getAccountingData(
        event.startDate,
        event.endDate,
      );

      if (response != null && response.success == true && response.data != null) {
        emit(AccountingLoaded(accountingData: response.data!));
      } else {
        emit(AccountingError(
          message: response?.message ?? 'Muhasebe verileri yenilenirken bir hata oluştu',
        ));
      }
    } catch (e) {
      emit(AccountingError(
        message: 'Muhasebe verileri yenilenirken bir hata oluştu: ${e.toString()}',
      ));
    }
  }
}

