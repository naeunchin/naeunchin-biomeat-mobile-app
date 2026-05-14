import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../viewmodels/auth_view_model.dart';
import 'login_screen.dart';
import 'dashboard_screen.dart';
import '../../main.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    // Riverpod streams have 3 states (data, loading, error). I am using .when() to handle what the UI should show for each state
    return authState.when(
      data: (user) {
        // If Firebase says there is no user logged in, show the Login screen
        if (user == null) {
          return const LoginScreen();
        }
        // If a user is logged in, display the main app
        return const MainNavigationScreen();
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stack) =>
          Scaffold(body: Center(child: Text('Something went wrong: $error'))),
    );
  }
}
