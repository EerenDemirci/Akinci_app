part of 'retail_detail_bloc.dart';

abstract class RetailDetailState extends Equatable {
  const RetailDetailState();

  @override
  List<Object?> get props => [];
}

class RetailDetailInitial extends RetailDetailState {}

class RetailDetailLoading extends RetailDetailState {}

class RetailDetailLoaded extends RetailDetailState {
  final RetailSalesDetailModel saleDetail;

  const RetailDetailLoaded({required this.saleDetail});

  @override
  List<Object?> get props => [saleDetail];
}

class RetailDetailError extends RetailDetailState {
  final String message;

  const RetailDetailError({required this.message});

  @override
  List<Object?> get props => [message];
}
