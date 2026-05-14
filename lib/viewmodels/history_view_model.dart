import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/log_model.dart';
import '../datasource/log_manager.dart';

class HistoryViewModel extends Notifier<List<LogModel>> {
  @override
  List<LogModel> build() {
    // Initial state: Grab whatever is currently in LogManager
    return LogManager.getInstance().logs;
  }

  // Business logic methods
  // Called whenever the user logs a new plate from the Pantry screen
  void refreshLogs() {
    state = List.from(LogManager.getInstance().logs);
  }

  // Delete a specific meal log
  void deleteLog(LogModel targetLog) {
    // Remove from database & hard drive
    LogManager.getInstance().removeLog(targetLog);
    // Update state so the screen removes it
    state = List.from(LogManager.getInstance().logs);
  }
}

final historyProvider = NotifierProvider<HistoryViewModel, List<LogModel>>(() {
  return HistoryViewModel();
});
