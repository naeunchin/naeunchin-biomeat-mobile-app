import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/veggie_model.dart';

class VeggieDbManager {
  late List<VeggieModel> _vegetables;
  bool isInitialized = false;

  // Private constructor
  VeggieDbManager._internal() {
    _vegetables = <VeggieModel>[];
    _loadData();
  }

  static final VeggieDbManager _instance = VeggieDbManager._internal();

  factory VeggieDbManager.getInstance() {
    return _instance;
  }

  // Return a list of vegetables
  List<VeggieModel> get vegetables => _vegetables;

  // Return a list of vegetables that contain the search [query] in their name
  Future<List<VeggieModel>> getByPartialSearch(String query) async {
    return _vegetables
        .where(
          (veggie) => veggie.name.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }

  // Private helper methods
  Future<void> _loadData() async {
    try {
      final veggieFiles = [
        'green.json',
        'orange_yellow.json',
        'red.json',
        'blue_purple.json',
        'white_brown.json',
      ];

      // Load vegetables from each JSON file
      for (var file in veggieFiles) {
        final veggieData = await _readJson(file);
        for (var veggieJson in veggieData) {
          _vegetables.add(VeggieModel.fromJson(veggieJson));
        }
      }

      _vegetables.sort((a, b) => a.name.compareTo(b.name));

      isInitialized = true;
    } catch (error) {
      print('Error loading veggie database: ');
      print(error);
      isInitialized = true;
    }
  }

  Future<List<dynamic>> _readJson(String fileName) async {
    final String response = await rootBundle.loadString('assets/db/$fileName');
    final data = await json.decode(response);
    return data;
  }
}
