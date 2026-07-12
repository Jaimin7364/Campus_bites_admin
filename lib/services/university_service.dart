import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/university_model.dart';

class UniversityService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<UniversityModel>> getUniversities() async {
    final snapshot = await _firestore.collection('universities').get();

    return snapshot.docs
        .map((doc) => UniversityModel.fromFirestore(doc))
        .toList();
  }

  Future<int> getUniversityCount() async {
    final snapshot = await _firestore.collection('universities').get();
    return snapshot.docs.length;
  }

  Future<void> addUniversity({
    required String name,
    required String city,
    String image = '',
  }) async {
    await _firestore.collection('universities').add({
      "name": name,
      "city": city,
      "image": image,
    });
  }

  Future<void> updateUniversity({
    required String id,
    required String name,
    required String city,
    String image = '',
  }) async {
    await _firestore.collection('universities').doc(id).update({
      "name": name,
      "city": city,
      "image": image,
    });
  }

  Future<void> deleteUniversity(String id) async {
    await _firestore.collection('universities').doc(id).delete();
  }
}