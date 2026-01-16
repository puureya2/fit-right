import 'package:fyp2/data/models/exercise_model.dart';
import 'package:fyp2/data/models/workout_model.dart';

class WorkoutService {
  List<Workout> getWorkouts() {
    // This is a placeholder for fetching workouts from a database like Firestore
    return [
      Workout(
        name: 'Full Body Beginner',
        description: 'A great workout for those new to fitness.',
        exercises: [
          Exercise(name: 'Squats', description: 'A lower body exercise.', sets: 3, reps: 10, duration: const Duration(minutes: 5)),
          Exercise(name: 'Push-ups', description: 'An upper body exercise.', sets: 3, reps: 10, duration: const Duration(minutes: 5)),
          Exercise(name: 'Plank', description: 'A core stability exercise.', sets: 3, reps: 1, duration: const Duration(seconds: 30)),
        ],
      ),
      Workout(
        name: 'Upper Body Strength',
        description: 'Focus on building upper body strength.',
        exercises: [
          Exercise(name: 'Pull-ups', description: 'A challenging back and bicep exercise.', sets: 3, reps: 5, duration: const Duration(minutes: 7)),
          Exercise(name: 'Bench Press', description: 'A chest, shoulder, and triceps exercise.', sets: 3, reps: 8, duration: const Duration(minutes: 10)),
          Exercise(name: 'Overhead Press', description: 'A shoulder-focused exercise.', sets: 3, reps: 8, duration: const Duration(minutes: 8)),
        ],
      ),
      Workout(
        name: 'Core & Cardio',
        description: 'A mix of core exercises and cardio to get your heart rate up.',
        exercises: [
          Exercise(name: 'Jumping Jacks', description: 'A full body cardio exercise.', sets: 1, reps: 1, duration: const Duration(minutes: 3)),
          Exercise(name: 'Crunches', description: 'An abdominal exercise.', sets: 3, reps: 15, duration: const Duration(minutes: 5)),
          Exercise(name: 'Bicycle Kicks', description: 'A core exercise targeting the obliques.', sets: 3, reps: 20, duration: const Duration(minutes: 5)),
          Exercise(name: 'Burpees', description: 'A full body cardio and strength exercise.', sets: 3, reps: 10, duration: const Duration(minutes: 7)),
        ],
      ),
    ];
  }
}
