
import 'package:flutter/material.dart';
import 'package:mobile_app/features/scholarships/widgets/scholarship_card.dart';
import 'package:mobile_app/features/scholarships/widgets/scholarship_filters.dart';
import 'package:mobile_app/features/scholarships/widgets/scholarship_header.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class ScholarshipScreen extends StatefulWidget {
  const ScholarshipScreen({super.key});

  @override
  State<ScholarshipScreen> createState() => _ScholarshipScreenState();
}

class _ScholarshipScreenState extends State<ScholarshipScreen> {
  int selectedIndex = 0;

  final List<String> filters = [
    'All Grants',
    'Full Scholarships',
    'Partial',
  ];

  final List<Map<String, dynamic>> scholarships = [
    {
      'category': 'Full Scholarship',
      'title': 'Techo Digital Talent Scholarship',
      'organization': 'Ministry of Post & Telecom (CADT)',
      'eligibility':
          'Cambodian national, BacII Grade A-C, Math & Logic pass',
      'deadline': 'May 15, 2026',
      'amount': '\$3,200+',
      'color': AppColors.success,
      'button': 'Apply on official portal',
      'type': 'Full Scholarship',
    },
    {
      'category': 'Partial • 50%',
      'title': 'STEM Women Leadership Grant',
      'organization': 'Institute of Technology of Cambodia (ITC)',
      'eligibility':
          'Female high school graduates entering Engineering',
      'deadline': 'Jun 10, 2026',
      'amount': '\$1,500',
      'color': AppColors.primary,
      'button': 'View application guide',
      'type': 'Partial',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredScholarships = scholarships.where((item) {
      if (selectedIndex == 0) return true;
      if (selectedIndex == 1) {
        return item['type'] == 'Full Scholarship';
      }
      return item['type'] == 'Partial';
    }).toList();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ScholarshipHeader(),

              const SizedBox(height: 16),

              ScholarshipFilters(
                filters: filters,
                selectedIndex: selectedIndex,
                onChanged: (index) {
                  setState(() {
                    selectedIndex = index;
                  });
                },
              ),

              const SizedBox(height: 16),

              Expanded(
                child: ListView.separated(
                  itemCount: filteredScholarships.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    return ScholarshipCard(
                      scholarship: filteredScholarships[index],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
