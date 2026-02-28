import 'package:axsfinder/screens/room/rooms_scrren.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/house_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HouseProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("AXS Finder")),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) {
                  TextEditingController controller = TextEditingController();

                  return AlertDialog(
                    title: const Text("Nueva Casa"),
                    content: TextField(
                      controller: controller,
                      decoration: const InputDecoration(labelText: "Nombre"),
                    ),
                    actions: [
                      ElevatedButton(
                        onPressed: () {
                          provider.addHouse(controller.text);
                          Navigator.pop(context);
                        },
                        child: const Text("Guardar"),
                      ),
                    ],
                  );
                },
              );
            },
            child: const Text("Agregar Casa"),
          ),

          const SizedBox(height: 20),

          ...provider.houses.map(
            (house) => Card(
              child: ListTile(
                title: Text(house.name),

                trailing: const Icon(Icons.arrow_forward_ios),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          RoomsScreen(houseId: house.id, houseName: house.name),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
