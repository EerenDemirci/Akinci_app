part of 'retail_bloc.dart';

abstract class RetailState extends Equatable {
  const RetailState();

  @override
  List<Object?> get props => [];
}

class RetailInitial extends RetailState {}

class RetailLoading extends RetailState {}

class RetailLoaded extends RetailState {
  final List<ListRetailSalesModel> sales;
  final int currentPage;
  final int totalPages;
  final int totalItems;

  const RetailLoaded({
    required this.sales,
    this.currentPage = 1,
    this.totalPages = 1,
    this.totalItems = 0,
  });

  @override
  List<Object?> get props => [sales, currentPage, totalPages, totalItems];

  RetailLoaded copyWith({
    List<ListRetailSalesModel>? sales,
    int? currentPage,
    int? totalPages,
    int? totalItems,
  }) {
    return RetailLoaded(
      sales: sales ?? this.sales,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      totalItems: totalItems ?? this.totalItems,
    );
  }
}

class RetailError extends RetailState {
  final String message;

  const RetailError({required this.message});

  @override
  List<Object?> get props => [message];
}
