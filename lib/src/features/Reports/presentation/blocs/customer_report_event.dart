part of 'customer_report_bloc.dart';

enum CustomerReportFilter { all, receivables, payables }

abstract class CustomerReportsEvent extends Equatable {
  const CustomerReportsEvent();

  @override
  List<Object?> get props => [];
}

class LoadCustomerReportsEvent extends CustomerReportsEvent {
  final String searchQuery;
  final CustomerReportFilter filter;

  const LoadCustomerReportsEvent({
    this.searchQuery = '',
    this.filter = CustomerReportFilter.all,
  });

  @override
  List<Object?> get props => [searchQuery, filter];
}
