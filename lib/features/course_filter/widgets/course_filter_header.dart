
import 'package:flutter/material.dart';

class CourseFilterHeader extends StatelessWidget {
  const CourseFilterHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.close),
          style: IconButton.styleFrom(
            backgroundColor: theme.colorScheme.surfaceContainer,
            side: BorderSide(color: theme.colorScheme.outline),
          ),
        ),

        const SizedBox(width: 8),

        Text(
          'Search & filter',
          style: theme.textTheme.titleMedium,
        ),

        const Spacer(),

        TextButton(
          onPressed: () {},
          child: Text(
            'Reset all',
            style: theme.textTheme.labelSmall!.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
        ),
      ],
    );
  }
}
