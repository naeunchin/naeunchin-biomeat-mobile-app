import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/log_model.dart';

class LogManager {
  static final LogManager _instance = LogManager._internal();
  static LogManager getInstance() => _instance;
  LogManager._internal();

  List<LogModel> _logs = [];
  List<LogModel> get logs => _logs;

  // Dynamic storage key to implement multi-tenancy
  String _getUserKey() {
    // Grab the currently logged-in user
    final user = FirebaseAuth.instance.currentUser;
    // If no user is logged in, default to 'guest' so the app doesn't crash
    final uid = user?.uid ?? 'guest';
    return 'biomeat_logs_$uid';
  }

  // Load data from hard drive
  Future<void> init() async {
    _logs.clear();

    final prefs = await SharedPreferences.getInstance();
    final String userKey = _getUserKey();
    final String? savedLogs = prefs.getString(userKey);

    if (savedLogs != null) {
      final List<dynamic> decodedData = jsonDecode(savedLogs);
      _logs = decodedData.map((item) => LogModel.fromJson(item)).toList();
    }
  }

  // Save data to hard drive
  Future<void> _saveToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final String userKey = _getUserKey();

    final String encodedData = jsonEncode(
      _logs.map((log) => log.toJson()).toList(),
    );
    await prefs.setString(userKey, encodedData);
  }

  // Add a new log and save
  void addLog(LogModel log) {
    _logs.add(log);
    _saveToStorage();
  }

  // Delete a log and save
  void removeLog(LogModel log) {
    _logs.remove(log);
    _saveToStorage();
  }
}
