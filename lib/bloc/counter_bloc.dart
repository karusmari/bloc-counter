import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_event.dart';


class CounterBloc extends Bloc<CounterEvent, int> {
  CounterBloc() : super(0) { 
    on<CounterEvent>((event, emit) {
      if (event == CounterEvent.increment) {
        emit(state + 1); 
      } else if (event == CounterEvent.decrement) {
        emit(state - 1); 
      }
    });
  }
}

// The CounterBloc extends Bloc and takes CounterEvent as the event type and int as the state type.
// The initial state is set to 0 in the constructor.
// The on<CounterEvent> method is used to handle incoming events.
// When an increment event is received, the state is updated by adding 1.
// When a decrement event is received, the state is updated by subtracting 1.