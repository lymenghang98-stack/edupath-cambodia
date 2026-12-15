import 'package:flutter/material.dart';
import 'package:mobile_app/features/tvet/widgets/tvet_card.dart';
import 'package:mobile_app/features/tvet/widgets/tvet_header.dart';
import 'package:mobile_app/features/tvet/widgets/tvet_trade_category.dart';
import 'package:mobile_app/features/tvet/widgets/tvet_training_program.dart';

class TvetScreen extends StatelessWidget {
  const TvetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                TvetHeader(),

                const SizedBox(height: 16),

                TvetCard(),

                const SizedBox(height: 16),

                TvetTradeCategory(),

                const SizedBox(height: 16),

                TvetTrainingProgram(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
