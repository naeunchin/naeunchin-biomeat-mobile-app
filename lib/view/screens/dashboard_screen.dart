import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_colors.dart';
import '../widgets/custom_action_card.dart';
import 'about_screen.dart';
import '../../main.dart';
import '../../viewmodels/dashboard_view_model.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUniquePlants = ref.watch(weeklyUniquePlantsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'BiomEat',
          style: TextStyle(
            fontFamily: 'Montserrat Alternates',
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: AppColors.Green,
        centerTitle: true,
        elevation: 0,
      ),
      // Using SingleChildScrollView to make the dashboard scrollable in case content exceeds screen height
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome back!',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Ready to feed your microbiome today?',
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            const SizedBox(height: 30),

            Center(
              child: Image.asset('assets/img/veggie-group.png', height: 180),
            ),

            const SizedBox(height: 24),

            // Weekly Progress Tracker
            _buildWeeklyProgressCard(currentUniquePlants),

            const SizedBox(height: 30),

            // Quick Links & Buttons
            const Text(
              'Discover',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Link to About Us
            CustomActionCard(
              icon: Icons.biotech,
              title: 'The Science of BiomEat',
              subtitle: 'Learn why plant diversity matters.',
              color: AppColors.Tangerine,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutScreen()),
                );
              },
            ),

            const SizedBox(height: 12),

            // Navigate to data entry / pantry screen
            CustomActionCard(
              icon: Icons.flatware,
              title: 'Go to Pantry',
              subtitle: 'Add a vegetable to your daily plate.',
              color: AppColors.Cherry,
              onTap: () {
                // Navigate to data entry page
                ref.read(navigationIndexProvider.notifier).setIndex(1);
              },
            ),
          ],
        ),
      ),
    );
  }

  // Helper widgets
  Widget _buildWeeklyProgressCard(int currentPlants) {
    int weeklyGoal = 30;

    bool exceededWeeklyGoal = currentPlants >= weeklyGoal;

    // Calculate percentage
    double progress = currentPlants / weeklyGoal;
    // safeProgress used for the UI bar (0.0 - 1.0)
    double safeProgress = progress > 1.0 ? 1.0 : progress;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // There are alternative UI messages if the user enters >30 unique vegetables for the week
                Text(
                  exceededWeeklyGoal ? 'Goal Crushed!' : 'Week Overview',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Icon(
                  Icons.emoji_events,
                  color: exceededWeeklyGoal
                      ? AppColors.Tangerine
                      : Colors.amber,
                ),
              ],
            ),
            const SizedBox(height: 10),

            Text(
              exceededWeeklyGoal
                  ? 'Amazing! You have eaten $currentPlants unique plants this week, passing your goal of $weeklyGoal!'
                  : 'You have eaten $currentPlants out of $weeklyGoal unique plants this week!',
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 15),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: safeProgress,
                minHeight: 12,
                backgroundColor: Colors.grey[300],
                color: AppColors.Green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
