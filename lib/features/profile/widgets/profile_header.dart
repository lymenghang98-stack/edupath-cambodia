import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Text(
              'Profile',
              style: Theme.of(context).textTheme.displayMedium!
                  .copyWith(color: Theme.of(context).colorScheme.surface),
            ),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),

              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainer,

                borderRadius: BorderRadius.circular(9999),

                border: Border.all(
                  color: Theme.of(context).colorScheme.outline,
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.edit_outlined, size: 20),

                  const SizedBox(width: 5),

                  Text(
                    'Edit Profile',
                    style: Theme.of(context).textTheme.labelLarge,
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
