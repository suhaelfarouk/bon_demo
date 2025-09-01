import 'package:flutter/material.dart';
import '../../constants/app_constants.dart';
import '../../constants/asset_constants.dart';
import '../../styles/color_styles.dart';
import '../common/custom_text.dart';
import '../common/custom_container.dart';
import '../common/lottie_animation.dart';

class RewardCard extends StatelessWidget {
  const RewardCard({
    super.key,
    required this.amount,
    this.width = AppConstants.rewardCardWidth,
    this.showAnimation = true,
    this.title = 'CONGRATULATIONS!',
    this.subtitle = 'You\'ve unlocked a cash reward of',
  });

  final double amount;
  final double width;
  final bool showAnimation;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      border: Border.all(color: AppColors.baseColorsPopBlack500, width: 1),
      child: Column(
        children: [
          SizedBox(height: AppConstants.spacingLarge),
          CustomText(
            text: title,
            fontSize: 15,
            fontStyle: FontStyle.italic,
            color: AppColors.baseColorsPopBlack100,
          ),
          CustomText(
            text: subtitle,
            fontSize: 19,
            letterSpacing: -1,
            fontWeight: FontWeight.w500,
            color: AppColors.baseColorsPopBlack500,
          ),
          _buildAmountDisplay(amount),
          if (showAnimation)
            LottieAnimation(
              assetPath: AssetConstants.lottieCoins,
              width: 200,
              height: 200,
            ),
        ],
      ),
    );
  }

  Widget _buildAmountDisplay(double amount) {
    return Wrap(
      children: [
        CustomText(
          text: '\$',
          fontSize: 40,
          height: 4.5,
          letterSpacing: -5,
          fontWeight: FontWeight.w900,
          googleFontFamily: 'DM Mono',
          color: AppColors.baseColorsPopBlack500,
        ),
        CustomText(
          text: amount.toInt().toString(),
          fontSize: 100,
          letterSpacing: -9,
          fontWeight: FontWeight.w900,
          color: AppColors.baseColorsPopBlack500,
        ),
      ],
    );
  }
}
