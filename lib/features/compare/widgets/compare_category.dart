import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class CompareCategory extends StatelessWidget {
  const CompareCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            // Compare Category
            ...List.generate(
              3,
              (index) => Container(
                padding: EdgeInsets.symmetric(horizontal: 38, vertical: 7),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainer,

                  borderRadius: BorderRadius.circular(20),

                  border: Border.all(color: AppColors.primary, width: 1.5),
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      child: Text(
                        'RUPP',
                        style: Theme.of(context).textTheme.titleMedium!
                            .copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .surfaceContainer,
                            ),
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      'Public',
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: Theme.of(context).colorScheme.surface,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Annual Tuition (USD)
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainer,

            borderRadius: BorderRadius.circular(20),

            border: Border.all(color: Theme.of(context).colorScheme.outline),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'Annual Tuition (USD)',
                  style: Theme.of(context).textTheme.titleLarge!
                      .copyWith(color: Theme.of(context).colorScheme.onSurface),
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    // Compare Category
                    ...List.generate(
                      3,
                      (index) => Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),

                          border: Border.all(
                            color: AppColors.primary,
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              '\$450',
                              style: Theme.of(context).textTheme.titleMedium!
                                  .copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface,
                                  ),
                            ),

                            const SizedBox(height: 5),

                            Text(
                              'Lowest',
                              style: Theme.of(context).textTheme.titleMedium!
                                  .copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Study Duration
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainer,

            borderRadius: BorderRadius.circular(20),

            border: Border.all(color: Theme.of(context).colorScheme.outline),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'Study Duration',
                  style: Theme.of(context).textTheme.titleLarge!
                      .copyWith(color: Theme.of(context).colorScheme.onSurface),
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    // Compare Category
                    ...List.generate(
                      3,
                      (index) => Text(
                        '3 Years',
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: Theme.of(context).colorScheme.surface,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Location
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainer,

            borderRadius: BorderRadius.circular(20),

            border: Border.all(color: Theme.of(context).colorScheme.outline),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'Location',
                  style: Theme.of(context).textTheme.titleLarge!
                      .copyWith(color: Theme.of(context).colorScheme.onSurface),
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    // Compare Category
                    ...List.generate(
                      3,
                      (index) => Text(
                        'Toul Kork',
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: Theme.of(context).colorScheme.surface,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Admission
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainer,

            borderRadius: BorderRadius.circular(20),

            border: Border.all(color: Theme.of(context).colorScheme.outline),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'Admission',
                  style: Theme.of(context).textTheme.titleLarge!
                      .copyWith(color: Theme.of(context).colorScheme.onSurface),
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    // Compare Category
                    ...List.generate(
                      3,
                      (index) => Text(
                        'BacII Pass',
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: Theme.of(context).colorScheme.surface,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Scholarships
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainer,

            borderRadius: BorderRadius.circular(20),

            border: Border.all(color: Theme.of(context).colorScheme.outline),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'Scholarships',
                  style: Theme.of(context).textTheme.titleLarge!
                      .copyWith(color: Theme.of(context).colorScheme.onSurface),
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    // Compare Category
                    ...List.generate(
                      3,
                      (index) => Text(
                        'MoEYS Merit',
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: Theme.of(context).colorScheme.primaryContainer,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Qualification Awarded
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainer,

            borderRadius: BorderRadius.circular(20),

            border: Border.all(color: Theme.of(context).colorScheme.outline),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'Qualification Awarded',
                  style: Theme.of(context).textTheme.titleLarge!
                      .copyWith(color: Theme.of(context).colorScheme.onSurface),
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    // Compare Category
                    ...List.generate(
                      3,
                      (index) => Text(
                        'BSc / BA',
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: Theme.of(context).colorScheme.surface,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
