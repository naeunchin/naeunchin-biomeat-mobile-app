import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:project/theme/app_colors.dart';
import 'package:project/view/screens/auth_gate.dart';
import 'view/screens/dashboard_screen.dart';
import 'view/screens/pantry_screen.dart';
import 'view/screens/history_screen.dart';
import 'view/screens/profile_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'datasource/log_manager.dart';
import 'firebase_options.dart';

class NavigationNotifier extends Notifier<int> {
  @override
  // Dashboard is at index 0
  int build() => 0;

  // Method to change the tab
  void setIndex(int index) {
    state = index;
  }
}

final navigationIndexProvider = NotifierProvider<NavigationNotifier, int>(() {
  return NavigationNotifier();
});

void main() async {
  // Ensure Flutter is running
  WidgetsFlutterBinding.ensureInitialized();

  // Boot Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Load saved entries into memory (local SharedPreferences data)
  await LogManager.getInstance().init();

  runApp(const ProviderScope(child: BiomEatApp()));
}

class BiomEatApp extends StatelessWidget {
  const BiomEatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BiomEat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.Green),
        useMaterial3: true,
      ),
      home: const AuthGate(),
    );
  }
}

class MainNavigationScreen extends ConsumerWidget {
  const MainNavigationScreen({super.key});

  final List<Widget> _screens = const [
    DashboardScreen(),
    PantryScreen(),
    HistoryScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navigationIndexProvider);

    return Scaffold(
      body: _screens[currentIndex],

      // Added BottomNavigationBar to display pages for easy navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          ref.read(navigationIndexProvider.notifier).state = index;
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green[800],
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.flatware), label: 'Pantry'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
