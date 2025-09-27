import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:quiz_app/core/resources/font_managers.dart';
import 'package:quiz_app/core/resources/height_manger.dart';

import 'package:quiz_app/models/on_boarding_screen/on_boarding_screen_model.dart';

class OnBoardingItem extends StatelessWidget {
  const OnBoardingItem({super.key, required this.onBoardingModel});

  final OnBoardingModel onBoardingModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 46),
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                height: HeightValuesManager.h400,
                onBoardingModel.onBoardingImage,
              ),
              const SizedBox(height: HeightValuesManager.h108),
              Text(
                onBoardingModel.onBoardingTitle,
                style: const TextStyle(
                  fontSize: FontSize.f32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: HeightValuesManager.h24),
              Text(
                textAlign: TextAlign.center,
                onBoardingModel.onBoardingDesc,
                style: const TextStyle(fontSize: FontSize.f21),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
