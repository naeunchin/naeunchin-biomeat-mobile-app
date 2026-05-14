import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'About BiomEat',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            Center(
              child: Image.asset('assets/img/microbiome.png', height: 180),
            ),

            const SizedBox(height: 24),

            const Text(
              'The human gut microbiome – a complex ecosystem of bacteria, virus, and fungi - lives in our digestive system and is essential for regulating important bodily functions, including digestion, immunity, and hormone secretion (Cleveland Clinic, 2023). The American Gut Project, a large-scale health research study, has demonstrated that individuals who consume 30 or more unique plant types per week possess a significantly stronger and more resilient microbiome than those who eat fewer than ten (McDonald et al., 2018).',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 16),

            const Text(
              'This is where BiomEat comes in. We believe improving your nutrition should not feel like a chore. By helping you easily track the diverse colors and types of vegetables on your daily plate, BiomEat is with you in your personal health journey to make it fun, motivating, and rewarding!',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),

            const Text(
              'Resources & References',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Text(
              '1. Cleveland Clinic. (2023). Gut Microbiome.\n\n'
              '2. McDonald, D., et al. (2018). American Gut: an Open Platform for Citizen Science Microbiome Research. mSystems, 3(3).',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
