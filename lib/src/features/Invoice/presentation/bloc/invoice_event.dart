part of 'invoice_bloc.dart';

abstract class InvoiceEvent extends Equatable {
  const InvoiceEvent();

  @override
  List<Object?> get props => [];
}

class LoadInvoicesEvent extends InvoiceEvent {
  final InvoiceListType invoiceType;
  final String? direction;
  final List<String>? filters;
  final int page;
  final int perPage;
  final String search;
  final String sort;

  const LoadInvoicesEvent({
    required this.invoiceType,
    this.direction,
    this.filters,
    this.page = 1,
    this.perPage = 10,
    this.search = '',
    this.sort = '',
  });

  @override
  List<Object?> get props => [invoiceType, direction, filters, page, perPage, search, sort];
}

class RefreshInvoicesEvent extends InvoiceEvent {
  final InvoiceListType invoiceType;
  final String? direction;
  final List<String>? filters;
  final int? perPage;
  final String search;
  final String sort;

  const RefreshInvoicesEvent({
    required this.invoiceType,
    this.direction,
    this.filters,
    this.perPage,
    this.search = '',
    this.sort = '',
  });

  @override
  List<Object?> get props => [invoiceType, direction, filters, perPage, search, sort];
}

class LoadMoreInvoicesEvent extends InvoiceEvent {
  final InvoiceListType invoiceType;
  final String? direction;
  final List<String>? filters;
  final int perPage;
  final String search;
  final String sort;

  const LoadMoreInvoicesEvent({
    required this.invoiceType,
    this.direction,
    this.filters,
    this.perPage = 10,
    this.search = '',
    this.sort = '',
  });

  @override
  List<Object?> get props => [invoiceType, direction, filters, perPage, search, sort];
}

