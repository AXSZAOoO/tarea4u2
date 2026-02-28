import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../models/room.dart';
import '../services/local_database.dart';

class RoomProvider extends ChangeNotifier {
  final uuid = const Uuid();

  List<Room> getRoomsByHouse(String houseId) {
    return LocalDatabase.rooms
        .where((room) => room.houseId == houseId)
        .toList()
        .cast<Room>();
  }

  void addRoom(String name, String houseId) {
    LocalDatabase.rooms.add(Room(id: uuid.v4(), name: name, houseId: houseId));

    notifyListeners();
  }
}
