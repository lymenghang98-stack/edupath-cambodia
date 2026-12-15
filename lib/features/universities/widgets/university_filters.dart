import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class UniversityFilters extends StatefulWidget {
  const UniversityFilters({super.key});

  @override
  State<UniversityFilters> createState() => _UniversityFiltersState();
}

class _UniversityFiltersState extends State<UniversityFilters> {
  int selectedIndex = 0;

  List<String> filters = [
    'All',
    'Public',
    'Private ',
    'Phnom Penh',
    'Siem Reab',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(width: 10),

        scrollDirection: .horizontal,

        itemCount: filters.length,
        itemBuilder: (context, index) {
          final categories = filters[index];

          return InkWell(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 2),

              decoration: BoxDecoration(
                color: selectedIndex == index
                    ? AppColors.primary
                    : Theme.of(context).colorScheme.surfaceContainer,

                borderRadius: BorderRadius.circular(9999),

                border: Border.all(
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
              child: Center(
                child: Text(
                  categories,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: selectedIndex == index
                        ? AppColors.lightBackground
                        : Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
