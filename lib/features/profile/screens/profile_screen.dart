import 'package:flutter/material.dart';
import 'package:mobile_app/features/profile/widgets/profile_detail.dart';
import 'package:mobile_app/features/profile/widgets/profile_header.dart';
import 'package:mobile_app/features/profile/widgets/profile_setting.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            children: [
              ProfileHeader(),

              const SizedBox(height: 16),

              ProfileDetail(),

              const SizedBox(height: 16),

              ProfileSetting(),
            ],
          ),
        ),
      ),
    );
  }
}
