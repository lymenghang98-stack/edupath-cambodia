import 'package:flutter/material.dart';

import 'package:mobile_app/core/routes/app_routes.dart';

import 'package:mobile_app/core/themes/app_theme.dart';
import 'package:mobile_app/core/themes/theme_provider.dart';

import 'package:mobile_app/features/authentication/screens/forgot_password_screen.dart';
import 'package:mobile_app/features/authentication/screens/login_screen.dart';
import 'package:mobile_app/features/authentication/screens/register_screen.dart';

import 'package:mobile_app/features/bottom_nav/screens/bottom_nav_screen.dart';
import 'package:mobile_app/features/compare/screens/compare_screen.dart';
import 'package:mobile_app/features/course_details/screens/course_details_screen.dart';
import 'package:mobile_app/features/course_filter/screens/course_filter_screen.dart';
import 'package:mobile_app/features/courses/screens/courses_screen.dart';
import 'package:mobile_app/features/explore/screens/explore_screen.dart';
import 'package:mobile_app/features/home/screens/home_screen.dart';
import 'package:mobile_app/features/notifications/screens/notifications_screen.dart';

import 'package:mobile_app/features/onboarding/widgets/page_scroller.dart';
import 'package:mobile_app/features/profile/screens/profile_screen.dart';
import 'package:mobile_app/features/saved/screens/saved_screen.dart';
import 'package:mobile_app/features/scholarships/screens/scholarship_screen.dart';

import 'package:mobile_app/features/splash/screens/splash_screen.dart';
import 'package:mobile_app/features/tvet/screens/tvet_screen.dart';
import 'package:mobile_app/features/universities/screens/university_screen.dart';
import 'package:mobile_app/features/university_details/screens/uni_details_screen.dart';

import 'package:provider/provider.dart';

class EduPathApp extends StatelessWidget {
  const EduPathApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EduPath Cambodia',
      themeMode: themeProvider.themeMode,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,

      initialRoute: AppRoutes.scholarships,
      routes: {
        AppRoutes.splash: (context) => const SplashScreen(),

        AppRoutes.onboading1: (context) => PageScroller(),

        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.register: (context) => const RegisterScreen(),
        AppRoutes.forgotPassword: (context) => const ForgotPasswordScreen(),

        AppRoutes.home: (context) => const HomeScreen(),

        AppRoutes.bottonNav: (context) => const BottomNavScreen(),

        AppRoutes.explore: (context) => const ExploreScreen(),
        AppRoutes.universityDetail: (context) =>
            const UniversityDetailsScreen(),

        AppRoutes.compare: (context) => const CompareScreen(),
        AppRoutes.saved: (context) => const SavedScreen(),
        AppRoutes.universities: (context) => const UniversityScreen(),
        AppRoutes.tvet: (context) => const TvetScreen(),
        AppRoutes.courses: (context) => const CoursesScreen(),

        AppRoutes.notification: (context) => const NotificationsScreen(),
        AppRoutes.scholarships: (context) => const ScholarshipScreen(),
        AppRoutes.profile: (context) => const ProfileScreen(),

        AppRoutes.courseFilter: (context) => const CourseFilterScreen(),
        AppRoutes.courseDetails: (context) => const CourseDetailsScreen(),
      },
    );
  }
}
