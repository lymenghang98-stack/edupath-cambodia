import 'package:flutter/material.dart';

import 'package:mobile_app/core/constants/app_colors.dart';

class UniversityHeader extends StatelessWidget {
  const UniversityHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return // back
    Row(
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.outline,
              width: 2,
            ),
            shape: BoxShape.circle,
          ),
          child: CircleAvatar(
            radius: 28,
            backgroundColor: Theme.of(context).colorScheme.surfaceContainer,

            child: IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.arrow_back,
                color: Theme.of(context).colorScheme.surface,
                size: 28,
              ),
            ),
          ),
        ),

        const SizedBox(width: 12),

        Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              'Universities',
              style: Theme.of(context).textTheme.titleLarge!
                  .copyWith(color: Theme.of(context).colorScheme.surface),
            ),

            Text(
              '48 accredited campuses',
              style: Theme.of(context).textTheme.bodyLarge!
                  .copyWith(color: Theme.of(context).colorScheme.onSurface),
            ),
          ],
        ),

        const Spacer(),

        // Share
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.outline,
              width: 2,
            ),
            shape: BoxShape.circle,
          ),
          child: CircleAvatar(
            radius: 28,
            backgroundColor: Theme.of(context).colorScheme.surfaceContainer,

            child: IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.bookmark_outline,
                color: AppColors.primary,
                size: 28,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
