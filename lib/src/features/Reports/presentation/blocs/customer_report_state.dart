part of 'customer_report_bloc.dart';

abstract class CustomerReportsState extends Equatable {
  const CustomerReportsState();
  
  @override
  List<Object?> get props => [];
}

class CustomerReportsInitial extends CustomerReportsState {}

class CustomerReportsLoading extends CustomerReportsState {}

class CustomerReportsLoaded extends CustomerReportsState {
  final CustomerReportData reportData;

  const CustomerReportsLoaded({required this.reportData});

  @override
  List<Object?> get props => [reportData];
}

class CustomerReportsError extends CustomerReportsState {
  final String message;

  const CustomerReportsError({required this.message});

  @override
  List<Object?> get props => [message];
}
