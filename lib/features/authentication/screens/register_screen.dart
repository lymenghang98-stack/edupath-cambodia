import 'package:flutter/material.dart';
import 'package:mobile_app/core/constants/app_colors.dart';
import 'package:mobile_app/core/routes/app_routes.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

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

              SizedBox(height: 12),
              Text(
                'Create account',
                style: Theme.of(context).textTheme.displayLarge!.copyWith(
                  color: Theme.of(context).colorScheme.surface,
                  fontSize: 28,
                ),
              ),

              Text(
                'Start discovering universities, TVET, and scholarships',
                style: Theme.of(context).textTheme.titleSmall!
                    .copyWith(color: Theme.of(context).colorScheme.onSurface),
              ),

              Spacer(),

              // Full Name
              Text(
                'Full Name',
                style: Theme.of(context).textTheme.titleSmall!
                    .copyWith(color: Theme.of(context).colorScheme.surface),
              ),

              SizedBox(height: 5),
              TextFormField(
                keyboardType: .emailAddress,

                decoration: InputDecoration(
                  hintText: 'Sokha Chan',

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 16),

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
                  hintText: 'At least 8 characters',

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 16),

              // Confirm Password
              Text(
                'Confirm Password',
                style: Theme.of(context).textTheme.titleSmall!
                    .copyWith(color: Theme.of(context).colorScheme.surface),
              ),

              SizedBox(height: 5),

              TextFormField(
                keyboardType: .visiblePassword,

                obscureText: true,

                decoration: InputDecoration(
                  hintText: 'Re-enter Password',

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 16),

              ElevatedButton(
                style: ButtonStyle(
                  padding: WidgetStatePropertyAll(
                    EdgeInsets.symmetric(horizontal: 140, vertical: 15),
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
                  'Create account ',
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
                    'Already registered?',
                    style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(width: 5),

                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.login);
                    },
                    child: Text(
                      'Log in',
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
