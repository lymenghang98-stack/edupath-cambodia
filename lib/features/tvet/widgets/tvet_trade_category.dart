import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class TvetTradeCategory extends StatelessWidget {
  const TvetTradeCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          'Trade categories',
          style: Theme.of(context).textTheme.titleLarge!
              .copyWith(color: Theme.of(context).colorScheme.surface),
        ),

        const SizedBox(height: 8),

        GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 5,

            mainAxisExtent: 80,
            mainAxisSpacing: 8,
          ),

          shrinkWrap: true,

          physics: NeverScrollableScrollPhysics(),

          itemCount: 8,

          itemBuilder: (context, index) => Container(
            width: 83.5,
            height: 54,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),

              color: AppColors.primary,
            ),
            child: Column(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.computer_outlined,
                    color: AppColors.lightBackground,
                    size: 28,
                  ),
                ),

                Text(
                  'IT',
                  style: Theme.of(context).textTheme.titleMedium!
                      .copyWith(color: AppColors.lightBackground),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
