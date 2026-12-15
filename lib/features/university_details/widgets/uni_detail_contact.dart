import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class UniDetailContact extends StatelessWidget {
  const UniDetailContact({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        // About
        Text(
          'Contact information',
          style: Theme.of(context).textTheme.titleLarge!
              .copyWith(color: Theme.of(context).colorScheme.surface),
        ),

        const SizedBox(height: 8),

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
                      Icons.location_on_outlined,
                      color: AppColors.primary,
                      size: 26,
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Text(
                        'Russian Federation Blvd, Toul Kork, Phnom Penh',
                        style: Theme.of(context).textTheme.bodyLarge!
                            .copyWith(
                              color: Theme.of(context).colorScheme.surface,
                            ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Icon(
                      Icons.phone_outlined,
                      color: AppColors.primary,
                      size: 26,
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Text(
                        '+855 23 883 640',
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: Theme.of(context).colorScheme.surface,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
