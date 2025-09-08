part of 'retail_bloc.dart';

abstract class RetailState extends Equatable {
  const RetailState();  

  @override
  List<Object> get props => [];
}
class RetailInitial extends RetailState {}
