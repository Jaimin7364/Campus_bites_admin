import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/hotel_model.dart';

class HotelService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<HotelModel>> getHotels() async {
    final snapshot = await _firestore.collection('hotels').get();

    return snapshot.docs
        .map((doc) => HotelModel.fromFirestore(doc))
        .toList();
  }

  Future<int> getHotelCount() async {
    final snapshot = await _firestore.collection('hotels').get();
    return snapshot.docs.length;
  }

  Future<int> getFeaturedHotelCount() async {
    final snapshot = await _firestore
        .collection('hotels')
        .where("featured", isEqualTo: true)
        .get();

    return snapshot.docs.length;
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
      "universityId": universityId,
      "hotelName": hotelName,
      "address": address,
      "phone": phone,
      "whatsapp": whatsapp,
      "description": description,
      "openTime": openTime,
      "closeTime": closeTime,
      "featured": featured,
      "image": image,
      "menuImage": menuImage,
    });
  }

  Future<void> updateHotel({
    required String id,
    required String universityId,
    required String hotelName,
    required String address,
    required String phone,
    required String whatsapp,
    required String description,
    required String openTime,
    required String closeTime,
    required bool featured,
    required String image,
    required String menuImage,
  }) async {
    await _firestore.collection('hotels').doc(id).update({
      "universityId": universityId,
      "hotelName": hotelName,
      "address": address,
      "phone": phone,
      "whatsapp": whatsapp,
      "description": description,
      "openTime": openTime,
      "closeTime": closeTime,
      "featured": featured,
      "image": image,
      "menuImage": menuImage,
    });
  }

  Future<void> deleteHotel(String id) async {
    await _firestore.collection('hotels').doc(id).delete();
  }
}