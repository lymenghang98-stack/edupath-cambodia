import 'package:flutter/material.dart';

import 'package:mobile_app/core/constants/app_colors.dart';

class ExploreCategory extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    const List<String> categories = [
      'University',
      'TVET & Skills',
      'Courses',
      'Schoolarships',
    ];

    return SizedBox(
      height: 45,
      child: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(width: 10),

        scrollDirection: .horizontal,

        itemCount: categories.length,
        itemBuilder: (context, index) => Container(
          padding: EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9999),
            color: AppColors.primary,
          ),
          child: Center(
            child: Text(
              categories[index],
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
        ),
      ),
    );
  }
}
