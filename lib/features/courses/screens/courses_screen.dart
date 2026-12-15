import 'package:flutter/material.dart';
import 'package:mobile_app/features/courses/widgets/courses_filters.dart';
import 'package:mobile_app/features/courses/widgets/courses_header.dart';
import 'package:mobile_app/features/courses/widgets/courses_popular_courses.dart';
import 'package:mobile_app/features/courses/widgets/courses_recommend.dart';
import 'package:mobile_app/features/courses/widgets/courses_search_appbar.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                CoursesHeader(),

                const SizedBox(height: 16),

                CoursesSearchAppbar(),

                const SizedBox(height: 12),

                CoursesFilters(),

                const SizedBox(height: 12),

                CoursesPopularCourses(),

                const SizedBox(height: 16),

                CoursesRecommend(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
