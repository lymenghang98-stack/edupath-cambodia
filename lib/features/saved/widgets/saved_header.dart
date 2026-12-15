import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class SavedHeader extends StatelessWidget {
  const SavedHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          'Saved items',
          style: Theme.of(context).textTheme.displayMedium!
              .copyWith(color: Theme.of(context).colorScheme.surface),
        ),

        Text(
          'Keep track of universities, courses, and scholarships',
          style: Theme.of(context).textTheme.bodyMedium!
              .copyWith(color: Theme.of(context).colorScheme.onSurface),
        ),

        const SizedBox(height: 16),

        // Category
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
                    padding: EdgeInsets.symmetric(horizontal: 3.5),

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
                        "Universities",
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

        const SizedBox(height: 16),

        // Container
        ListView.builder(
          shrinkWrap: true,

          physics: NeverScrollableScrollPhysics(),

          itemCount: 3,

          itemBuilder: (context, index) => Container(
            margin: EdgeInsets.only(bottom: 10),

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),

              border: Border.all(color: Theme.of(context).colorScheme.outline),
            ),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        'Royal University of Phnom Penh',
                        style: Theme.of(context).textTheme.titleMedium!
                            .copyWith(
                              color: Theme.of(context).colorScheme.surface,
                            ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        'Phnom Penh • Public • \$450/yr',
                        style: Theme.of(context).textTheme.labelLarge!.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),

                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.bookmark, color: AppColors.primary),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
