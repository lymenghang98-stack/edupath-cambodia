import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class CompareAppbar extends StatelessWidget {
  const CompareAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              'Compare',
              style: Theme.of(context).textTheme.displayMedium!
                  .copyWith(color: Theme.of(context).colorScheme.surface),
            ),

            Text(
              'Compare up to 4 universities side by side',
              style: Theme.of(context).textTheme.bodyMedium!
                  .copyWith(color: Theme.of(context).colorScheme.onSurface),
            ),
          ],
        ),

        Container(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),

            border: BoxBorder.all(color: Theme.of(context).colorScheme.outline),

            color: AppColors.primary,
          ),

          child: Row(
            children: [
              Icon(Icons.add, color: AppColors.lightBackground, size: 20),

              const SizedBox(width: 5),

              Text(
                'Add',
                style: Theme.of(context).textTheme.titleMedium!
                    .copyWith(color: AppColors.lightBackground),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
