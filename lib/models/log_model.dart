import 'veggie_model.dart';

class LogModel {
  final DateTime timestamp;
  final List<VeggieModel> veggies;

  LogModel({required this.timestamp, required this.veggies});

  // Convert the meal to JSON for local storage
  Map<String, dynamic> toJson() {
    return {
      'timestamp': timestamp.toIso8601String(),
      'veggies': veggies.map((v) => v.toJson()).toList(),
    };
  }

  // Read the meal from JSON when the app starts
  factory LogModel.fromJson(Map<String, dynamic> json) {
    return LogModel(
      timestamp: DateTime.parse(json['timestamp'] as String),
      veggies: (json['veggies'] as List)
          .map((v) => VeggieModel.fromJson(v as Map<String, dynamic>))
          .toList(),
    );
  }
}
