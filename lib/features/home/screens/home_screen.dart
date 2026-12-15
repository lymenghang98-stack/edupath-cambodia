import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';
import 'package:mobile_app/features/home/widgets/explore_pathways.dart';
import 'package:mobile_app/features/home/widgets/featured_schoolarships.dart';
import 'package:mobile_app/features/home/widgets/featured_university.dart';
import 'package:mobile_app/features/home/widgets/home_search_bar.dart';
import 'package:mobile_app/features/home/widgets/popular_courses.dart';
import 'package:mobile_app/features/home/widgets/upcoming_edu_event.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,

        automaticallyImplyLeading: false,

        toolbarHeight: 65,

        title: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                border: BoxBorder.all(color: AppColors.brandViolet, width: 2),

                shape: BoxShape.circle,
              ),
              child: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
                radius: 28,
              ),
            ),

            SizedBox(width: 10),

            Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'Good morning',
                  style: Theme.of(context).textTheme.bodyMedium!
                      .copyWith(color: Theme.of(context).colorScheme.onSurface),
                ),

                Text(
                  'Username',
                  style: Theme.of(context).textTheme.headlineMedium!
                      .copyWith(color: Theme.of(context).colorScheme.surface),
                ),
              ],
            ),
          ],
        ),

        actionsPadding: EdgeInsets.symmetric(horizontal: 16),
        actions: [
          Container(
            decoration: BoxDecoration(
              border: BoxBorder.all(
                color: Theme.of(context).colorScheme.outline,
                width: 2,
              ),

              shape: BoxShape.circle,
            ),
            child: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
              radius: 24,
              child: Icon(
                Icons.notifications_outlined,
                color: Theme.of(context).colorScheme.surface,
              ),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              // Search Bar
              HomeSearchBar(),

              SizedBox(height: 24),

              // Explore pathways
              Text(
                'Explore pathways',
                style: Theme.of(context).textTheme.titleLarge!
                    .copyWith(color: Theme.of(context).colorScheme.surface),
              ),

              const SizedBox(height: 12),

              ExplorePathways(),

              const SizedBox(height: 24),

              // Featured university
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    'Featured university',
                    style: Theme.of(context).textTheme.titleLarge!
                        .copyWith(color: Theme.of(context).colorScheme.surface),
                  ),
                  Text(
                    'See all',
                    style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color: Theme.of(context).colorScheme.primaryContainer,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              SizedBox(height: 273, child: FeaturedUniversity()),

              const SizedBox(height: 24),

              // Featured scholarships
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    'Featured scholarships',
                    style: Theme.of(context).textTheme.titleLarge!
                        .copyWith(color: Theme.of(context).colorScheme.surface),
                  ),
                  Text(
                    'View all',
                    style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color: Theme.of(context).colorScheme.primaryContainer,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              FeaturedSchoolarships(),

              const SizedBox(height: 24),

              // Popular courses
              Text(
                'Popular courses',
                style: Theme.of(context).textTheme.titleLarge!
                    .copyWith(color: Theme.of(context).colorScheme.surface),
              ),

              const SizedBox(height: 12),

              PopularCourses(),

              const SizedBox(height: 24),

              // Upcoming education events
              Text(
                'Upcoming education events',
                style: Theme.of(context).textTheme.titleLarge!
                    .copyWith(color: Theme.of(context).colorScheme.surface),
              ),

              const SizedBox(height: 12),

              UpcomingEducationvent(),

              const SizedBox(height: 35),
            ],
          ),
        ),
      ),
    );
  }
}
