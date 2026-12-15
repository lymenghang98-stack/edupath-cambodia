import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';
import 'package:mobile_app/core/routes/app_routes.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              SizedBox(height: 10),

              InkWell(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainer,
                    shape: BoxShape.circle,

                    border: BoxBorder.all(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                  child: Icon(
                    Icons.arrow_back,
                    color: Theme.of(context).colorScheme.surface,
                  ),
                ),
              ),

              SizedBox(height: 24),

              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.onPrimaryFixed,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  Icons.lock_reset_outlined,
                  color: Theme.of(context).colorScheme.onPrimary,
                  size: 28,
                ),
              ),

              SizedBox(height: 12),
              Text(
                'Reset password',
                style: Theme.of(context).textTheme.displayLarge!.copyWith(
                  color: Theme.of(context).colorScheme.surface,
                  fontSize: 28,
                ),
              ),

              SizedBox(height: 8),

              Text(
                'Enter the email address linked to your student account and we will send a password reset link.',
                style: Theme.of(context).textTheme.titleSmall!
                    .copyWith(color: Theme.of(context).colorScheme.onSurface),
              ),

              SizedBox(height: 24),

              // Email Address
              Text(
                'Email Address',
                style: Theme.of(context).textTheme.titleSmall!
                    .copyWith(color: Theme.of(context).colorScheme.surface),
              ),

              SizedBox(height: 5),
              TextFormField(
                keyboardType: .emailAddress,

                decoration: InputDecoration(
                  prefixIcon: Icon(
                    Icons.email_outlined,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),

                  hintText: 'sokha.chan@student.edu.kh',

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 16),
              ElevatedButton(
                style: ButtonStyle(
                  padding: WidgetStatePropertyAll(
                    EdgeInsets.symmetric(horizontal: 144, vertical: 15),
                  ),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                  ),

                  backgroundColor: WidgetStatePropertyAll(AppColors.primary),
                ),
                onPressed: () {},
                child: Text(
                  'Send reset link',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: AppColors.surface,
                    letterSpacing: 0.1,
                    fontWeight: .w600,
                  ),
                ),
              ),

              Spacer(),

              Row(
                mainAxisAlignment: .center,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.login);
                    },
                    child: Text(
                      'Return to Login',
                      style: Theme.of(context).textTheme.titleSmall!.copyWith(
                        color: Theme.of(context).colorScheme.primaryContainer,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 14),
            ],
          ),
        ),
      ),
    );
  }
}
