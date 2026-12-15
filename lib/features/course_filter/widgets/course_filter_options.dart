import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class CourseFilterOptions extends StatefulWidget {
  const CourseFilterOptions({super.key});

  @override
  State<CourseFilterOptions> createState() => _CourseFilterOptionsState();
}

class _CourseFilterOptionsState extends State<CourseFilterOptions> {
  final Set<String> selectedTypes = {'University', 'TVET'};
  String province = 'Phnom Penh';
  String district = 'All Districts';
  String major = 'Computer Science';
  String educationLevel = 'Bachelor';
  String duration = '4 Years';
  String schedule = 'Morning';
  String studyFormat = 'On-campus';

  double tuition = 1200;
  bool scholarshipOnly = true;

  final List<String> educationTypes = [
    'University',
    'TVET',
    'Short Course',
    'Scholarship',
  ];

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(title, style: Theme.of(context).textTheme.labelLarge),
    );
  }

  Widget choiceChip(
    String title, {
    required bool selected,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primary
              : theme.colorScheme.surfaceContainer,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? AppColors.primary : theme.colorScheme.outline,
          ),
        ),
        child: Text(
          title,
          style: theme.textTheme.labelSmall!.copyWith(
            color: selected ? Colors.white : theme.colorScheme.onSurface,
          ),
        ),
      ),
    );
  }

  Widget dropdownField(
    String title,
    String value,
    List<String> items,
    ValueChanged<String?> onChanged,
  ) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sectionTitle(title),
        Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: theme.colorScheme.outline),
            color: theme.colorScheme.surfaceContainer,
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              iconSize: 16,
              dropdownColor: theme.colorScheme.surfaceContainer,
              style: theme.textTheme.bodySmall,
              items: items.map((item) {
                return DropdownMenuItem(
                  value: item,
                  child: Text(item, overflow: TextOverflow.ellipsis),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Education type
        sectionTitle('Education type'),

        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: educationTypes.map((type) {
            return choiceChip(
              type,
              selected: selectedTypes.contains(type),
              onTap: () {
                setState(() {
                  if (selectedTypes.contains(type)) {
                    selectedTypes.remove(type);
                  } else {
                    selectedTypes.add(type);
                  }
                });
              },
            );
          }).toList(),
        ),

        const SizedBox(height: 14),

        // Province and District
        Row(
          children: [
            Expanded(
              child: dropdownField('Province', province, [
                'Phnom Penh',
                'Siem Reap',
                'Battambang',
              ], (value) => setState(() => province = value!)),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: dropdownField('District', district, [
                'All Districts',
                'Toul Kork',
                'Chamkar Mon',
              ], (value) => setState(() => district = value!)),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // Major and Education level
        Row(
          children: [
            Expanded(
              child: dropdownField('Major or skill', major, [
                'Computer Science',
                'Engineering',
                'Business',
              ], (value) => setState(() => major = value!)),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: dropdownField('Education level', educationLevel, [
                'Bachelor',
                'Master',
                'Associate',
                'Certificate',
              ], (value) => setState(() => educationLevel = value!)),
            ),
          ],
        ),

        const SizedBox(height: 14),

        // Tuition fee
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            sectionTitle('Tuition fee range'),
            Text(
              '\$0 - \$${tuition.toInt()}/yr',
              style: theme.textTheme.labelSmall,
            ),
          ],
        ),

        Slider(
          value: tuition,
          min: 0,
          max: 5000,
          divisions: 50,
          activeColor: AppColors.primary,
          onChanged: (value) {
            setState(() => tuition = value);
          },
        ),

        const SizedBox(height: 8),

        // Study duration
        sectionTitle('Study duration'),

        Wrap(
          spacing: 6,
          children: ['< 6 Months', '1-2 Years', '4 Years'].map((item) {
            return choiceChip(
              item,
              selected: duration == item,
              onTap: () => setState(() => duration = item),
            );
          }).toList(),
        ),

        const SizedBox(height: 12),

        // Schedule and format
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sectionTitle('Study schedule'),
                  Wrap(
                    spacing: 4,
                    children: ['Morning', 'Evening'].map((item) {
                      return choiceChip(
                        item,
                        selected: schedule == item,
                        onTap: () => setState(() => schedule = item),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sectionTitle('Study format'),
                  Wrap(
                    spacing: 4,
                    children: ['On-campus', 'Hybrid'].map((item) {
                      return choiceChip(
                        item,
                        selected: studyFormat == item,
                        onTap: () => setState(() => studyFormat = item),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        // Scholarship available
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: theme.colorScheme.outline),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Scholarship available',
                      style: theme.textTheme.titleSmall,
                    ),
                    Text(
                      'Show only programs with grants',
                      style: theme.textTheme.bodySmall!.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),

              Checkbox(
                value: scholarshipOnly,
                activeColor: AppColors.brandViolet,
                shape: const CircleBorder(),
                onChanged: (value) {
                  setState(() => scholarshipOnly = value!);
                },
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),
      ],
    );
  }
}
