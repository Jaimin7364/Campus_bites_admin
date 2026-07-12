import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  final FirebaseStorage storage = FirebaseStorage.instance;

  Future<String> uploadImage({
    required Uint8List bytes,
    required String folder,
    required String fileName,
  }) async {
    final ref = storage.ref("$folder/$fileName");

    await ref.putData(bytes);

    return await ref.getDownloadURL();
  }

  Future<void> deleteImage(String imageUrl) async {
  if (imageUrl.isEmpty) return;

  try {
    await FirebaseStorage.instance.refFromURL(imageUrl).delete();
  } catch (e) {
    print(e);
  }
}
}