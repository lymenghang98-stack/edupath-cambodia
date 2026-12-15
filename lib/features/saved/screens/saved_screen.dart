import 'package:flutter/material.dart';
import 'package:mobile_app/features/saved/widgets/saved_header.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.all(16),
            child: Column(children: [SavedHeader()]),
          ),
        ),
      ),
    );
  }
}
