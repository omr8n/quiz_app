import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:quiz_app/core/resources/const_values.dart';
import 'package:quiz_app/core/resources/height_manger.dart';

import 'package:quiz_app/core/resources/routes_manager.dart';

import 'package:quiz_app/view/on_boarding/widgets/custom_bottom_nav_bar_on_boargin_screen.dart';

import '../widgets/on_boarding_item.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNext(BuildContext context) {
    if (_currentIndex == ConstValue.onBoardingListConst.length - 1) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        RoutesName.kLoginScreen,
        (route) => false,
      );
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _onTapDot(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomBottomNavBarOnBoardgingScreen(
        dotCount: ConstValue.onBoardingListConst.length,
        onTapDotIndicator: _onTapDot,
        currentIndex: _currentIndex, // خليها int
        onTapNext: () => _onNext(context),
        onTapSkip: () {
          Navigator.pushNamedAndRemoveUntil(
            context,
            RoutesName.kLoginScreen,
            (route) => false,
          );
        },
      ),
      body: SafeArea(
        child: PageView.builder(
          controller: _pageController,
          itemCount: ConstValue.onBoardingListConst.length,
          onPageChanged: (index) {
            setState(() => _currentIndex = index);
          },
          itemBuilder: (context, index) => OnBoardingItem(
            onBoardingModel: ConstValue.onBoardingListConst[index],
          ),

          //  SvgPicture.asset(
          //   height: HeightValuesManager.h400,
          //   "assets/images/onboardingImageone.svg",
          // ),
        ),
      ),
    );
  }
}
