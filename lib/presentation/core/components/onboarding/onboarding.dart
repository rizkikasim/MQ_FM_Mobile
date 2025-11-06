import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/presentation/core/components/onboarding/onboarding_auth_checker.dart';
import 'package:mq_apps/presentation/core/components/onboarding/onboarding_page.dart';


class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _animationController;
  int _currentPageIndex = 0;
  final Duration _storyDuration = const Duration(seconds: 5);

  final List<Map<String, String>> onboardingData = [
    {
      "image": "assets/images/img_mosque_onboarding.png",
      "title1": "Your Guide for",
      "title2": "Sacred Journeys",
      "subtitle":
          "Siraj will leads you through every steps of your Umrah and Hajj experience",
    },
    {
      "image": "assets/images/img_mosque_onboarding.png",
      "title1": "Discover Peace",
      "title2": "in Holy Places",
      "subtitle": "Find tranquility and guidance in the Prophet's city.",
    },
    {
      "image": "assets/images/img_mosque_onboarding.png",
      "title1": "Start Your",
      "title2": "Blessed Path",
      "subtitle": "Let's begin this journey together. Yuk, Mulai!",
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _animationController =
        AnimationController(vsync: this, duration: _storyDuration)
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed) _onNextPage();
          });

    _startAnimation();
    checkAuthAndRedirect(context);
  }

  void _startAnimation() {
    _animationController
      ..stop()
      ..reset()
      ..forward();
  }

  void _onNextPage() {
    if (_currentPageIndex < onboardingData.length - 1) {
      _currentPageIndex++;
      _pageController.jumpToPage(_currentPageIndex);
    } else {
      _animationController.stop();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          PageView.builder(
            physics: const NeverScrollableScrollPhysics(),
            controller: _pageController,
            itemCount: onboardingData.length,
            onPageChanged: (index) {
              setState(() => _currentPageIndex = index);
              if (index < onboardingData.length) _startAnimation();
            },
            itemBuilder: (context, index) {
              final data = onboardingData[index];
              return OnboardingPage(
                image: data['image']!,
                title1: data['title1']!,
                title2: data['title2']!,
                subtitle: data['subtitle']!,
                pageIndex: index,
                currentPageIndex: _currentPageIndex,
                controller: _animationController,
                totalPage: onboardingData.length,
              );
            },
          ),
        ],
      ),
    );
  }
}
