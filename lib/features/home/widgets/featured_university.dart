import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class FeaturedUniversity extends StatelessWidget {
  const FeaturedUniversity({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> featuredUniversity = [
      {
        'title': 'Cambodia Academy of Digital Technology',
        'location': 'Chroy Changvar, Phnom Penh',
        'type': 'Public',
        'categories': ['Computer Science', 'Telecom'],
        'detail': 'Scholarships available',
        'program': 42,
        'fee': '\$800/yr',
        'icon': Icons.verified,
      },

      {
        'title': 'Royal University of Phnom Penh',
        'location': 'Toul Kork, Phnom Penh',
        'type': 'Public',
        'categories': ['IT Engineering', 'International Business'],
        'detail': '42 Bachelor & Master',
        'program': 28,
        'fee': '\$450/yr',
        'icon': Icons.verified,
      },

      {
        'title': 'National University of Battambang',
        'location': 'Battambang Province',
        'type': 'Public',
        'categories': ['Agriculture & IT'],
        'detail': '',
        'program': 14,
        'fee': '\$380/yr',
        'icon': Icons.verified,
      },
    ];

    return ListView.separated(
      separatorBuilder: (context, index) => SizedBox(width: 12),

      scrollDirection: .horizontal,

      shrinkWrap: true,

      itemCount: featuredUniversity.length,
      itemBuilder: (context, index) {
        final items = featuredUniversity[index];

        return Container(
          width: 310,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(16),
            border: BoxBorder.all(color: Theme.of(context).colorScheme.outline),
          ),
          child: Padding(
            padding: EdgeInsetsGeometry.all(12),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Container(
                  width: 80,
                  height: 30,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainer,

                    border: BoxBorder.all(
                      color: Theme.of(context).colorScheme.outline,
                    ),

                    borderRadius: BorderRadius.circular(9999),
                  ),
                  child: Row(
                    mainAxisAlignment: .center,

                    children: [
                      Icon(items['icon'], size: 14, color: AppColors.success),

                      SizedBox(width: 5),

                      Text(
                        items['type'],
                        style: Theme.of(context).textTheme.labelLarge!.copyWith(
                          color: Theme.of(context).colorScheme.surface,
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                Text(
                  items['title'],
                  style: Theme.of(context).textTheme.titleLarge!
                      .copyWith(color: Theme.of(context).colorScheme.surface),
                ),

                Text(
                  items['location'],
                  style: Theme.of(context).textTheme.titleSmall!
                      .copyWith(color: Theme.of(context).colorScheme.onSurface),
                ),

                const SizedBox(height: 20),

                Divider(color: Theme.of(context).colorScheme.onSurface),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text(
                      '${items['program']}'
                      ' '
                      'Programs',
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Theme.of(context).colorScheme.surface,
                      ),
                    ),

                    Text(
                      items['fee'],
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
