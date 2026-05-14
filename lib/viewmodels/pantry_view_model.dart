import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/veggie_model.dart';
import '../datasource/veggie_db_manager.dart';

class PantryState {
  final List<VeggieModel> allVeggies;
  final bool isLoading;
  final String searchQuery;
  final String selectedCategory;
  final List<VeggieModel> plateVeggies;

  PantryState({
    this.allVeggies = const [],
    this.isLoading = true,
    this.searchQuery = '',
    this.selectedCategory = 'All',
    this.plateVeggies = const [],
  });

  // The copyWith method allows Riverpod to safely update one variable at a time
  PantryState copyWith({
    List<VeggieModel>? allVeggies,
    bool? isLoading,
    String? searchQuery,
    String? selectedCategory,
    List<VeggieModel>? plateVeggies,
  }) {
    return PantryState(
      allVeggies: allVeggies ?? this.allVeggies,
      isLoading: isLoading ?? this.isLoading,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      plateVeggies: plateVeggies ?? this.plateVeggies,
    );
  }
}

class PantryViewModel extends Notifier<PantryState> {
  @override
  PantryState build() {
    _fetchVeggies();
    // Return the initial empty state
    return PantryState();
  }

  final Map<String, String> categoryMap = {
    'All': 'all',
    'Red': 'red',
    'Orange & Yellow': 'orange_yellow',
    'Green': 'green',
    'Blue & Purple': 'blue_purple',
    'White & Brown': 'white_brown',
  };

  Future<void> _fetchVeggies() async {
    final db = VeggieDbManager.getInstance();
    while (!db.isInitialized) {
      await Future.delayed(const Duration(milliseconds: 100));
    }
    // Update state to hide loading spinner and show veggies
    state = state.copyWith(allVeggies: db.vegetables, isLoading: false);
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setCategory(String category) {
    state = state.copyWith(selectedCategory: category);
  }

  // Returns true if added, false if it's a duplicate
  bool addToPlate(VeggieModel veggie) {
    bool isDuplicate = state.plateVeggies.any((v) => v.name == veggie.name);
    if (isDuplicate) return false;

    state = state.copyWith(plateVeggies: [...state.plateVeggies, veggie]);
    return true;
  }

  void removeFromPlate(VeggieModel veggie) {
    state = state.copyWith(
      plateVeggies: state.plateVeggies
          .where((v) => v.name != veggie.name)
          .toList(),
    );
  }

  void clearPlate() {
    state = state.copyWith(
      plateVeggies: [],
      searchQuery: '',
      selectedCategory: 'All',
    );
  }

  // A helper method to return the filtered list for the UI
  List<VeggieModel> get filteredVeggies {
    return state.allVeggies.where((veggie) {
      final matchesSearch = veggie.name.toLowerCase().contains(
        state.searchQuery.toLowerCase().trim(),
      );

      bool matchesSearchCategory = false;
      if (state.selectedCategory == 'All') {
        matchesSearchCategory = true;
      } else {
        String targetDbString = categoryMap[state.selectedCategory]!;
        matchesSearchCategory = veggie.colorCategory
            .toLowerCase()
            .trim()
            .contains(targetDbString);
      }
      return matchesSearch && matchesSearchCategory;
    }).toList();
  }
}

final pantryProvider = NotifierProvider<PantryViewModel, PantryState>(() {
  return PantryViewModel();
});
