import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/room_provider.dart';

class RoomsScreen extends StatelessWidget {
  final String houseId;
  final String houseName;

  const RoomsScreen({
    super.key,
    required this.houseId,
    required this.houseName,
  });

  @override
  Widget build(BuildContext context) {
    final roomProvider = Provider.of<RoomProvider>(context);

    final rooms = roomProvider.getRoomsByHouse(houseId);

    return Scaffold(
      appBar: AppBar(title: Text(houseName)),

      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddRoomDialog(context),
        child: const Icon(Icons.add),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: rooms.length,
        itemBuilder: (_, index) {
          final room = rooms[index];

          return Card(
            child: ListTile(
              leading: const Icon(Icons.meeting_room),
              title: Text(room.name),
            ),
          );
        },
      ),
    );
  }

  void _showAddRoomDialog(BuildContext context) {
    final provider = Provider.of<RoomProvider>(context, listen: false);

    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Nueva Habitación"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: "Nombre"),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              provider.addRoom(controller.text, houseId);
              Navigator.pop(context);
            },
            child: const Text("Guardar"),
          ),
        ],
      ),
    );
  }
}
