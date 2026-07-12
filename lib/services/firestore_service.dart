import 'package:bunk_bites_admin/models/hotel_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/university_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ==========================
  // Dashboard Counts
  // ==========================

  Future<int> getUniversityCount() async {
    final snapshot = await _firestore.collection('universities').get();
    return snapshot.docs.length;
  }

  Future<int> getHotelCount() async {
    final snapshot = await _firestore.collection('hotels').get();
    return snapshot.docs.length;
  }

  Future<int> getFeaturedHotelCount() async {
    final snapshot = await _firestore
        .collection('hotels')
        .where('featured', isEqualTo: true)
        .get();

    return snapshot.docs.length;
  }

  // ==========================
  // Universities
  // ==========================

  Future<List<UniversityModel>> getUniversities() async {
    final snapshot = await _firestore.collection('universities').get();

    return snapshot.docs
        .map((doc) => UniversityModel.fromFirestore(doc))
        .toList();
  }

  Future<void> addUniversity({
    required String name,
    required String city,
    String image = '',
  }) async {
    await _firestore.collection('universities').add({
      'name': name.trim(),
      'city': city.trim(),
      'image': image,
    });
  }

  Future<void> updateUniversity({
    required String id,
    required String name,
    required String city,
    String image = '',
  }) async {
    await _firestore.collection('universities').doc(id).update({
      'name': name.trim(),
      'city': city.trim(),
      'image': image,
    });
  }

  Future<void> deleteUniversity(String id) async {
    await _firestore.collection('universities').doc(id).delete();
  }

  // ==========================
// Hotels
// ==========================

Future<List<HotelModel>> getHotels() async {
  final snapshot = await _firestore.collection('hotels').get();

  return snapshot.docs
      .map((doc) => HotelModel.fromFirestore(doc))
      .toList();
}

Future<void> addHotel({
  required String universityId,
  required String hotelName,
  required String address,
  required String phone,
  required String whatsapp,
  required String description,
  required String openTime,
  required String closeTime,
  required bool featured,
  String image = '',
  String menuImage = '',
}) async {
  await _firestore.collection('hotels').add({
    'universityId': universityId,
    'hotelName': hotelName,
    'address': address,
    'phone': phone,
    'whatsapp': whatsapp,
    'description': description,
    'image': image,
    'menuImage': menuImage,
    'openTime': openTime,
    'closeTime': closeTime,
    'featured': featured,
  });
}

Future<void> deleteHotel(String id) async {
  await _firestore.collection('hotels').doc(id).delete();
}
}