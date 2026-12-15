import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class CoursesPopularCourses extends StatelessWidget {
  const CoursesPopularCourses({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          'Popular courses',
          style: Theme.of(context).textTheme.titleLarge!
              .copyWith(color: Theme.of(context).colorScheme.surface),
        ),

        const SizedBox(height: 12),

        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),

            color: Theme.of(context).colorScheme.surfaceContainer,

            border: BoxBorder.all(color: Theme.of(context).colorScheme.outline),
          ),
          child: Padding(
            padding: EdgeInsetsGeometry.all(16),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(9999),

                        color: AppColors.brandIndigo,
                      ),
                      child: Text(
                        'Bachelor',
                        style: Theme.of(context).textTheme.titleSmall!
                            .copyWith(color: AppColors.lightBackground),
                      ),
                    ),

                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.arrow_forward_ios_outlined,
                        size: 20,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),

                Text(
                  'Electrical Installation & Solar',
                  style: Theme.of(context).textTheme.titleLarge!
                      .copyWith(color: Theme.of(context).colorScheme.surface),
                ),

                Text(
                  'Cambodia Academy of Digital Technology',
                  style: Theme.of(context).textTheme.titleMedium!
                      .copyWith(color: Theme.of(context).colorScheme.onSurface),
                ),

                const SizedBox(height: 12),

                Divider(
                  color: Theme.of(context).colorScheme.onSurface
                      .withValues(alpha: 0.5),
                  height: 5,
                ),

                const SizedBox(height: 13),

                // Button
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text(
                      '1 Year • Phnom Penh',
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Theme.of(context).colorScheme.surface,
                      ),
                    ),

                    Text(
                      '\$520/yr',
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: Theme.of(context).colorScheme.tertiary,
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
