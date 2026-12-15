import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class UniDetailAbout extends StatelessWidget {
  const UniDetailAbout({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        // About
        Text(
          'About',
          style: Theme.of(context).textTheme.titleLarge!
              .copyWith(color: Theme.of(context).colorScheme.surface),
        ),

        const SizedBox(height: 4),

        Text(
          "Cambodia's oldest and largest public university, offering 42 undergraduate and postgraduate programs across Science, Engineering, Humanities, and Foreign Languages.",
          style: Theme.of(context).textTheme.bodyLarge!
              .copyWith(color: Theme.of(context).colorScheme.onSurface),
        ),

        const SizedBox(height: 16),

        Container(
          width: double.infinity,

          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainer,

            border: Border.all(
              color: Theme.of(context).colorScheme.outline,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.workspace_premium_outlined,
                      color: AppColors.success,
                      size: 32,
                    ),

                    const SizedBox(width: 10),

                    Text(
                      'Scholarships',
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        color: Theme.of(context).colorScheme.surface,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Text(
                  "MoEYS national merit scholarships and STEM female talent grants available for Grade A–C BacII graduates.",
                  style: Theme.of(context).textTheme.bodyMedium!
                      .copyWith(color: Theme.of(context).colorScheme.onSurface),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
