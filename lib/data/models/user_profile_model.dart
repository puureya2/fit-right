import 'package:cloud_firestore/cloud_firestore.dart';

class UserProfile {
  final String uid;
  final String email;
  double? weight;
  String? weightUnit;
  String? fitnessGoal;
  String? experienceLevel;
  String? gender;
  String? healthConditions; // New field

  UserProfile({
    required this.uid,
    required this.email,
    this.weight,
    this.weightUnit,
    this.fitnessGoal,
    this.experienceLevel,
    this.gender,
    this.healthConditions, // New field
  });

  factory UserProfile.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();
    return UserProfile(
      uid: doc.id,
      email: data?['email'] as String,
      weight: (data?['weight'] as num?)?.toDouble(),
      weightUnit: data?['weightUnit'] as String?,
      fitnessGoal: data?['fitnessGoal'] as String?,
      experienceLevel: data?['experienceLevel'] as String?,
      gender: data?['gender'] as String?,
      healthConditions: data?['healthConditions'] as String?, // New field
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      if (weight != null) 'weight': weight,
      if (weightUnit != null) 'weightUnit': weightUnit,
      if (fitnessGoal != null) 'fitnessGoal': fitnessGoal,
      if (experienceLevel != null) 'experienceLevel': experienceLevel,
      if (gender != null) 'gender': gender,
      if (healthConditions != null) 'healthConditions': healthConditions, // New field
    };
  }

  UserProfile copyWith({
    String? uid,
    String? email,
    double? weight,
    String? weightUnit,
    String? fitnessGoal,
    String? experienceLevel,
    String? gender,
    String? healthConditions, // New field
  }) {
    return UserProfile(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      weight: weight ?? this.weight,
      weightUnit: weightUnit ?? this.weightUnit,
      fitnessGoal: fitnessGoal ?? this.fitnessGoal,
      experienceLevel: experienceLevel ?? this.experienceLevel,
      gender: gender ?? this.gender,
      healthConditions: healthConditions ?? this.healthConditions, // New field
    );
  }
}