import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class ExploreAppbar extends StatelessWidget {
  const ExploreAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              'Explore',
              style: Theme.of(context).textTheme.displayMedium!
                  .copyWith(color: Theme.of(context).colorScheme.surface),
            ),

            Text(
              'Discover institutions & career skills across \nCambodia',
              style: Theme.of(context).textTheme.bodyMedium!
                  .copyWith(color: Theme.of(context).colorScheme.onSurface),
            ),
          ],
        ),

        Container(
          padding: EdgeInsets.all(8),

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),

            border: BoxBorder.all(color: Theme.of(context).colorScheme.outline),
          ),

          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(10),

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),

                  color: AppColors.primary,

                  border: BoxBorder.all(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
                child: Icon(
                  Icons.grid_view_outlined,
                  color: AppColors.lightBackground,
                ),
              ),

              const SizedBox(height: 5),

              Container(
                padding: EdgeInsets.all(10),

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),

                  color: AppColors.primary,

                  border: BoxBorder.all(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
                child: Icon(
                  Icons.grid_view_outlined,
                  color: AppColors.lightBackground,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
