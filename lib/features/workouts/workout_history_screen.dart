import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fyp2/data/models/workout_session_model.dart';
import 'package:fyp2/data/services/workout_session_service.dart';

class WorkoutHistoryScreen extends StatelessWidget {
  const WorkoutHistoryScreen({super.key});

  String _formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(d.inMinutes.remainder(60));
    final seconds = twoDigits(d.inSeconds.remainder(60));
    return "${twoDigits(d.inHours)}h ${minutes}m ${seconds}s";
  }

  @override
  Widget build(BuildContext context) {
    final workoutSessionService = Provider.of<WorkoutSessionService>(context);
    final firebaseUser = FirebaseAuth.instance.currentUser;

    if (firebaseUser == null) {
      return const Center(child: Text('Please log in to view workout history.'));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Workout History'),
      ),
      body: FutureBuilder<List<WorkoutSession>>(
        future: workoutSessionService.getWorkoutSessions(firebaseUser.uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No workout sessions found.'));
          } else {
            final sessions = snapshot.data!;
            return ListView.builder(
              itemCount: sessions.length,
              itemBuilder: (context, index) {
                final session = sessions[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                  child: ListTile(
                    title: Text(session.workoutName),
                    subtitle: Text(
                      '${session.dateCompleted.toLocal().day}/${session.dateCompleted.toLocal().month}/${session.dateCompleted.toLocal().year} - ${_formatDuration(session.duration)}',
                    ),
                    // You can add more details or an onTap for further details if needed
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
