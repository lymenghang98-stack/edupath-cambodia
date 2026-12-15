import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class UniDetailInfo extends StatelessWidget {
  const UniDetailInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            ...List.generate(
              3,
              (index) => Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),

                  border: Border.all(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsetsGeometry.all(16),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        'Tuition',
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        "\$450"
                        ' - '
                        "\$900",
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),

            border: Border.all(
              color: Theme.of(context).colorScheme.outline,
              width: 1,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                ...List.generate(
                  3,
                  (index) => Container(
                    padding: EdgeInsets.symmetric(horizontal: 10),

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),

                      border: Border.all(
                        color: Theme.of(context).colorScheme.outline,
                      ),

                      color: AppColors.primary,
                    ),
                    child: Padding(
                      padding: EdgeInsetsGeometry.all(16),
                      child: Text(
                        "Overview",
                        style: Theme.of(context).textTheme.titleMedium!
                            .copyWith(color: AppColors.lightBackground),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
