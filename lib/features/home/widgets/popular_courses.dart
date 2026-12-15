import 'package:flutter/material.dart';

class PopularCourses extends StatelessWidget {
  const PopularCourses({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,

        childAspectRatio: 4,

        mainAxisSpacing: 12,
      ),

      shrinkWrap: true,

      physics: NeverScrollableScrollPhysics(),

      itemCount: 2,

      itemBuilder: (context, index) => Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),

          border: BoxBorder.all(color: Theme.of(context).colorScheme.outline),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              Container(
                width: 64,

                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),

                  border: BoxBorder.all(
                    color: Theme.of(context).colorScheme.outline,
                  ),
                ),
                child: Icon(Icons.school, size: 28),
              ),

              const SizedBox(width: 10),

              Column(
                crossAxisAlignment: .start,
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    'Full-Stack Web & Flutter',
                    style: Theme.of(context).textTheme.titleLarge!
                        .copyWith(color: Theme.of(context).colorScheme.surface),
                  ),

                  Text(
                    'ISTAD • 6 Months • Phnom Penh',
                    style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    'Full-Stack Web & Flutter',
                    style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),

              Spacer(),

              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Theme.of(context).colorScheme.onSurface,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
