import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fyp2/data/models/user_profile_model.dart';
import 'package:fyp2/data/services/user_profile_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  _EditProfileScreenState createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late UserProfile _userProfile;
  bool _isLoading = true;

  // Form field controllers
  late TextEditingController _weightController;
  late TextEditingController _healthConditionsController;

  // Dropdown values
  String? _selectedWeightUnit;
  String? _selectedFitnessGoal;
  String? _selectedExperienceLevel;
  String? _selectedGender;

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      final profile = await Provider.of<UserProfileService>(context, listen: false).getUserProfile(user.uid);
      setState(() {
        _userProfile = profile ?? UserProfile(uid: user.uid, email: user.email!);
        _weightController = TextEditingController(text: _userProfile.weight?.toString() ?? '');
        _healthConditionsController = TextEditingController(text: _userProfile.healthConditions ?? '');
        _selectedWeightUnit = _userProfile.weightUnit ?? 'kg';
        _selectedFitnessGoal = _userProfile.fitnessGoal;
        _selectedExperienceLevel = _userProfile.experienceLevel;
        _selectedGender = _userProfile.gender;
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _weightController.dispose();
    _healthConditionsController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        final updatedProfile = _userProfile.copyWith(
          weight: double.tryParse(_weightController.text),
          weightUnit: _selectedWeightUnit,
          fitnessGoal: _selectedFitnessGoal,
          experienceLevel: _selectedExperienceLevel,
          gender: _selectedGender,
          healthConditions: _healthConditionsController.text.isNotEmpty ? _healthConditionsController.text : null,
        );

        await Provider.of<UserProfileService>(context, listen: false).updateUserProfile(updatedProfile);
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile Updated!')));
          Navigator.of(context).pop();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error saving profile: $e')));
          setState(() => _isLoading = false);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Your Profile')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  // Weight
                  TextFormField(
                    controller: _weightController,
                    decoration: const InputDecoration(labelText: 'Weight'),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: _selectedWeightUnit,
                    decoration: const InputDecoration(labelText: 'Weight Unit'),
                    items: ['kg', 'lbs'].map((unit) => DropdownMenuItem(value: unit, child: Text(unit))).toList(),
                    onChanged: (value) => setState(() => _selectedWeightUnit = value),
                  ),
                  const SizedBox(height: 24),

                  // Gender
                  DropdownButtonFormField<String>(
                    value: _selectedGender,
                    decoration: const InputDecoration(labelText: 'Gender'),
                    items: ['Male', 'Female', 'Other', 'Prefer not to say'].map((gender) => DropdownMenuItem(value: gender, child: Text(gender))).toList(),
                    onChanged: (value) => setState(() => _selectedGender = value),
                  ),
                  const SizedBox(height: 24),

                  // Fitness Goal
                  DropdownButtonFormField<String>(
                    value: _selectedFitnessGoal,
                    decoration: const InputDecoration(labelText: 'Primary Fitness Goal'),
                    items: ['Lose Weight', 'Build Muscle', 'Improve Endurance', 'Maintain Fitness'].map((goal) => DropdownMenuItem(value: goal, child: Text(goal))).toList(),
                    onChanged: (value) => setState(() => _selectedFitnessGoal = value),
                  ),
                  const SizedBox(height: 24),

                  // Experience Level
                  DropdownButtonFormField<String>(
                    value: _selectedExperienceLevel,
                    decoration: const InputDecoration(labelText: 'Experience Level'),
                    items: ['Beginner', 'Intermediate', 'Advanced'].map((level) => DropdownMenuItem(value: level, child: Text(level))).toList(),
                    onChanged: (value) => setState(() => _selectedExperienceLevel = value),
                  ),
                  const SizedBox(height: 24),

                  // Health Conditions
                  TextFormField(
                    controller: _healthConditionsController,
                    decoration: const InputDecoration(
                      labelText: 'Pre-existing Health Conditions (optional)',
                      hintText: 'e.g., Asthma, previous knee injury',
                    ),
                    maxLines: 3,
                  ),
                    const SizedBox(height: 32),

                  // Save Button
                  ElevatedButton(
                    onPressed: _saveProfile,
                    child: const Text('Save Profile'),
                  ),
                ],
              ),
            ),
    );
  }
}
