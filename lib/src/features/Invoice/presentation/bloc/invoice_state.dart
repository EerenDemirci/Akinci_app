part of 'invoice_bloc.dart';

abstract class InvoiceState extends Equatable {
  const InvoiceState();

  @override
  List<Object?> get props => [];
}

class InvoiceInitial extends InvoiceState {}

class InvoiceLoading extends InvoiceState {}

class InvoiceLoaded extends InvoiceState {
  final List<InvoicePurchaseModel> invoices;
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final InvoiceListType invoiceType;
  final bool hasMore;
  final bool isLoadingMore;

  const InvoiceLoaded({
    required this.invoices,
    this.currentPage = 1,
    this.totalPages = 1,
    this.totalItems = 0,
    required this.invoiceType,
    this.hasMore = false,
    this.isLoadingMore = false,
  });

  @override
  List<Object?> get props => [invoices, currentPage, totalPages, totalItems, invoiceType, hasMore, isLoadingMore];

  InvoiceLoaded copyWith({
    List<InvoicePurchaseModel>? invoices,
    int? currentPage,
    int? totalPages,
    int? totalItems,
    InvoiceListType? invoiceType,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return InvoiceLoaded(
      invoices: invoices ?? this.invoices,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      totalItems: totalItems ?? this.totalItems,
      invoiceType: invoiceType ?? this.invoiceType,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class InvoiceError extends InvoiceState {
  final String message;
  final InvoiceListType invoiceType;

  const InvoiceError({
    required this.message,
    required this.invoiceType,
  });

  @override
  List<Object?> get props => [message, invoiceType];
}

