import 'package:flutter/material.dart';
import 'package:quiz_app/core/resources/color_manager.dart';

import 'package:quiz_app/core/resources/font_managers.dart';
import 'package:quiz_app/core/resources/height_manger.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:quiz_app/core/resources/padding_values_manager.dart';
import 'package:quiz_app/core/resources/strings_values.dart';

class CustomBottomNavBarOnBoardgingScreen extends StatelessWidget {
  const CustomBottomNavBarOnBoardgingScreen({
    super.key,
    required this.dotCount,
    required this.onTapDotIndicator,
    required this.currentIndex,
    this.onTapNext,
    this.onTapSkip,
  });

  final GestureTapCallback? onTapNext;
  final GestureTapCallback? onTapSkip;
  final int dotCount;
  final int currentIndex;
  final void Function(int index) onTapDotIndicator;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: PaddingValuesManagers.p52,
        right: PaddingValuesManagers.p32,
        left: PaddingValuesManagers.p32,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: onTapSkip,
            child: const Text(
              StringsValues.kSkip,
              style: TextStyle(fontSize: FontSize.f15),
            ),
          ),
          DotsIndicator(
            onTap: (position) {
              onTapDotIndicator(position);
            },
            decorator: const DotsDecorator(
              activeSize: Size(
                HeightValuesManager.h12,
                HeightValuesManager.h12,
              ),
              size: Size(HeightValuesManager.h12, HeightValuesManager.h12),
              color: ColorManager.kGreyColor,
              activeColor: ColorManager.kDarkPanfseg,
            ),
            dotsCount: dotCount,
            position: currentIndex.toDouble(),
          ),
          InkWell(
            onTap: onTapNext,
            child: Text(
              currentIndex == dotCount - 1
                  ? StringsValues.kStart
                  : StringsValues.kNext,
              style: const TextStyle(
                fontSize: FontSize.f15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
