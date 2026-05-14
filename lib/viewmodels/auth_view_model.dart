import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../datasource/log_manager.dart';
import 'history_view_model.dart';

// Using StreamProvider to listen to real-time data updates from Firebase (source: https://docs-v2.riverpod.dev/docs/providers/stream_provider, https://medium.com/@lumeilin301/flutter-firebase-app-tutorial-part-5-stream-in-flutter-82c0c14adbe9, https://bishwajeet-parhi.medium.com/firebase-authentication-using-flutter-and-riverpod-f302ab749383)
// StreamProvider listens to Firebase: If the user logs in or out, the provider will alert other screens
// authStateChanges() returns a Stream of data
final authStateProvider = StreamProvider<User?>((ref) {
  return FirebaseAuth.instance.authStateChanges();
});

// This class handles the business logic in response to changes detected by StreamProvider
class AuthViewModel {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Passing in Riverpod ref into AuthViewModel so that it can tell the historyProvider to discard old cached data and rebuild whenever a user logs in/out
  final Ref ref;
  AuthViewModel(this.ref);

  // Log in
  Future<void> login(String email, String password) async {
    await _auth.signInWithEmailAndPassword(email: email, password: password);

    // Reload the local data for the specific signed-in user
    await LogManager.getInstance().init();

    // Refresh UI
    // .invalidate() forces Riverpod to instantly destroy the old state and fetch fresh data from the newly updated LogManager
    ref.invalidate(historyProvider);
  }

  // Log out
  Future<void> logout() async {
    await _auth.signOut();

    // Clear out the memory so other users don't see it
    await LogManager.getInstance().init();

    // Refresh UI
    ref.invalidate(historyProvider);
  }

  // Sign up
  Future<void> signUp(String email, String password) async {
    await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    // Reload the local data for the new user
    await LogManager.getInstance().init();

    // Refresh UI
    ref.invalidate(historyProvider);
  }
}

// Global provider to express the AuthViewModel so the login screen can trigger the methods
final authProvider = Provider<AuthViewModel>((ref) {
  return AuthViewModel(ref);
});

// Flow: user logs in using credentials (email, password) -> UI asks the AuthViewModel to run login() -> AuthViewModel sends the password to Firebase -> After password confirmation by Firebase, authStateChanges() relays the new user data news -> StreamProvider receives the data news of user authentication & tells UI to rebuild and show the Dashboard
