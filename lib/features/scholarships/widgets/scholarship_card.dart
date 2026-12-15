import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class ScholarshipCard extends StatelessWidget {
  final Map<String, dynamic> scholarship;

  const ScholarshipCard({super.key, required this.scholarship});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isFull = scholarship['type'] == 'Full Scholarship';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category and Amount
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: scholarship['color'],
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  scholarship['category'],
                  style: theme.textTheme.labelSmall!.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),

              Text(
                scholarship['amount'],
                style: theme.textTheme.labelMedium!.copyWith(
                  color: isFull
                      ? AppColors.success
                      : theme.colorScheme.onSurface,
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          // Title
          Text(scholarship['title'], style: theme.textTheme.titleMedium),

          const SizedBox(height: 2),

          // Organization
          Text(
            scholarship['organization'],
            style: theme.textTheme.bodySmall!.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),

          const SizedBox(height: 10),

          // Eligibility
          RichText(
            text: TextSpan(
              style: theme.textTheme.bodySmall!.copyWith(
                color: theme.colorScheme.onSurface,
              ),
              children: [
                TextSpan(
                  text: 'Eligibility: ',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                TextSpan(text: scholarship['eligibility']),
              ],
            ),
          ),

          const SizedBox(height: 4),

          // Deadline
          RichText(
            text: TextSpan(
              style: theme.textTheme.bodySmall!.copyWith(
                color: theme.colorScheme.onSurface,
              ),
              children: [
                TextSpan(
                  text: 'Deadline: ',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                TextSpan(text: scholarship['deadline']),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Action Button
          SizedBox(
            width: double.infinity,
            height: 36,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isFull
                    ? AppColors.primary
                    : theme.scaffoldBackgroundColor,
                foregroundColor: theme.colorScheme.onSurface,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: isFull
                      ? BorderSide.none
                      : BorderSide(color: theme.colorScheme.outline),
                ),
              ),
              onPressed: () {},
              child: Text(
                scholarship['button'],
                style: theme.textTheme.labelMedium!.copyWith(
                  color: isFull ? Colors.white : theme.colorScheme.onSurface,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
