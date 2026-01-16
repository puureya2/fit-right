import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fyp2/features/auth/application/auth_controller.dart';
import 'package:fyp2/features/auth/presentation/login_screen.dart';
import 'package:fyp2/features/auth/presentation/registration_screen.dart';
import 'package:fyp2/home/main_screen.dart'; // Import MainScreen

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  _AuthWrapperState createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool showLoginPage = true;

  void togglePage() {
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: Provider.of<AuthController>(context).userChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        } else if (snapshot.hasData && snapshot.data != null) {
          // User is logged in
          return const MainScreen(); // Navigate to MainScreen
        } else {
          // User is not logged in
          if (showLoginPage) {
            return LoginScreen(onRegisterTap: togglePage);
          } else {
            return RegistrationScreen(onLoginTap: togglePage);
          }
        }
      },
    );
  }
}
