import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class UniversityCard extends StatelessWidget {
  const UniversityCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(color: Theme.of(context).colorScheme.outline),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,

            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainer,

              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),

              border: Border.all(color: Theme.of(context).colorScheme.outline),
            ),
            child: Padding(
              padding: EdgeInsetsGeometry.all(12),
              child: Column(
                children: [
                  // Favorite Icon
                  Align(
                    alignment: .topRight,
                    child: CircleAvatar(
                      radius: 24,
                      backgroundColor: AppColors.darkSurface,
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.favorite_border_outlined,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),

                  // Public
                  Padding(
                    padding: EdgeInsets.only(top: 50),
                    child: Align(
                      alignment: .bottomLeft,
                      child: Container(
                        width: 80,
                        height: 35,

                        decoration: BoxDecoration(
                          color: AppColors.darkBackground,

                          borderRadius: BorderRadius.circular(9999),
                        ),
                        child: Center(
                          child: Text(
                            'Public',
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(color: AppColors.lightBackground),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Padding(
            padding: EdgeInsetsGeometry.all(12),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Row(
                  children: [
                    Text(
                      'Royal University of Phnom Penh',
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        color: Theme.of(context).colorScheme.surface,
                      ),
                    ),

                    const Spacer(),

                    Icon(
                      Icons.verified_outlined,
                      color: Theme.of(context).colorScheme.tertiary,
                    ),

                    const SizedBox(width: 4),

                    Text(
                      'Verified',
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: Theme.of(context).colorScheme.tertiary,
                      ),
                    ),
                  ],
                ),

                Text(
                  'Toul Kork, Phnom Penh',
                  style: Theme.of(context).textTheme.titleMedium!
                      .copyWith(color: Theme.of(context).colorScheme.onSurface),
                ),

                const SizedBox(height: 8),

                Text(
                  'IT, Science, Humanities, Foreign Languages • 42 programs',
                  style: Theme.of(context).textTheme.titleMedium!
                      .copyWith(color: Theme.of(context).colorScheme.onSurface),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
