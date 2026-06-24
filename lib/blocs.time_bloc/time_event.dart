import 'package:equatable/equatable.dart';

abstract class TimeEvent extends Equatable {
  const TimeEvent();

  @override
  List<Object?> get props => [];
}

class StartEvent extends TimeEvent {
  const StartEvent();
}

class PauseEvent extends TimeEvent {
  const PauseEvent();
}

class ResetEvent extends TimeEvent {
  const ResetEvent();
}