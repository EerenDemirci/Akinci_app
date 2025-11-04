part of 'accounting_bloc.dart';

abstract class AccountingState extends Equatable {
  const AccountingState();

  @override
  List<Object?> get props => [];
}

class AccountingInitial extends AccountingState {}

class AccountingLoading extends AccountingState {}

class AccountingLoaded extends AccountingState {
  final AccountingData accountingData;

  const AccountingLoaded({required this.accountingData});

  @override
  List<Object?> get props => [accountingData];
}

class AccountingError extends AccountingState {
  final String message;

  const AccountingError({required this.message});

  @override
  List<Object?> get props => [message];
}

