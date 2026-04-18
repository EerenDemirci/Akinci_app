part of 'sales_report_bloc.dart';

abstract class SalesReportsState extends Equatable {
  const SalesReportsState();
  
  @override
  List<Object?> get props => [];
}

class SalesReportsInitial extends SalesReportsState {}

class SalesReportsLoading extends SalesReportsState {}

class SalesReportsLoaded extends SalesReportsState {
  final SalesReportData reportData;

  const SalesReportsLoaded({required this.reportData});

  @override
  List<Object?> get props => [reportData];
}

class SalesReportsError extends SalesReportsState {
  final String message;

  const SalesReportsError({required this.message});

  @override
  List<Object?> get props => [message];
}
