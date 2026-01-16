import 'package:flutter/material.dart';
import 'package:fyp2/data/models/workout_model.dart';
import 'package:fyp2/data/services/workout_service.dart';
import 'package:fyp2/features/workouts/workout_details_screen.dart';

class WorkoutsScreen extends StatelessWidget {
  const WorkoutsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final WorkoutService workoutService = WorkoutService();
    final List<Workout> workouts = workoutService.getWorkouts();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Workouts'),
      ),
      body: ListView.builder(
        itemCount: workouts.length,
        itemBuilder: (context, index) {
          final workout = workouts[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            child: ListTile(
              title: Text(workout.name),
              subtitle: Text(workout.description),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => WorkoutDetailsScreen(workout: workout),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
