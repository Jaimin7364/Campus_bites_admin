import 'package:bunk_bites_admin/services/hotel_service.dart';
import 'package:bunk_bites_admin/services/university_service.dart';
import 'package:flutter/material.dart';

import '../../services/auth_service.dart';
import '../../services/firestore_service.dart';
import '../login/login_screen.dart';
import '../universities/university_list_screen.dart';
import '../hotels/hotel_list_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final firestoreService = FirestoreService();
  final universityService = UniversityService();
  final hotelService = HotelService();
  final AuthService authService = AuthService();

  int universities = 0;
  int hotels = 0;
  int featured = 0;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    universities = await firestoreService.getUniversityCount();
    hotels = await firestoreService.getHotelCount();
    featured = await firestoreService.getFeaturedHotelCount();

    setState(() {});
  }

  Widget dashboardCard(
      IconData icon, String title, int count, Color color) {
    return Card(
      child: ListTile(
        leading: Icon(icon, size: 40, color: color),
        title: Text(title),
        trailing: Text(
          "$count",
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BunkBites Admin"),
        actions: [
          IconButton(
            onPressed: () async {
              await authService.logout();

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const LoginScreen(),
                ),
              );
            },
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            dashboardCard(
              Icons.school,
              "Universities",
              universities,
              Colors.blue,
            ),

            dashboardCard(
              Icons.restaurant,
              "Hotels",
              hotels,
              Colors.orange,
            ),

            dashboardCard(
              Icons.star,
              "Featured Hotels",
              featured,
              Colors.green,
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.school),
                label: const Text("Manage Universities"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const UniversityListScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.restaurant),
                label: const Text("Manage Hotels"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const HotelListScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}