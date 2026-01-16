import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fyp2/data/models/user_profile_model.dart';

class UserProfileService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveUserProfile(UserProfile userProfile) async {
    await _firestore.collection('userProfiles').doc(userProfile.uid).set(userProfile.toFirestore());
  }

  Future<UserProfile?> getUserProfile(String uid) async {
    final doc = await _firestore.collection('userProfiles').doc(uid).get();
    if (doc.exists) {
      return UserProfile.fromFirestore(doc);
    }
    return null;
  }

  Future<void> updateUserProfile(UserProfile userProfile) async {
    await _firestore.collection('userProfiles').doc(userProfile.uid).set(userProfile.toFirestore(), SetOptions(merge: true));
  }
}
