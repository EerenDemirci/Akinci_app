part of 'sales_report_bloc.dart';

abstract class SalesReportsEvent extends Equatable {
  const SalesReportsEvent();

  @override
  List<Object?> get props => [];
}

class LoadSalesReportsEvent extends SalesReportsEvent {
  final TimeRange timeRange;

  const LoadSalesReportsEvent({required this.timeRange});

  @override
  List<Object?> get props => [timeRange];
}
