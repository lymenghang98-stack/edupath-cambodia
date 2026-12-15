import 'package:flutter/material.dart';
import 'package:mobile_app/features/universities/widgets/university_card.dart';
import 'package:mobile_app/features/universities/widgets/university_filters.dart';
import 'package:mobile_app/features/universities/widgets/university_header.dart';
import 'package:mobile_app/features/universities/widgets/university_search_bar.dart';

class UniversityScreen extends StatelessWidget {
  const UniversityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            children: [
              UniversityHeader(),

              const SizedBox(height: 16),

              UniversitySearchBar(),

              const SizedBox(height: 12),

              UniversityFilters(),

              const SizedBox(height: 20),

              UniversityCard(),
            ],
          ),
        ),
      ),
    );
  }
}
