import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';
import 'package:mobile_app/core/routes/app_routes.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,

        actionsPadding: EdgeInsets.symmetric(horizontal: 16),
        actions: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(9999),

              border: BoxBorder.all(
                color: Theme.of(context).colorScheme.outline,
              ),
            ),
            child: Text(
              'v1.0 • Cambodia',
              style: Theme.of(context).textTheme.labelSmall!
                  .copyWith(color: Theme.of(context).colorScheme.onSurface),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Center(
          child: Column(
            children: [
              Spacer(),

              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.brandIndigo, AppColors.brandViolet],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Icon(
                    Icons.school_outlined,
                    size: 36,
                    color: AppColors.surface,
                  ),
                ),
              ),

              SizedBox(height: 24),

              // Education & Skills Cambodia
              Text(
                'Education & Skills Cambodia',
                style: Theme.of(context).textTheme.displayLarge!.copyWith(
                  fontSize: 28,
                  fontWeight: .bold,
                  letterSpacing: -0.25,
                  color: Theme.of(context).colorScheme.surface,
                ),
              ),

              SizedBox(height: 8),

              Text(
                textAlign: .center,
                'Your gateway to Cambodian universities, TVET \ntrades, courses, and scholarships.',
                style: Theme.of(context).textTheme.bodyMedium!
                    .copyWith(color: Theme.of(context).colorScheme.onSurface),
              ),

              SizedBox(height: 24),

              // Banner
              Container(
                width: 358,
                height: 194,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.brandIndigo, AppColors.brandViolet],
                  ),
                  borderRadius: BorderRadius.circular(20),

                  border: BoxBorder.all(
                    color: Theme.of(context).colorScheme.outline,
                  ),

                  image: DecorationImage(
                    image: AssetImage('assets/images/splash/splash_image.png'),

                    fit: BoxFit.cover,
                  ),
                ),
              ),

              Spacer(),

              // Get Started
              ElevatedButton(
                style: ButtonStyle(
                  padding: WidgetStatePropertyAll(
                    EdgeInsets.symmetric(horizontal: 155, vertical: 15),
                  ),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                  ),

                  backgroundColor: WidgetStatePropertyAll(AppColors.primary),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.onboading1);
                },
                child: Text(
                  'Get Started',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: AppColors.surface,
                    letterSpacing: 0.1,
                    fontWeight: .w600,
                  ),
                ),
              ),

              SizedBox(height: 12),

              Text(
                'Empowering youth across all 25 provinces',
                style: Theme.of(context).textTheme.bodyMedium!
                    .copyWith(color: Theme.of(context).colorScheme.onSurface),
              ),

              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
