import 'package:bunk_bites_admin/services/university_service.dart';
import 'package:flutter/material.dart';

import '../../models/university_model.dart';
import '../../services/firestore_service.dart';

class EditUniversityScreen extends StatefulWidget {
  final UniversityModel university;

  const EditUniversityScreen({
    super.key,
    required this.university,
  });

  @override
  State<EditUniversityScreen> createState() => _EditUniversityScreenState();
}

class _EditUniversityScreenState extends State<EditUniversityScreen> {
  final UniversityService universityService = UniversityService();

  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController cityController;

  bool loading = false;

  @override
  void initState() {
    super.initState();

    nameController =
        TextEditingController(text: widget.university.name);

    cityController =
        TextEditingController(text: widget.university.city);
  }

  Future<void> updateUniversity() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => loading = true);

    await universityService.updateUniversity(
      id: widget.university.id,
      name: nameController.text,
      city: cityController.text,
    );

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit University"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "University Name",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Required" : null,
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: cityController,
                decoration: const InputDecoration(
                  labelText: "City",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Required" : null,
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: loading ? null : updateUniversity,
                  child: const Text("Update University"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}