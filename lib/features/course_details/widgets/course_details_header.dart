import 'package:flutter/material.dart';

class CourseDetailsHeader extends StatelessWidget {
  const CourseDetailsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
          style: IconButton.styleFrom(
            backgroundColor: theme.colorScheme.surfaceContainer,
            side: BorderSide(color: theme.colorScheme.outline),
          ),
        ),

        Text('Course details', style: theme.textTheme.titleMedium),

        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.bookmark_border),
          style: IconButton.styleFrom(
            backgroundColor: theme.colorScheme.surfaceContainer,
            side: BorderSide(color: theme.colorScheme.outline),
          ),
        ),
      ],
    );
  }
}
