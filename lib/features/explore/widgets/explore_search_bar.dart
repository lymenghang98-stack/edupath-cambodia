import 'package:flutter/material.dart';

import 'package:mobile_app/core/constants/app_colors.dart';

class ExploreSearchBar extends StatelessWidget {
  const ExploreSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Theme.of(context).colorScheme.outline),
          borderRadius: BorderRadius.circular(16),
        ),

        prefixIcon: Icon(Icons.search, color: AppColors.primary),

        hintText: 'Search majors, provinces, schools...',
        hintStyle: Theme.of(context).textTheme.bodyLarge!
            .copyWith(color: Theme.of(context).colorScheme.onSurface),

        
      ),
    );
  }
}
