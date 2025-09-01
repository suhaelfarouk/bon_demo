import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.fontSize = 16,
    this.fontWeight = FontWeight.normal,
    this.color,
    this.textAlign,
    this.letterSpacing,
    this.height,
    this.fontStyle,
    this.maxLines,
    this.overflow,
    this.useGoogleFont = true,
    this.googleFontFamily = 'Hanken Grotesk',
  });

  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final double? letterSpacing;
  final double? height;
  final FontStyle? fontStyle;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool useGoogleFont;
  final String googleFontFamily;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color ?? Theme.of(context).textTheme.bodyLarge?.color,
        letterSpacing: letterSpacing,
        height: height,
        fontStyle: fontStyle,
        fontFamily: useGoogleFont
            ? GoogleFonts.getFont(googleFontFamily).fontFamily
            : null,
      ),
    );
  }
}
