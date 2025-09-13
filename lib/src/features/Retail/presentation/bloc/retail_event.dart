part of 'retail_bloc.dart';

abstract class RetailEvent extends Equatable {
  const RetailEvent();

  @override
  List<Object?> get props => [];
}

class LoadRetailSalesEvent extends RetailEvent {
  final String? direction;
  final List<String>? filters;
  final int page;
  final int perPage;
  final String search;
  final String sort;

  const LoadRetailSalesEvent({
    this.direction,
    this.filters,
    this.page = 1,
    this.perPage = 10,
    this.search = '',
    this.sort = '',
  });

  @override
  List<Object?> get props => [direction, filters, page, perPage, search, sort];
}

class RefreshRetailSalesEvent extends RetailEvent {
  final String? direction;
  final List<String>? filters;
  final String search;
  final String sort;

  const RefreshRetailSalesEvent({
    this.direction,
    this.filters,
    this.search = '',
    this.sort = '',
  });

  @override
  List<Object?> get props => [direction, filters, search, sort];
}
