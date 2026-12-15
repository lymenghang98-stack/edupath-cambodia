import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class UniDetailHeader extends StatelessWidget {
  const UniDetailHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return // back
    Container(
      width: double.infinity,
      height: 270,
      decoration: BoxDecoration(color: Theme.of(context).colorScheme.outline),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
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
                    backgroundColor: Theme.of(context)
                        .colorScheme
                        .secondaryContainer,

                    child: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.arrow_back,
                        color: AppColors.lightBackground,
                        size: 28,
                      ),
                    ),
                  ),
                ),

                // Share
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
                    backgroundColor: Theme.of(context)
                        .colorScheme
                        .secondaryContainer,

                    child: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.bookmark_outline,
                        color: AppColors.lightBackground,
                        size: 28,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const Spacer(),

            Row(
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,

                    border: Border.all(color: AppColors.brandIndigo, width: 2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    Icons.school_outlined,
                    size: 32,
                    color: AppColors.primary,
                  ),
                ),

                const SizedBox(width: 10),

                Column(
                  crossAxisAlignment: .start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.success,

                        borderRadius: BorderRadius.circular(9999),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.verified_outlined, size: 20),

                          const SizedBox(width: 5),

                          Text(
                            'MoEYS Accredited',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      'Royal University of Phnom Penh',
                      style: Theme.of(context).textTheme.displayMedium!
                          .copyWith(color: AppColors.lightBackground),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
