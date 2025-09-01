import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({
    super.key,
    this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.decoration,
    this.color,
    this.borderRadius,
    this.border,
    this.boxShadow,
  });

  final Widget? child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Decoration? decoration;
  final Color? color;
  final double? borderRadius;
  final Border? border;
  final List<BoxShadow>? boxShadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      decoration:
          decoration ??
          BoxDecoration(
            color: color,
            borderRadius: borderRadius != null
                ? BorderRadius.circular(borderRadius!)
                : null,
            border: border,
            boxShadow: boxShadow,
          ),
      child: child,
    );
  }
}
