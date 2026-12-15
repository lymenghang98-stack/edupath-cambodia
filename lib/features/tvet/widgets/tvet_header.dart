import 'package:flutter/material.dart';

class TvetHeader extends StatelessWidget {
  const TvetHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return // back
    Row(
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.outline,
              width: 2,
            ),
            shape: BoxShape.circle,
          ),
          child: CircleAvatar(
            radius: 28,
            backgroundColor: Theme.of(context).colorScheme.surfaceContainer,

            child: IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.arrow_back,
                color: Theme.of(context).colorScheme.surface,
                size: 28,
              ),
            ),
          ),
        ),

        const SizedBox(width: 12),

        Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              'TVET & Vocational Skills',
              style: Theme.of(context).textTheme.titleLarge!
                  .copyWith(color: Theme.of(context).colorScheme.surface),
            ),

            Text(
              'MoLVT accredited trades & hands-on training',
              style: Theme.of(context).textTheme.bodyMedium!
                  .copyWith(color: Theme.of(context).colorScheme.onSurface),
            ),
          ],
        ),
      ],
    );
  }
}
