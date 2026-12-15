import 'package:flutter/material.dart';

class TvetCard extends StatelessWidget {
  const TvetCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(color: Theme.of(context).colorScheme.outline),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 150,

            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainer,

              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),

              border: Border.all(color: Theme.of(context).colorScheme.outline),
            ),
          ),

          Padding(
            padding: EdgeInsetsGeometry.all(12),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            '1.5M Youth TVET Initiative',
                            style: Theme.of(context).textTheme.titleLarge!
                                .copyWith(
                                  color: Theme.of(context).colorScheme.tertiary,
                                ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            'Free tuition + monthly stipend for eligible youth',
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

                    Icon(
                      Icons.verified_user_outlined,
                      color: Theme.of(context).colorScheme.tertiary,
                    ),

                    const SizedBox(width: 4),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
