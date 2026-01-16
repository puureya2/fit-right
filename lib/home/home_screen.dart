import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import for currentUser
import 'package:fyp2/data/services/user_profile_service.dart';
import 'package:fyp2/data/models/user_profile_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProfileService = Provider.of<UserProfileService>(context);
    final firebaseUser = FirebaseAuth.instance.currentUser; // Get current Firebase user

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: firebaseUser == null
          ? const Center(child: Text('Please log in to see your personalized home screen.'))
          : FutureBuilder<UserProfile?>(
              future: userProfileService.getUserProfile(firebaseUser.uid),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data == null) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Welcome, ${firebaseUser.email}!'),
                        const SizedBox(height: 20),
                        const Text('No profile data found. Update your weight in chat!'),
                      ],
                    ),
                  );
                } else {
                  final userProfile = snapshot.data!;
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Welcome back, ${userProfile.email}!'),
                        const SizedBox(height: 10),
                        Text(userProfile.weight != null && userProfile.weightUnit != null
                            ? 'Your current weight: ${userProfile.weight} ${userProfile.weightUnit}'
                            : 'Weight not set. Update in chat!'),
                        const SizedBox(height: 20),
                        const Text('Get started by exploring workouts or chatting with the AI.'),
                      ],
                    ),
                  );
                }
              },
            ),
    );
  }
}
