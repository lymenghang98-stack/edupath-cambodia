import 'package:flutter/material.dart';
import 'package:mobile_app/core/routes/app_routes.dart';
import 'package:mobile_app/features/onboarding/screens/onboading2_screen.dart';
import 'package:mobile_app/features/onboarding/screens/onboading3_screen.dart';
import 'package:mobile_app/features/onboarding/screens/onboading_screen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class PageScroller extends StatefulWidget {
  const PageScroller({super.key});

  @override
  State<PageScroller> createState() => _PageScrollerState();
}

class _PageScrollerState extends State<PageScroller> {
  final PageController page = PageController();

  @override
  void dispose() {
    page.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      OnboadingScreen(
        onNext: () {
          page.nextPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
      ),
      Onboading2Screen(
        onNext: () {
          page.nextPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
      ),
      Onboading3Screen(
        onNext: () {
          Navigator.pushReplacementNamed(context, AppRoutes.login);
        },
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  SmoothPageIndicator(
                    controller: page,
                    count: pages.length,
                    effect: ExpandingDotsEffect(),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.login);
                    },
                    child: Text(
                      'Skip',
                      style: Theme.of(context).textTheme.labelLarge!.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: PageView.builder(
                controller: page,
                itemCount: pages.length,
                itemBuilder: (context, index) {
                  return pages[index];
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
