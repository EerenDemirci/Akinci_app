import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'fastsale_event.dart';
part 'fastsale_state.dart';

class FastsaleBloc extends Bloc<FastsaleEvent, FastsaleState> {
  FastsaleBloc() : super(FastsaleInitial()) {
    on<FastsaleEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
