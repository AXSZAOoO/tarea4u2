import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/house.dart';
import '../services/local_database.dart';

class HouseProvider extends ChangeNotifier {
  final uuid = const Uuid();

  List<House> get houses => LocalDatabase.houses;

  void addHouse(String name) {
    LocalDatabase.houses.add(House(id: uuid.v4(), name: name));

    notifyListeners();
  }
}
