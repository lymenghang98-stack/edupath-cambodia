import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class CourseActionButtons extends StatelessWidget {
  const CourseActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 42,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                // TODO: Apply for this course.
              },
              child: const Text('Apply now'),
            ),
          ),
        ),

        const SizedBox(width: 8),

        SizedBox(
          height: 42,
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: theme.colorScheme.onSurface,
              side: BorderSide(color: theme.colorScheme.outline),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () {
              // TODO: Save this course.
            },
            child: const Text('Save'),
          ),
        ),
      ],
    );
  }
}
