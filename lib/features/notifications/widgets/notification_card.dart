import 'package:flutter/material.dart';

class NotificationCard extends StatelessWidget {
  final String category;
  final String title;
  final String description;
  final String time;
  final IconData icon;
  final Color color;
  final bool unread;

  const NotificationCard({
    super.key,
    required this.category,
    required this.title,
    required this.description,
    required this.time,
    required this.icon,
    required this.color,
    required this.unread,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: unread ? const Color(0xFF8B5CF6) : theme.colorScheme.outline,
          width: unread ? 1 : 0.8,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.14),
            ),
            child: Icon(icon, size: 20, color: color),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category,
                  style: theme.textTheme.labelSmall!.copyWith(color: color),
                ),

                const SizedBox(height: 3),

                Text(title, style: theme.textTheme.titleMedium),

                const SizedBox(height: 4),

                Text(
                  description,
                  style: theme.textTheme.bodySmall!.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  time,
                  style: theme.textTheme.labelSmall!.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.75),
                  ),
                ),
              ],
            ),
          ),

          if (unread) ...[
            const SizedBox(width: 8),
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF6366F1),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
