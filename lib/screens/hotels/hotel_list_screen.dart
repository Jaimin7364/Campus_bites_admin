import 'package:bunk_bites_admin/services/hotel_service.dart';
import 'package:bunk_bites_admin/services/storage_service.dart';
import 'package:flutter/material.dart';

import '../../models/hotel_model.dart';
import 'edit_hotel_screen.dart';
import 'add_hotel_screen.dart';

class HotelListScreen extends StatefulWidget {
  const HotelListScreen({super.key});

  @override
  State<HotelListScreen> createState() => _HotelListScreenState();
}

class _HotelListScreenState extends State<HotelListScreen> {
  final HotelService hotelService = HotelService();
  final StorageService storageService = StorageService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hotels"),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddHotelScreen(),
            ),
          );

          setState(() {});
        },
      ),
      body: FutureBuilder<List<HotelModel>>(
        future: hotelService.getHotels(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("No Hotels Found"),
            );
          }

          final hotels = snapshot.data!;

          return ListView.builder(
            itemCount: hotels.length,
            itemBuilder: (context, index) {
              final hotel = hotels[index];

              return Card(
                margin: const EdgeInsets.all(10),
                child: Card(
  margin: const EdgeInsets.all(10),
  elevation: 3,
  child: ListTile(
    leading: hotel.image.isNotEmpty
        ? CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(hotel.image),
          )
        : const CircleAvatar(
            radius: 30,
            child: Icon(Icons.restaurant),
          ),

    title: Text(
      hotel.hotelName,
      style: const TextStyle(fontWeight: FontWeight.bold),
    ),

    subtitle: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(hotel.address),

        Text(
          "${hotel.openTime} - ${hotel.closeTime}",
        ),

        if (hotel.featured)
          const Text(
            "⭐ Featured",
            style: TextStyle(color: Colors.orange),
          ),
      ],
    ),

    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.edit),
          onPressed: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => EditHotelScreen(
                  hotel: hotel,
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
      title: const Text("Delete Hotel"),
      content: const Text(
        "Are you sure you want to delete this hotel?",
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text("Delete"),
        ),
      ],
    ),
  );

  if (delete == true) {
    await storageService.deleteImage(hotel.image);

await storageService.deleteImage(hotel.menuImage);

await hotelService.deleteHotel(hotel.id);
    setState(() {});
  }
},
        ),
      ],
    ),
  ),
)
              );
            },
          );
        },
      ),
    );
  }
}