import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fyp2/features/auth/application/auth_controller.dart';
import 'package:fyp2/data/services/user_profile_service.dart';
import 'package:fyp2/data/models/user_profile_model.dart';
import 'package:url_launcher/url_launcher.dart'; // Import url_launcher

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _sendFeedbackEmail(BuildContext context) async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: 'kevinnanashe@gmail.com',
      query: 'subject=Fit-right Feedback',
    );

    try {
      if (await canLaunchUrl(emailLaunchUri)) {
        await launchUrl(emailLaunchUri);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not launch email client.')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('An error occurred: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authController = Provider.of<AuthController>(context);
    final userProfileService = Provider.of<UserProfileService>(context);
    final firebaseUser = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authController.signOut();
            },
            tooltip: 'Sign Out',
          ),
        ],
      ),
      body: firebaseUser == null
          ? const Center(child: Text('Not logged in'))
          : FutureBuilder<UserProfile?>(
              future: userProfileService.getUserProfile(firebaseUser.uid),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else {
                  final userProfile = snapshot.data;
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 20),
                        Text(
                          'Welcome, ${userProfile?.email ?? firebaseUser.email}!',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          userProfile?.weight != null && userProfile?.weightUnit != null
                              ? 'Your current weight: ${userProfile!.weight} ${userProfile.weightUnit}'
                              : 'Weight not set. Update in chat!',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 40),
                        const Divider(),
                        Card(
                          child: ListTile(
                            leading: const Icon(Icons.feedback),
                            title: const Text('Send Feedback'),
                            trailing: const Icon(Icons.arrow_forward_ios),
                            onTap: () => _sendFeedbackEmail(context),
                          ),
                        ),
                        const Divider(),
                      ],
                    ),
                  );
                }
              },
            ),
    );
  }
}
