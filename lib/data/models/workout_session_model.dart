import 'package:cloud_firestore/cloud_firestore.dart';

class WorkoutSession {
  final String userId;
  final String workoutName;
  final DateTime dateCompleted;
  final Duration duration;
  // We can add more details later, like reps/weight for each exercise

  WorkoutSession({
    required this.userId,
    required this.workoutName,
    required this.dateCompleted,
    required this.duration,
  });

  // Factory constructor for creating a WorkoutSession from a Firestore document
  factory WorkoutSession.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return WorkoutSession(
      userId: data['userId'] as String,
      workoutName: data['workoutName'] as String,
      dateCompleted: (data['dateCompleted'] as Timestamp).toDate(),
      duration: Duration(seconds: data['duration'] as int),
    );
  }

  // Method for converting a WorkoutSession into a Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'workoutName': workoutName,
      'dateCompleted': Timestamp.fromDate(dateCompleted),
      'duration': duration.inSeconds,
    };
  }
}
