import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

import 'onboarding_page_view.dart';

class OnboardingViewBody extends StatefulWidget {
  const OnboardingViewBody({super.key});

  @override
  State<OnboardingViewBody> createState() => _OnboardingViewBodyState();
}

class _OnboardingViewBodyState extends State<OnboardingViewBody> {
  late PageController pageController;
  int currentPage = 0;

  @override
  void initState() {
    pageController = PageController();
    pageController.addListener(() {
      setState(() {
        currentPage = pageController.page!.round();
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: OnboardingPageView(pageController: pageController)),
        DotsIndicator(dotsCount: 2, position: 0, decorator: DotsDecorator()),
        const SizedBox(height: 30),
        Visibility(
          visible: currentPage == 1 ? true : false,
          maintainSize: true,
          maintainState: true,
          maintainAnimation: true,
          child: ElevatedButton(
            onPressed: () {
              // Handle button press
            },
            child: const Text('ابدأ الان'),
          ),
        ),
        const SizedBox(height: 35),
      ],
    );
  }
}
