import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LottieAnimation extends StatelessWidget {
  const LottieAnimation({
    super.key,
    required this.assetPath,
    this.width = 200,
    this.height = 200,
    this.fit = BoxFit.contain,
    this.repeat = true,
    this.animate = true,
    this.reverse = false,
    this.controller,
  });

  final String assetPath;
  final double width;
  final double height;
  final BoxFit fit;
  final bool repeat;
  final bool animate;
  final bool reverse;
  final AnimationController? controller;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Lottie.asset(
        assetPath,
        width: width,
        height: height,
        fit: fit,
        repeat: repeat,
        animate: animate,
        reverse: reverse,
        controller: controller,
      ),
    );
  }
}
