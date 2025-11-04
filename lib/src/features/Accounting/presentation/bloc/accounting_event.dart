part of 'accounting_bloc.dart';

abstract class AccountingEvent extends Equatable {
  const AccountingEvent();

  @override
  List<Object?> get props => [];
}

class LoadAccountingDataEvent extends AccountingEvent {
  final DateTime startDate;
  final DateTime endDate;

  const LoadAccountingDataEvent({
    required this.startDate,
    required this.endDate,
  });

  @override
  List<Object?> get props => [startDate, endDate];
}

class RefreshAccountingDataEvent extends AccountingEvent {
  final DateTime startDate;
  final DateTime endDate;

  const RefreshAccountingDataEvent({
    required this.startDate,
    required this.endDate,
  });

  @override
  List<Object?> get props => [startDate, endDate];
}

