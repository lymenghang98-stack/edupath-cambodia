import 'package:flutter/material.dart';

class UniversitySearchBar extends StatelessWidget {
  const UniversitySearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Theme.of(context).colorScheme.outline),
          borderRadius: BorderRadius.circular(16),
        ),

        prefixIcon: Icon(
          Icons.search,
          color: Theme.of(context).colorScheme.onSurface,
        ),

        hintText: 'Search majors, provinces, schools...',
        hintStyle: Theme.of(context).textTheme.bodyLarge!
            .copyWith(color: Theme.of(context).colorScheme.onSurface),
      ),
    );
  }
}
