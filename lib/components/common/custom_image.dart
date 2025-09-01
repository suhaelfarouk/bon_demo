import 'package:flutter/material.dart';

class CustomImage extends StatelessWidget {
  const CustomImage.asset({
    super.key,
    required this.assetPath,
    this.width,
    this.height,
    this.scale,
    this.fit,
  }) : isNetwork = false,
       networkUrl = null,
       errorWidget = null;

  const CustomImage.network({
    super.key,
    required this.networkUrl,
    this.width,
    this.height,
    this.scale,
    this.fit,
    this.errorWidget,
  }) : isNetwork = true,
       assetPath = null;

  final String? assetPath;
  final String? networkUrl;
  final bool isNetwork;
  final double? width;
  final double? height;
  final double? scale;
  final BoxFit? fit;
  final Widget? errorWidget;

  @override
  Widget build(BuildContext context) {
    if (isNetwork && networkUrl != null) {
      return Image.network(
        networkUrl!,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
          return errorWidget ?? const Icon(Icons.error);
        },
      );
    } else if (assetPath != null) {
      return Image.asset(
        assetPath!,
        width: width,
        height: height,
        scale: scale,
        fit: fit,
      );
    }
    return const SizedBox.shrink();
  }
}
