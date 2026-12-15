import 'package:flutter/material.dart';

import 'package:mobile_app/features/university_details/widgets/uni_detail_about.dart';

import 'package:mobile_app/features/university_details/widgets/uni_detail_header.dart';
import 'package:mobile_app/features/university_details/widgets/uni_detail_contact.dart';
import 'package:mobile_app/features/university_details/widgets/uni_detail_info.dart';

class UniversityDetailsScreen extends StatelessWidget {
  const UniversityDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              UniDetailHeader(),

              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    SizedBox(child: UniDetailInfo()),

                    const SizedBox(height: 16),

                    UniDetailAbout(),

                    const SizedBox(height: 16),

                    UniDetailContact(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
