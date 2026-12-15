import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';

class HomeSearchBar extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeSearchBar> createState() => _HomeSearchBarState();
}

class _HomeSearchBarState extends State<HomeSearchBar> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Theme.of(context).colorScheme.outline),
          borderRadius: BorderRadius.circular(16),
        ),

        prefixIcon: Icon(Icons.search, color: AppColors.primary),

        hintText: 'Search universities, TVET, scholarships...',
        hintStyle: Theme.of(context).textTheme.bodyLarge!
            .copyWith(color: Theme.of(context).colorScheme.onSurface),

        suffixIcon: Icon(
          Icons.tune_outlined,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}
