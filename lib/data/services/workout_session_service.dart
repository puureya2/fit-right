import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fyp2/data/models/workout_session_model.dart';

class WorkoutSessionService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveWorkoutSession(WorkoutSession session) async {
    await _firestore.collection('workoutSessions').add(session.toFirestore());
  }

  Future<List<WorkoutSession>> getWorkoutSessions(String userId) async {
    final snapshot = await _firestore
        .collection('workoutSessions')
        .where('userId', isEqualTo: userId)
        .orderBy('dateCompleted', descending: true)
        .get();

    return snapshot.docs.map((doc) => WorkoutSession.fromFirestore(doc as DocumentSnapshot<Map<String, dynamic>>)).toList();
  }
}
