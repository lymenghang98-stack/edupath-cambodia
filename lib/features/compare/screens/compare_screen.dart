import 'package:flutter/material.dart';
import 'package:mobile_app/features/compare/widgets/compare_appbar.dart';
import 'package:mobile_app/features/compare/widgets/compare_category.dart';

class CompareScreen extends StatelessWidget {
  const CompareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.all(16),
            child: Column(
              children: [
                CompareAppbar(),

                const SizedBox(height: 16),

                CompareCategory(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
