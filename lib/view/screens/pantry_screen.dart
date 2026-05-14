import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_colors.dart';
import '../../models/veggie_model.dart';
import '../../datasource/log_manager.dart';
import '../../models/log_model.dart';
import '../../viewmodels/history_view_model.dart';
import '../../viewmodels/pantry_view_model.dart';

class PantryScreen extends ConsumerWidget {
  const PantryScreen({super.key});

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

  void _showVeggieDetails(BuildContext context, VeggieModel veggie) {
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  height: 5,
                  width: 50,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: _getCategoryColor(veggie.colorCategory),
                    radius: 35,
                    child: Text(
                      veggie.name.substring(0, 1).toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          veggie.name,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Family: ${veggie.properties.family}',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _getCategoryColor(
                    veggie.colorCategory,
                  ).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: _getCategoryColor(
                      veggie.colorCategory,
                    ).withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  veggie.description,
                  style: const TextStyle(fontSize: 16, height: 1.5),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Microbiome Benefits',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8.0,
                runSpacing: 4.0,
                children: veggie.benefits
                    .map(
                      (b) => Chip(
                        label: Text(b),
                        backgroundColor: AppColors.Lemon,
                        side: BorderSide.none,
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 20),
              const Text(
                'Best Eaten',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8.0,
                runSpacing: 4.0,
                children: veggie.properties.bestEaten
                    .map(
                      (m) => Chip(
                        label: Text(m),
                        backgroundColor: AppColors.Lime,
                        side: BorderSide.none,
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 30),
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
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  void _showEditPlateModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Consumer(
          builder: (context, ref, child) {
            final plateVeggies = ref.watch(pantryProvider).plateVeggies;

            return Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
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
                    'Review Your Plate',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: plateVeggies.length,
                      itemBuilder: (context, index) {
                        final veggie = plateVeggies[index];
                        return ListTile(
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
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.red,
                              size: 28,
                            ),
                            onPressed: () {
                              // Talk to the ViewModel to remove it
                              ref
                                  .read(pantryProvider.notifier)
                                  .removeFromPlate(veggie);
                              // If they delete the last one, close the window automatically
                              if (plateVeggies.length == 1)
                                Navigator.pop(context);
                            },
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
                        'Done Editing',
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
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the state and get a reference to the View Model
    final pantryState = ref.watch(pantryProvider);
    final pantryViewModel = ref.read(pantryProvider.notifier);

    // Fetch the filtered list
    final filteredVeggies = pantryViewModel.filteredVeggies;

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
      body: pantryState.isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.Green),
            )
          : Column(
              children: [
                // SEARCH BAR
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search vegetables',
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      filled: true,
                      fillColor: Colors.grey[200],
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onChanged: (value) {
                      pantryViewModel.setSearchQuery(value);
                    },
                  ),
                ),

                // COLOR FILTERS
                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    itemCount: pantryViewModel.categoryMap.length,
                    itemBuilder: (context, index) {
                      final category = pantryViewModel.categoryMap.keys
                          .elementAt(index);
                      final isSelected =
                          pantryState.selectedCategory == category;

                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ChoiceChip(
                          label: Text(category),
                          selected: isSelected,
                          selectedColor: AppColors.Green,
                          backgroundColor: Colors.grey[200],
                          showCheckmark: false,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : Colors.black87,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                          onSelected: (selected) {
                            pantryViewModel.setCategory(category);
                          },
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 10),

                // VEGETABLE LIST
                Expanded(
                  child: filteredVeggies.isEmpty
                      ? const Center(
                          child: Text('No vegetables match your search.'),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          itemCount: filteredVeggies.length,
                          itemBuilder: (context, index) {
                            final veggie = filteredVeggies[index];

                            return LongPressDraggable<VeggieModel>(
                              data: veggie,
                              feedback: Material(
                                color: Colors.transparent,
                                child: CircleAvatar(
                                  backgroundColor: _getCategoryColor(
                                    veggie.colorCategory,
                                  ),
                                  radius: 30,
                                  child: Text(
                                    veggie.name.substring(0, 1).toUpperCase(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              childWhenDragging: Opacity(
                                opacity: 0.3,
                                child: Card(
                                  elevation: 0,
                                  margin: const EdgeInsets.only(bottom: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  color: Colors.grey[200],
                                  child: const ListTile(title: Text('')),
                                ),
                              ),
                              child: Card(
                                elevation: 2,
                                margin: const EdgeInsets.only(bottom: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: ListTile(
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  leading: CircleAvatar(
                                    backgroundColor: _getCategoryColor(
                                      veggie.colorCategory,
                                    ),
                                    radius: 24,
                                    child: Text(
                                      veggie.name.substring(0, 1).toUpperCase(),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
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
                                  trailing: const Icon(
                                    Icons.arrow_forward_ios,
                                    size: 16,
                                    color: Colors.grey,
                                  ),
                                  onTap: () =>
                                      _showVeggieDetails(context, veggie),
                                ),
                              ),
                            );
                          },
                        ),
                ),

                // PLATE FOR VEGGIE LOGGING
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 24,
                    horizontal: 30,
                  ),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 15,
                        offset: Offset(0, -8),
                      ),
                    ],
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),
                  child: SafeArea(
                    child: Column(
                      children: [
                        const Text(
                          'Drag vegetables here to log them!',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 16),
                        DragTarget<VeggieModel>(
                          onAcceptWithDetails: (details) {
                            // Dulicate check using the view model
                            final bool success = pantryViewModel.addToPlate(
                              details.data,
                            );

                            if (!success) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '${details.data.name} is already on your plate!',
                                  ),
                                  backgroundColor: Colors.orange,
                                  duration: const Duration(milliseconds: 1500),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            }
                          },
                          builder: (context, candidateVeggies, rejectedVeggies) {
                            final isHovering = candidateVeggies.isNotEmpty;

                            return GestureDetector(
                              onTap: pantryState.plateVeggies.isEmpty
                                  ? null
                                  : () => _showEditPlateModal(context),
                              child: Container(
                                height: 160,
                                width: 240,
                                decoration: BoxDecoration(
                                  color: isHovering
                                      ? AppColors.Green
                                      : Colors.transparent,
                                  border: Border.all(
                                    color: isHovering
                                        ? AppColors.Green
                                        : Colors.grey[200]!,
                                    width: 3,
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Center(
                                  child: pantryState.plateVeggies.isEmpty
                                      ? ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            17,
                                          ),
                                          child: Image.asset(
                                            'assets/img/plate.png',
                                            fit: BoxFit.contain,
                                          ),
                                        )
                                      : Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(17),
                                              child: Opacity(
                                                opacity: 0.5,
                                                child: Image.asset(
                                                  'assets/img/plate.png',
                                                  fit: BoxFit.contain,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              padding: const EdgeInsets.all(20),
                                              decoration: const BoxDecoration(
                                                color: Colors.white,
                                                shape: BoxShape.circle,
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black26,
                                                    blurRadius: 8,
                                                    offset: Offset(0, 4),
                                                  ),
                                                ],
                                              ),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Text(
                                                    '${pantryState.plateVeggies.length}',
                                                    style: const TextStyle(
                                                      fontSize: 40,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: AppColors.Green,
                                                    ),
                                                  ),
                                                  const Text(
                                                    'Added',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 16),

                        // Log Button
                        ElevatedButton(
                          onPressed: pantryState.plateVeggies.isEmpty
                              ? null
                              : () {
                                  // Save to Hard Drive
                                  LogManager.getInstance().addLog(
                                    LogModel(
                                      timestamp: DateTime.now(),
                                      veggies: List.from(
                                        pantryState.plateVeggies,
                                      ),
                                    ),
                                  );

                                  // Alert the History Screen to pull new data
                                  ref
                                      .read(historyProvider.notifier)
                                      .refreshLogs();

                                  // Clear the plate
                                  pantryViewModel.clearPlate();

                                  // Show success message
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: const Text(
                                        'Vegetables successfully logged!',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      backgroundColor: AppColors.Green,
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      duration: const Duration(seconds: 2),
                                    ),
                                  );
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.Tomato,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 40,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: const Text(
                            'Log Vegetables',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
