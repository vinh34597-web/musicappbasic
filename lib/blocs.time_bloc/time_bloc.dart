import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:bloc_clock/blocs.time_bloc/time_event.dart';
import 'package:bloc_clock/blocs.time_bloc/time_state.dart';

class TimeBloc extends Bloc<TimeEvent, TimeState> {
  final int initialDuration;
  late int _remainingTime;
  Timer? _timer;

  TimeBloc({this.initialDuration = 60}) : super(InitialState(initialDuration)) {
    _remainingTime = initialDuration;

    on<StartEvent>(_onStart);
    on<PauseEvent>(_onPause);
    on<ResetEvent>(_onReset);
    on<_TickEvent>(_onTick);
  }

  void _onStart(StartEvent event, Emitter<TimeState> emit) {
    if (_timer != null) return;

    if (_remainingTime == 0) {
      _remainingTime = initialDuration;
    }

    emit(RunningState(_remainingTime));

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      add(const _TickEvent());
    });
  }

  void _onPause(PauseEvent event, Emitter<TimeState> emit) {
    _timer?.cancel();
    _timer = null;
    emit(PausedState(_remainingTime));
  }

  void _onReset(ResetEvent event, Emitter<TimeState> emit) {
    _timer?.cancel();
    _timer = null;
    _remainingTime = initialDuration;
    emit(InitialState(_remainingTime));
  }

  void _onTick(_TickEvent event, Emitter<TimeState> emit) {
    if (_remainingTime <= 1) {
      _timer?.cancel();
      _timer = null;
      _remainingTime = 0;
      emit(const CompleteState());
    } else {
      _remainingTime--;
      emit(RunningState(_remainingTime));
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}

class _TickEvent extends TimeEvent {
  const _TickEvent();
}