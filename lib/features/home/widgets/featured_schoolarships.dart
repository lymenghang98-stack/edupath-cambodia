import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class FeaturedSchoolarships extends StatelessWidget {
  const FeaturedSchoolarships({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
                  width: 170,
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(9999),

                    color: AppColors.success.withValues(alpha: 0.2),
                  ),
                  child: Center(
                    child: Text(
                      'Full Tuition + Stipend',
                      style: Theme.of(context).textTheme.titleSmall!
                          .copyWith(color: AppColors.success),
                    ),
                  ),
                ),

                Icon(
                  Icons.workspace_premium_outlined,
                  color: AppColors.primary,
                  size: 28,
                ),
              ],
            ),

            const SizedBox(height: 5),

            Text(
              'Techo Digital Talent Scholarship',
              style: Theme.of(context).textTheme.titleLarge!
                  .copyWith(color: Theme.of(context).colorScheme.surface),
            ),

            Text(
              'CADT • Deadline May 15, 2026',
              style: Theme.of(context).textTheme.titleMedium!
                  .copyWith(color: Theme.of(context).colorScheme.onSurface),
            ),

            const SizedBox(height: 12),

            Text(
              'Covers 100% bachelor tuition in Computer Science, Data Science, and Telecom Engineering.',
              style: Theme.of(context).textTheme.titleMedium!
                  .copyWith(color: Theme.of(context).colorScheme.onSurface),
            ),

            const SizedBox(height: 13),

            // Button
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: () {},

                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(AppColors.primary),

                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(20),
                      ),
                    ),

                    padding: WidgetStatePropertyAll(
                      EdgeInsetsGeometry.symmetric(
                        horizontal: 85,
                        vertical: 15,
                      ),
                    ),
                  ),

                  child: Text(
                    'Check eligibility',
                    style: Theme.of(context).textTheme.titleMedium!
                        .copyWith(color: AppColors.lightBackground),
                  ),
                ),

                ElevatedButton(
                  onPressed: () {},

                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      AppColors.darkSurface.withValues(alpha: 0.8),
                    ),

                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(20),
                      ),
                    ),

                    side: WidgetStatePropertyAll(
                      BorderSide(
                        color: Theme.of(context).colorScheme.outline,
                        width: 1,
                      ),
                    ),

                    padding: WidgetStatePropertyAll(
                      EdgeInsetsGeometry.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                    ),
                  ),

                  child: Text(
                    'Save',
                    style: Theme.of(context).textTheme.titleMedium!
                        .copyWith(color: AppColors.lightBackground),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
