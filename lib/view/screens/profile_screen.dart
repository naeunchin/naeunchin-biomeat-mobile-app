import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../viewmodels/auth_view_model.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = FirebaseAuth.instance.currentUser;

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

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // User avatar
            CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.Green.withValues(alpha: 0.2),
              child: const Icon(Icons.person, size: 50, color: AppColors.Green),
            ),
            const SizedBox(height: 16),

            // User info
            const Text(
              'Profile',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              // Display the email or a fallback if something goes wrong
              user?.email ?? 'Unknown User',
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            const SizedBox(height: 40),

            // Profile items
            const Divider(),
            ListTile(
              leading: const Icon(Icons.account_circle_outlined),
              title: const Text('Personal Information'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Placeholder for future settings
              },
            ),
            ListTile(
              leading: const Icon(Icons.favorite_border),
              title: const Text('Favorite Veggies'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Placeholder for future settings
              },
            ),
            ListTile(
              leading: const Icon(Icons.privacy_tip_outlined),
              title: const Text('Privacy Policy'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Placeholder for future settings
              },
            ),
            const Divider(),
            const SizedBox(height: 30),

            // Logout button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: () {
                  ref.read(authProvider).logout();
                },
                icon: const Icon(Icons.logout, color: Colors.redAccent),
                label: const Text(
                  'Log Out',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.redAccent,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.redAccent, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
