import 'package:bunk_bites_admin/screens/universities/edit_university_screen.dart';
import 'package:bunk_bites_admin/services/university_service.dart';
import 'package:flutter/material.dart';

import '../../models/university_model.dart';
import '../../services/firestore_service.dart';
import 'add_university_screen.dart';

class UniversityListScreen extends StatefulWidget {
  const UniversityListScreen({super.key});

  @override
  State<UniversityListScreen> createState() => _UniversityListScreenState();
}

class _UniversityListScreenState extends State<UniversityListScreen> {
  final UniversityService universityService = UniversityService();
  final FirestoreService storageService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Universities"),
      ),

      // 👇 Floating Action Button
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddUniversityScreen(),
            ),
          );

          // Refresh list after returning
          setState(() {});
        },
      ),

      body: FutureBuilder<List<UniversityModel>>(
        future: universityService.getUniversities(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(snapshot.error.toString()),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("No Universities Found"),
            );
          }

          final universities = snapshot.data!;

          return ListView.builder(
            itemCount: universities.length,
            itemBuilder: (context, index) {
              final university = universities[index];

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.school),
                  ),
                  title: Text(university.name),
                  subtitle: Text(university.city),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
  icon: const Icon(Icons.edit),
  onPressed: () async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditUniversityScreen(
          university: university,
        ),
      ),
    );

    setState(() {});
  },
),
                      IconButton(
  icon: const Icon(
    Icons.delete,
    color: Colors.red,
  ),
  onPressed: () async {
    final delete = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete University"),
        content: const Text(
          "Are you sure you want to delete this university?",
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () =>
                Navigator.pop(context, true),
            child: const Text("Delete"),
          ),
        ],
      ),
    );

    if (delete == true) {
      await universityService.deleteUniversity(university.id);

      setState(() {});
    }
  },
),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}