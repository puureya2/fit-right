import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:fyp2/firebase_options.dart';
import 'package:fyp2/data/services/ai_parser_service.dart';
import 'package:fyp2/data/services/ai_service.dart';
import 'package:fyp2/data/repositories/auth_repository.dart';
import 'package:fyp2/features/auth/application/auth_controller.dart';
import 'package:fyp2/features/auth/presentation/auth_wrapper.dart';
import 'package:fyp2/data/services/user_profile_service.dart';
import 'package:fyp2/data/services/workout_session_service.dart'; // Import WorkoutSessionService
import 'package:fyp2/features/onboarding/onboarding_screen.dart'; // Import the new onboarding screen
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<AiService>(
          create: (_) => AiService(),
        ),
        Provider<AiParserService>(
          create: (_) => AiParserService(),
        ),
        Provider<AuthRepository>(
          create: (_) => AuthRepository(),
        ),
        ChangeNotifierProvider<AuthController>(
          create: (context) => AuthController(
            authRepository: Provider.of<AuthRepository>(context, listen: false),
          ),
        ),
        Provider<UserProfileService>(
          create: (_) => UserProfileService(),
        ),
        Provider<WorkoutSessionService>(
          create: (_) => WorkoutSessionService(),
        ),
      ],
      child: MaterialApp(
        title: 'Fit-right: AI Gym Buddy', // Updated App Title
        theme: ThemeData(
          primarySwatch: Colors.deepPurple, // A more fitness-app-like color
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: const OnboardingScreen(), // Set OnboardingScreen as the home
      ),
    );
  }
}
