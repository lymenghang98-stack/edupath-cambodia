import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class ExploreFilter extends StatelessWidget {
  const ExploreFilter({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        // Filters
        ElevatedButton.icon(
          style: ButtonStyle(
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(16),
              ),
            ),

            padding: WidgetStatePropertyAll(
              EdgeInsetsGeometry.symmetric(horizontal: 55, vertical: 12),
            ),

            backgroundColor: WidgetStatePropertyAll(
              Theme.of(context).colorScheme.surfaceContainer,
            ),

            side: WidgetStatePropertyAll(
              BorderSide(color: Theme.of(context).colorScheme.outline),
            ),

            iconColor: WidgetStatePropertyAll(AppColors.primary),
            iconSize: WidgetStatePropertyAll(20),

            foregroundColor: WidgetStatePropertyAll(
              Theme.of(context).colorScheme.surface,
            ),

            textStyle: WidgetStatePropertyAll(
              Theme.of(context).textTheme.titleMedium,
            ),
          ),

          onPressed: () {},

          icon: Icon(Icons.tune_outlined),

          label: Text('Filter (2)'),
        ),

        // Recommended
        ElevatedButton.icon(
          style: ButtonStyle(
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(16),
              ),
            ),

            padding: WidgetStatePropertyAll(
              EdgeInsetsGeometry.symmetric(horizontal: 10, vertical: 12),
            ),

            backgroundColor: WidgetStatePropertyAll(
              Theme.of(context).colorScheme.surfaceContainer,
            ),

            side: WidgetStatePropertyAll(
              BorderSide(color: Theme.of(context).colorScheme.outline),
            ),

            iconColor: WidgetStatePropertyAll(AppColors.primary),
            iconSize: WidgetStatePropertyAll(20),

            foregroundColor: WidgetStatePropertyAll(
              Theme.of(context).colorScheme.surface,
            ),

            textStyle: WidgetStatePropertyAll(
              Theme.of(context).textTheme.titleMedium,
            ),
          ),

          onPressed: () {},

          icon: Icon(Icons.tune_outlined),

          label: Text('Sort: Recommended'),
        ),
      ],
    );
  }
}
