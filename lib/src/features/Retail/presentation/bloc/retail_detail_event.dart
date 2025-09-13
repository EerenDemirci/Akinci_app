part of 'retail_detail_bloc.dart';

abstract class RetailDetailEvent extends Equatable {
  const RetailDetailEvent();

  @override
  List<Object?> get props => [];
}

class LoadRetailDetailEvent extends RetailDetailEvent {
  final int saleId;

  const LoadRetailDetailEvent({required this.saleId});

  @override
  List<Object?> get props => [saleId];
}

class RefreshRetailDetailEvent extends RetailDetailEvent {
  final int saleId;

  const RefreshRetailDetailEvent({required this.saleId});

  @override
  List<Object?> get props => [saleId];
}
