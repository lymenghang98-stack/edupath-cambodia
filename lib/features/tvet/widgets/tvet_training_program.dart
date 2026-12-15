import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class TvetTrainingProgram extends StatelessWidget {
  const TvetTrainingProgram({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          'Training programs',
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
                    Text(
                      'National Polytechnic Institute (NPIC)',
                      style: Theme.of(context).textTheme.titleSmall!.copyWith(
                        color: Theme.of(context).colorScheme.primaryContainer,
                      ),
                    ),

                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(9999),

                        color: AppColors.success.withValues(alpha: 1),
                      ),
                      child: Center(
                        child: Text(
                          'Free',
                          style: Theme.of(context).textTheme.titleSmall!
                              .copyWith(color: AppColors.darkBackground),
                        ),
                      ),
                    ),
                  ],
                ),

                Text(
                  'Electrical Installation & Solar',
                  style: Theme.of(context).textTheme.titleMedium!
                      .copyWith(color: Theme.of(context).colorScheme.surface),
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
                      '\$0 (Grant)',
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
