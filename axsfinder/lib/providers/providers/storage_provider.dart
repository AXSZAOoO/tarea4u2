import 'package:axsfinder/models/storage.dart';
import 'package:axsfinder/services/local_database.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class StorageProvider extends ChangeNotifier {
  final uuid = const Uuid();

  List<Storage> getStoragesByRoom(String roomId) {
    return LocalDatabase.storages
        .where((storage) => storage.roomId == roomId)
        .toList();
  }

  void addStorage(String name, String roomId) {
    LocalDatabase.storages.add(
      Storage(id: uuid.v4(), name: name, roomId: roomId),
    );

    notifyListeners();
  }
}
