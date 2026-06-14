import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:roadresq/core/constants/firebase_paths.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference get usersCollection => _firestore.collection(FirebasePaths.users);
  CollectionReference get serviceProvidersCollection => _firestore.collection(FirebasePaths.serviceProviders);
  CollectionReference get breakdownReportsCollection => _firestore.collection(FirebasePaths.breakdownReports);
  CollectionReference get emergencyAlertsCollection => _firestore.collection(FirebasePaths.emergencyAlerts);

  Future<DocumentReference> createUserProfile(Map<String, dynamic> data) async {
    return await usersCollection.add(data);
  }

  Future<void> updateUserProfile(String uid, Map<String, dynamic> data) async {
    await usersCollection.doc(uid).set(data, SetOptions(merge: true));
  }
}
