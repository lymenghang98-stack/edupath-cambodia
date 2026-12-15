import 'package:flutter/material.dart';

class ExplorePathways extends StatelessWidget {
  const ExplorePathways({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> explorePathWays = [
      {
        'title': 'Universities',
        'available': 48,
        'detail': 'campuses',
        'icon': Icons.account_balance,
      },

      {
        'title': 'TVET & Skills',
        'available': 36,
        'detail': 'trades',
        'icon': Icons.build,
      },

      {
        'title': 'Courses',
        'available': 120,
        'detail': 'program',
        'icon': Icons.menu_book,
      },

      {
        'title': 'Universities',
        'available': 24,
        'detail': 'open now',
        'icon': Icons.workspace_premium,
      },
    ];

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,

        mainAxisSpacing: 12,

        childAspectRatio: 2,
      ),

      shrinkWrap: true,

      physics: const NeverScrollableScrollPhysics(),

      itemCount: explorePathWays.length,

      itemBuilder: (context, index) => Container(
        width: 173,
        height: 66,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainer,
          borderRadius: BorderRadius.circular(16),
          border: BoxBorder.all(color: Theme.of(context).colorScheme.outline),
        ),
        child: Padding(
          padding: EdgeInsetsGeometry.all(12),
          child: Row(
            crossAxisAlignment: .center,
            mainAxisAlignment: .center,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.onPrimaryFixed,

                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(explorePathWays[index]['icon'], size: 26),
              ),

              const SizedBox(width: 15),

              Column(
                crossAxisAlignment: .start,
                mainAxisAlignment: .center,
                children: [
                  Text(
                    explorePathWays[index]['title'],
                    style: Theme.of(context).textTheme.titleMedium!
                        .copyWith(color: Theme.of(context).colorScheme.surface),
                  ),

                  Text(
                    '${explorePathWays[index]['available']} ${explorePathWays[index]['detail']}',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
