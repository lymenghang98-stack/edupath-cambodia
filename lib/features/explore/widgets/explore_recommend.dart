import 'package:flutter/material.dart';

class ExploreRecommendOpportunities extends StatelessWidget {
  const ExploreRecommendOpportunities({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> exploreRecommendOpportunities = [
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

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,

        mainAxisSpacing: 12,
      ),

      shrinkWrap: true,

      physics: NeverScrollableScrollPhysics(),

      itemCount: exploreRecommendOpportunities.length,
      itemBuilder: (context, index) {
        final items = exploreRecommendOpportunities[index];

        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(16),
            border: BoxBorder.all(color: Theme.of(context).colorScheme.outline),
          ),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Container(
                height: 240,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),

                  border: BoxBorder.all(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
              ),

              Spacer(),

              Padding(
                padding: EdgeInsetsGeometry.all(12),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text(
                          items['title'],
                          style: Theme.of(context).textTheme.titleLarge!
                              .copyWith(
                                color: Theme.of(context).colorScheme.surface,
                              ),
                        ),

                        Icon(
                          items['icon'],
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ],
                    ),

                    Text(
                      items['location'],
                      style: Theme.of(context).textTheme.titleSmall!.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),

                    SizedBox(height: 5),

                    Row(
                      children: [
                        for (var categoy in items['categories'])
                          Container(
                            margin: EdgeInsets.only(left: 0, right: 10),

                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(9999),

                              border: Border.all(
                                color: Theme.of(context).colorScheme.outline,
                              ),
                            ),
                            child: Text(
                              categoy,
                              style: Theme.of(context).textTheme.titleSmall!
                                  .copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface,
                                  ),
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Divider(color: Theme.of(context).colorScheme.onSurface),

                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text(
                          '${items['detail']}',
                          style: Theme.of(context).textTheme.bodyLarge!
                              .copyWith(
                                color: Theme.of(context).colorScheme.surface,
                              ),
                        ),

                        Text(
                          items['fee'],
                          style: Theme.of(context).textTheme.titleMedium!
                              .copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .primaryContainer,
                                letterSpacing: 1,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
