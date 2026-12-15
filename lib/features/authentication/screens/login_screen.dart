import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';
import 'package:mobile_app/core/routes/app_routes.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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

              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(Icons.school_outlined, color: AppColors.surface),
              ),

              SizedBox(height: 12),
              Text(
                'Welcome back',
                style: Theme.of(context).textTheme.displayLarge!.copyWith(
                  color: Theme.of(context).colorScheme.surface,
                  fontSize: 28,
                ),
              ),

              Text(
                'Sign in to continue exploring universities & scholarships',
                style: Theme.of(context).textTheme.titleSmall!
                    .copyWith(color: Theme.of(context).colorScheme.onSurface),
              ),

              Spacer(),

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

              // Password
              Text(
                'Password',
                style: Theme.of(context).textTheme.titleSmall!
                    .copyWith(color: Theme.of(context).colorScheme.surface),
              ),

              SizedBox(height: 5),
              TextFormField(
                keyboardType: .visiblePassword,

                obscureText: true,

                decoration: InputDecoration(
                  prefixIcon: Icon(
                    Icons.lock_outline,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),

                  hintText: '••••••••••',

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 16),
              // Remember Me
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(context)
                              .colorScheme
                              .secondaryContainer,
                          border: Border.all(
                            color: Theme.of(context).colorScheme.onSurface,
                            width: 1,
                          ),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.check_rounded,
                            size: 18,
                            color: AppColors.surface,
                          ),
                        ),
                      ),

                      SizedBox(width: 10),
                      Text(
                        'Remember Me',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),

                  GestureDetector(
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.forgotPassword),
                    child: Text(
                      'Forgot password?',
                      style: Theme.of(context).textTheme.titleSmall!.copyWith(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16),
              ElevatedButton(
                style: ButtonStyle(
                  padding: WidgetStatePropertyAll(
                    EdgeInsets.symmetric(horizontal: 180, vertical: 15),
                  ),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                  ),

                  backgroundColor: WidgetStatePropertyAll(AppColors.primary),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.home);
                },
                child: Text(
                  'Log in ',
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
                  Text(
                    'New to Education & Skills Cambodia?',
                    style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(width: 5),

                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.register);
                    },
                    child: Text(
                      'Create account',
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
