import 'package:bloc_clock/blocs.time_bloc/time_bloc.dart';
import 'package:bloc_clock/blocs.time_bloc/time_event.dart';
import 'package:bloc_clock/blocs.time_bloc/time_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => TimeBloc(initialDuration: 60),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TimerPage(),
    );
  }
}

class TimerPage extends StatelessWidget {
  const TimerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Countdown Timer"),
      ),
      body: Center(
        child: BlocBuilder<TimeBloc, TimeState>(
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${state.timeDuration}',
                  style: const TextStyle(
                    fontSize: 80,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 40),

                // Running -> Pause + Reset
                if (state is RunningState)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        iconSize: 50,
                        onPressed: () {
                          context.read<TimeBloc>().add(
                            const PauseEvent(),
                          );
                        },
                        icon: const Icon(Icons.pause),
                      ),
                      const SizedBox(width: 20),
                      IconButton(
                        iconSize: 50,
                        onPressed: () {
                          context.read<TimeBloc>().add(
                            const ResetEvent(),
                          );
                        },
                        icon: const Icon(Icons.restart_alt),
                      ),
                    ],
                  )

                // Initial, Pause, Complete -> Play
                else
                  IconButton(
                    iconSize: 60,
                    onPressed: () {
                      context.read<TimeBloc>().add(
                        const StartEvent(),
                      );
                    },
                    icon: const Icon(Icons.play_arrow),
                  ),

                if (state is CompleteState)
                  const Padding(
                    padding: EdgeInsets.only(top: 20),
                    child: Text(
                      'Completed!',
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.red,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}