import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class ProfileDetail extends StatelessWidget {
  const ProfileDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainer,

            border: Border.all(color: Theme.of(context).colorScheme.outline),

            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(30),

                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainer,

                    border: Border.all(
                      color: Theme.of(context).colorScheme.outline,
                    ),

                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    Icons.person_outline,
                    color: AppColors.brandIndigo,
                  ),
                ),

                const SizedBox(width: 12),

                Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'Username',
                      style: Theme.of(context).textTheme.displayMedium!
                          .copyWith(
                            color: Theme.of(context).colorScheme.surface,
                          ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      'username@student.edu.kh',
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 10),

                          decoration: BoxDecoration(
                            color: Theme.of(context)
                                .colorScheme
                                .surfaceContainer,

                            border: Border.all(
                              color: Theme.of(context).colorScheme.outline,
                            ),

                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            'BacII Graduate',
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 10),

                          decoration: BoxDecoration(
                            color: Theme.of(context)
                                .colorScheme
                                .surfaceContainer,

                            border: Border.all(
                              color: Theme.of(context).colorScheme.outline,
                            ),

                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            'BacII Graduate',
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Saved Items and Applications
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            // Saved items
            Container(
              width: 200,

              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),

              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainer,

                borderRadius: BorderRadius.circular(16),

                border: Border.all(
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.bookmark),

                  const SizedBox(width: 10),

                  Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        '3',
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          color: Theme.of(context).colorScheme.surface,
                        ),
                      ),

                      Text(
                        'Saved items',
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Application
            Container(
              width: 200,

              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),

              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainer,

                borderRadius: BorderRadius.circular(16),

                border: Border.all(
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.bookmark),

                  const SizedBox(width: 10),

                  Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        '3',
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          color: Theme.of(context).colorScheme.surface,
                        ),
                      ),

                      Text(
                        'Saved items',
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
