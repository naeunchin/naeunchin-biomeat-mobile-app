import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'history_view_model.dart';

final weeklyUniquePlantsProvider = Provider<int>((ref) {
  // Watch the master history data
  final logs = ref.watch(historyProvider);

  // Week definition
  final sevenDaysAgo = DateTime.now().subtract(const Duration(days: 7));
  final recentLogs = logs.where((log) => log.timestamp.isAfter(sevenDaysAgo));

  // Filter Unique Plants
  final uniquePlantsSet = <String>{};
  for (var log in recentLogs) {
    for (var veggie in log.veggies) {
      uniquePlantsSet.add(veggie.name.toLowerCase());
    }
  }

  // Return the final number
  return uniquePlantsSet.length;
});
