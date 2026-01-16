import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fyp2/data/models/workout_model.dart';
import 'package:fyp2/data/models/workout_session_model.dart';
import 'package:fyp2/data/services/workout_session_service.dart';

class StartWorkoutScreen extends StatefulWidget {
  final Workout workout;

  const StartWorkoutScreen({super.key, required this.workout});

  @override
  _StartWorkoutScreenState createState() => _StartWorkoutScreenState();
}

class _StartWorkoutScreenState extends State<StartWorkoutScreen> {
  int _currentExerciseIndex = 0;
  Timer? _timer;
  int _elapsedSeconds = 0;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _elapsedSeconds++;
      });
    });
  }

  void _nextExercise() {
    if (_currentExerciseIndex < widget.workout.exercises.length - 1) {
      setState(() {
        _currentExerciseIndex++;
      });
    } else {
      _finishWorkout();
    }
  }

  void _finishWorkout() async {
    _timer?.cancel();
    print("Finish workout started...");

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      print("Error: User is not logged in.");
      return;
    }

    final session = WorkoutSession(
      userId: user.uid,
      workoutName: widget.workout.name,
      dateCompleted: DateTime.now(),
      duration: Duration(seconds: _elapsedSeconds),
    );

    try {
      final workoutSessionService = Provider.of<WorkoutSessionService>(context, listen: false);
      print("Saving workout session to Firestore...");
      await workoutSessionService.saveWorkoutSession(session);
      print("Workout session saved successfully.");

      if (!mounted) return; // Check if the widget is still in the tree

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Workout complete! Well done!')),
      );
      Navigator.of(context).pop();
      print("Navigated back.");
    } catch (e) {
      print("Error finishing workout: $e");
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error saving workout: $e')),
      );
    }
  }

  String _formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(d.inMinutes.remainder(60));
    final seconds = twoDigits(d.inSeconds.remainder(60));
    return "${twoDigits(d.inHours)}:$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    final currentExercise = widget.workout.exercises[_currentExerciseIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.workout.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Text(
                  'Exercise ${_currentExerciseIndex + 1}/${widget.workout.exercises.length}',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 20),
                Text(
                  currentExercise.name,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 10),
                Text(
                  '${currentExercise.sets} sets of ${currentExercise.reps} reps',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 20),
                Text(
                  currentExercise.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            Column(
              children: [
                Text(
                  _formatDuration(Duration(seconds: _elapsedSeconds)),
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _nextExercise,
                  child: Text(_currentExerciseIndex < widget.workout.exercises.length - 1
                      ? 'Next Exercise'
                      : 'Finish Workout'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
