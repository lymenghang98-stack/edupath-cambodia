import 'package:flutter/material.dart';

class UpcomingEducationvent extends StatelessWidget {
  const UpcomingEducationvent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),

        border: BoxBorder.all(color: Theme.of(context).colorScheme.outline),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),

              border: BoxBorder.all(
                color: Theme.of(context).colorScheme.outline,
              ),
            ),
          ),

          Padding(
            padding: EdgeInsetsGeometry.all(16),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'Apr 24, 2026 • Koh Pich, Phnom Penh',
                  style: Theme.of(context).textTheme.titleSmall!
                      .copyWith(color: Theme.of(context).colorScheme.onSurface),
                ),

                const SizedBox(height: 4),

                Text(
                  'Cambodia STEM & Career Expo 2026',
                  style: Theme.of(context).textTheme.titleLarge!
                      .copyWith(color: Theme.of(context).colorScheme.surface),
                ),

                const SizedBox(height: 4),

                Text(
                  'Meet 35+ university admissions teams and apply for on-spot TVET grants.',
                  style: Theme.of(context).textTheme.titleSmall!
                      .copyWith(color: Theme.of(context).colorScheme.onSurface),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
