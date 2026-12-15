import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class NotificationHeader extends StatelessWidget {
  const NotificationHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Theme.of(context).colorScheme.surfaceContainer,
            border: Border.all(color: Theme.of(context).colorScheme.outline),
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              Icons.arrow_back,
              size: 20,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Text(
            'Notifications',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),

        TextButton(
          onPressed: () {
            // Mark all notifications as read.
          },
          child: Text(
            'Mark all read',
            style: Theme.of(context).textTheme.labelMedium!
                .copyWith(color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}
