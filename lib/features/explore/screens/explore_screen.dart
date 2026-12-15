import 'package:flutter/material.dart';

import 'package:mobile_app/features/explore/widgets/explore_appbar.dart';
import 'package:mobile_app/features/explore/widgets/explore_category.dart';
import 'package:mobile_app/features/explore/widgets/explore_filter.dart';
import 'package:mobile_app/features/explore/widgets/explore_recommend.dart';
import 'package:mobile_app/features/explore/widgets/explore_search_bar.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                ExploreAppbar(),
          
                const SizedBox(height: 16),
          
                ExploreSearchBar(),
          
                const SizedBox(height: 12),
          
                ExploreFilter(),
          
                const SizedBox(height: 16),
          
                ExploreCategory(),
          
                const SizedBox(height: 16),
          
                // Recommended opportunities
                Text(
                  'Recommended opportunities',
                  style: Theme.of(context).textTheme.titleLarge!
                      .copyWith(color: Theme.of(context).colorScheme.surface),
                ),
          
                const SizedBox(height: 12),
          
                ExploreRecommendOpportunities(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
