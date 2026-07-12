import 'package:cloud_firestore/cloud_firestore.dart';

class UniversityModel {
  final String id;
  final String name;
  final String city;
  final String image;

  UniversityModel({
    required this.id,
    required this.name,
    required this.city,
    required this.image,
  });

  factory UniversityModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return UniversityModel(
      id: doc.id,
      name: data['name'] ?? '',
      city: data['city'] ?? '',
      image: data['image'] ?? '',
    );
  }
}