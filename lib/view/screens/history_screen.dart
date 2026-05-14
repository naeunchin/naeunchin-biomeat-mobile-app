import 'package:flutter/material.dart';
import 'package:project/models/log_model.dart';
import '../../theme/app_colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../viewmodels/history_view_model.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mealLogs = ref.watch(historyProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'BiomEat',
          style: TextStyle(
            fontFamily: 'Montserrat Alternates',
            fontSize: 28,
            color: Colors.white,
          ),
        ),
        backgroundColor: AppColors.Green,
        centerTitle: true,
      ),

      body: mealLogs.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: mealLogs.length,
              itemBuilder: (context, index) {
                // Reversed the index to show the latest meal at the top
                final reversedIndex = mealLogs.length - 1 - index;
                final log = mealLogs[reversedIndex];

                return MealLogCard(
                  log: log,
                  onDelete: () {
                    // Trigger the Riverpod ViewModel to delete the log
                    ref.read(historyProvider.notifier).deleteLog(log);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Meal log deleted.'),
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}

Widget _buildEmptyState() {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 16),
        const Text(
          'No meals logged yet!',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 8),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.0),
          child: Text(
            'Go to the Pantry to add your vegetables for the day.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.grey, height: 1.5),
          ),
        ),
      ],
    ),
  );
}

class MealLogCard extends StatelessWidget {
  final LogModel log;
  final VoidCallback onDelete;

  const MealLogCard({super.key, required this.log, required this.onDelete});

  // Helper to format the date
  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    // Makes sure that the string is 2 characters long and stick 0 if it's only 1 character
    String minute = date.minute.toString().padLeft(2, '0');
    // If the hour is >=12, it's PM
    String period = date.hour >= 12 ? 'PM' : 'AM';
    // Convert to 12-hour format
    // If the hour is 13 or higher, subtract 12
    // If it's not higher than 12, check if it's 0 (midnight) and convert to 12
    int hour12 = date.hour > 12
        ? date.hour - 12
        : (date.hour == 0 ? 12 : date.hour);

    // Using date.month - 1 because the months list is zero-indexed
    return "${months[date.month - 1]} ${date.day}, ${date.year} at $hour12:$minute $period";
  }

  // Helper method to match colors
  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'red':
        return AppColors.Red;
      case 'orange_yellow':
        return AppColors.Tangerine;
      case 'green':
        return AppColors.Green;
      case 'blue_purple':
        return AppColors.Purple;
      default:
        return AppColors.Brown;
    }
  }

  // Bottom modal window that is displayed when the user clicks on a specific log
  void _showMealDetailsModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Drag Handle
              Container(
                height: 5,
                width: 50,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Meal Details',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                _formatDate(log.timestamp),
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
              const SizedBox(height: 16),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: log.veggies.length,
                  itemBuilder: (context, index) {
                    final veggie = log.veggies[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundColor: _getCategoryColor(
                          veggie.colorCategory,
                        ),
                        child: Text(
                          veggie.name.substring(0, 1).toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      title: Text(
                        veggie.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        veggie.colorCategory,
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.Green,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    'Close',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showMealDetailsModal(context),
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Date & Delete button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 16,
                        color: Colors.grey[500],
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _formatDate(log.timestamp),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: onDelete,
                    child: const Icon(
                      Icons.delete_outline,
                      color: Colors.redAccent,
                      size: 22,
                    ),
                  ),
                ],
              ),

              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Divider(height: 1, thickness: 1),
              ),

              // Meal summary
              Text(
                '${log.veggies.length} vegetables logged',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),

              // Veggie icons
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: log.veggies.map((veggie) {
                  return Tooltip(
                    message: veggie.name,
                    child: CircleAvatar(
                      backgroundColor: _getCategoryColor(veggie.colorCategory),
                      radius: 18,
                      child: Text(
                        veggie.name.substring(0, 1).toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
