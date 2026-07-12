import 'package:bunk_bites_admin/services/hotel_service.dart';
import 'package:flutter/material.dart';

import '../../models/university_model.dart';
import '../../services/firestore_service.dart';
import 'dart:typed_data';
import 'package:image_picker/image_picker.dart';



import '../../services/storage_service.dart';

class AddHotelScreen extends StatefulWidget {
  const AddHotelScreen({super.key});

  @override
  State<AddHotelScreen> createState() => _AddHotelScreenState();
}

class _AddHotelScreenState extends State<AddHotelScreen> {
  final HotelService hotelService = HotelService();
  final FirestoreService firestoreService = FirestoreService();
  String openTime = "";
  String closeTime = "";
  final StorageService storageService = StorageService();

Uint8List? hotelImage;
Uint8List? menuImage;

  bool featured = false;

  final _formKey = GlobalKey<FormState>();
  final ImagePicker picker = ImagePicker();


  final hotelNameController = TextEditingController();
  final addressController = TextEditingController();
  final phoneController = TextEditingController();
  final whatsappController = TextEditingController();
  final descriptionController = TextEditingController();

  List<UniversityModel> universities = [];

  UniversityModel? selectedUniversity;

  @override
  void initState() {
    super.initState();
    loadUniversities();
  }

  Future<void> loadUniversities() async {
    universities = await firestoreService.getUniversities();

    if (universities.isNotEmpty) {
      selectedUniversity = universities.first;
    }

    setState(() {});
  }


Future<Uint8List?> pickImage() async {
  final XFile? file = await picker.pickImage(
    source: ImageSource.gallery,
  );

  if (file == null) return null;

  return await file.readAsBytes();
}

  Future<void> pickTime(bool isOpenTime) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      final formatted =
          "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}";

      setState(() {
        if (isOpenTime) {
          openTime = formatted;
        } else {
          closeTime = formatted;
        }
      });
    }
  }

  @override
  void dispose() {
    hotelNameController.dispose();
    addressController.dispose();
    phoneController.dispose();
    whatsappController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Hotel")),
      body: universities.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    DropdownButtonFormField<UniversityModel>(
                      value: selectedUniversity,
                      decoration: const InputDecoration(
                        labelText: "University",
                        border: OutlineInputBorder(),
                      ),
                      items: universities.map((university) {
                        return DropdownMenuItem(
                          value: university,
                          child: Text(university.name),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedUniversity = value;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    TextFormField(
                      controller: hotelNameController,
                      decoration: const InputDecoration(
                        labelText: "Hotel Name",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextFormField(
                      controller: addressController,
                      decoration: const InputDecoration(
                        labelText: "Address",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextFormField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: "Phone",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextFormField(
                      controller: whatsappController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: "WhatsApp",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    TextFormField(
                      controller: descriptionController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: "Description",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: const BorderSide(color: Colors.grey),
                      ),
                      title: const Text("Opening Time"),
                      subtitle: Text(
                        openTime.isEmpty ? "Select Opening Time" : openTime,
                      ),
                      trailing: const Icon(Icons.access_time),
                      onTap: () => pickTime(true),
                    ),

                    const SizedBox(height: 20),

                    ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: const BorderSide(color: Colors.grey),
                      ),
                      title: const Text("Closing Time"),
                      subtitle: Text(
                        closeTime.isEmpty ? "Select Closing Time" : closeTime,
                      ),
                      trailing: const Icon(Icons.access_time),
                      onTap: () => pickTime(false),
                    ),

                    const SizedBox(height: 20),

                    SwitchListTile(
                      title: const Text("Featured Hotel"),
                      value: featured,
                      onChanged: (value) {
                        setState(() {
                          featured = value;
                        });
                      },
                    ),

                    const SizedBox(height: 30),

                    const SizedBox(height: 20),

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [

    const Text(
      "Hotel Image",
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
    ),

    const SizedBox(height: 10),

    if (hotelImage != null)
      ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.memory(
          hotelImage!,
          height: 180,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),

    const SizedBox(height: 10),

    SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: const Icon(Icons.image),
        label: Text(
          hotelImage == null
              ? "Choose Hotel Image"
              : "Change Hotel Image",
        ),
        onPressed: () async {
          hotelImage = await pickImage();
          setState(() {});
        },
      ),
    ),
  ],
),

const SizedBox(height: 20),

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [

    const Text(
      "Menu Image",
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
    ),

    const SizedBox(height: 10),

    if (menuImage != null)
      ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.memory(
          menuImage!,
          height: 180,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),

    const SizedBox(height: 10),

    SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: const Icon(Icons.menu_book),
        label: Text(
          menuImage == null
              ? "Choose Menu Image"
              : "Change Menu Image",
        ),
        onPressed: () async {
          menuImage = await pickImage();
          setState(() {});
        },
      ),
    ),
  ],
),

                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () async {

  if (selectedUniversity == null) return;

  String hotelImageUrl = "";
  String menuImageUrl = "";

  if (hotelImage != null) {
    hotelImageUrl = await storageService.uploadImage(
      bytes: hotelImage!,
      folder: "hotel_images",
      fileName: "${DateTime.now().millisecondsSinceEpoch}.png",
    );
  }

  if (menuImage != null) {
    menuImageUrl = await storageService.uploadImage(
      bytes: menuImage!,
      folder: "menu_images",
      fileName: "${DateTime.now().millisecondsSinceEpoch}.png",
    );
  }

  await firestoreService.addHotel(
    universityId: selectedUniversity!.id,
    hotelName: hotelNameController.text,
    address: addressController.text,
    phone: phoneController.text,
    whatsapp: whatsappController.text,
    description: descriptionController.text,
    openTime: openTime,
    closeTime: closeTime,
    featured: featured,
    image: hotelImageUrl,
    menuImage: menuImageUrl,
  );

  if (mounted) {
    Navigator.pop(context);
  }
},
                        child: const Text("Save Hotel"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
