import 'package:equatable/equatable.dart';

abstract class TimeState extends Equatable {
  final int timeDuration;

  const TimeState(this.timeDuration);

  @override
  List<Object?> get props => [timeDuration];
}

class InitialState extends TimeState {
  const InitialState(int timeDuration) : super(timeDuration);
}

class RunningState extends TimeState {
  const RunningState(int timeDuration) : super(timeDuration);
}

class PausedState extends TimeState {
  const PausedState(int timeDuration) : super(timeDuration);
}

class CompleteState extends TimeState {
  const CompleteState() : super(0);
}