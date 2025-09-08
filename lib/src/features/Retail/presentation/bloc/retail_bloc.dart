import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'retail_event.dart';
part 'retail_state.dart';

class RetailBloc extends Bloc<RetailEvent, RetailState> {
  RetailBloc() : super(RetailInitial()) {
    on<RetailEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
