import 'package:flutter/material.dart';

import 'package:mobile_app/core/constants/app_colors.dart';

class Onboading2Screen extends StatelessWidget {
  const new({super.key, required this.onNext});

  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Spacer(),

            // Banner
            Center(
              child: Container(
                width: double.infinity,
                height: 242,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),

                  border: BoxBorder.all(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  image: DecorationImage(
                    image: AssetImage('assets/images/onboarding/image2.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            SizedBox(height: 24),

            // Step
            Text(
              'Step 2 of 3 • TVET & Courses',
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: Theme.of(context).colorScheme.primaryContainer,
                fontSize: 14,
              ),
            ),

            SizedBox(height: 8),

            Text(
              'Explore courses \nand practical skills',
              style: Theme.of(context).textTheme.displayMedium!.copyWith(
                color: Theme.of(context).colorScheme.surface,
                fontSize: 32,
              ),
            ),

            SizedBox(height: 8),

            Text(
              'Find hands-on vocational training in IT, electrical engineering, automotive, hospitality, and short certificate programs.',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
                fontSize: 16,
              ),
            ),

            Spacer(),

            // Get Started
            ElevatedButton(
              style: ButtonStyle(
                padding: WidgetStatePropertyAll(
                  EdgeInsets.symmetric(horizontal: 85, vertical: 15),
                ),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12),
                  ),
                ),

                backgroundColor: WidgetStatePropertyAll(AppColors.primary),
              ),
              onPressed: onNext,
              child: Text(
                'Next: Scholarships & careers',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: AppColors.surface,
                  letterSpacing: 0.1,
                  fontWeight: .w600,
                ),
              ),
            ),

            SizedBox(height: 12),

            Center(
              child: Text(
                'Already have an account? Sign in',
                style: Theme.of(context).textTheme.titleSmall!
                    .copyWith(color: Theme.of(context).colorScheme.onSurface),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
