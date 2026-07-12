import 'package:cloud_firestore/cloud_firestore.dart';

class HotelModel {
  final String id;
  final String universityId;
  final String hotelName;
  final String address;
  final String phone;
  final String whatsapp;
  final String description;
  final String image;
  final String menuImage;
  final String openTime;
  final String closeTime;
  final bool featured;

  HotelModel({
    required this.id,
    required this.universityId,
    required this.hotelName,
    required this.address,
    required this.phone,
    required this.whatsapp,
    required this.description,
    required this.image,
    required this.menuImage,
    required this.openTime,
    required this.closeTime,
    required this.featured,
  });

  factory HotelModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return HotelModel(
      id: doc.id,
      universityId: data['universityId'] ?? '',
      hotelName: data['hotelName'] ?? '',
      address: data['address'] ?? '',
      phone: data['phone'] ?? '',
      whatsapp: data['whatsapp'] ?? '',
      description: data['description'] ?? '',
      image: data['image'] ?? '',
      menuImage: data['menuImage'] ?? '',
      openTime: data['openTime'] ?? '',
      closeTime: data['closeTime'] ?? '',
      featured: data['featured'] ?? false,
    );
  }
}