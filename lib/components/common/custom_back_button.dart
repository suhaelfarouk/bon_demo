import 'package:flutter/material.dart';
import '../../styles/color_styles.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({
    super.key,
    this.onPressed,
    this.icon = Icons.arrow_back,
    this.size = 40,
    this.color,
    this.padding = const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
  });

  final VoidCallback? onPressed;
  final IconData icon;
  final double size;
  final Color? color;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed ?? () => Navigator.pop(context),
      child: Padding(
        padding: padding,
        child: Icon(
          icon,
          size: size,
          color: color ?? AppColors.baseColorsPopBlack500,
        ),
      ),
    );
  }
}
