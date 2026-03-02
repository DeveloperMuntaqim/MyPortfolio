import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyText extends StatelessWidget {
  final String text;
  final Color color;
  final double fontSize;
  final bool bold;
  final TextDecoration? decoration;
  final int? maxLines;
  final FontWeight fontWeight;
  final TextAlign align;
  final double? letterSpacing;
  final double? height;
  
  const MyText({
    super.key,
    required this.text,
    this.decoration,
    this.color = Colors.white,
    this.fontSize = 14,
    this.maxLines,
    this.fontWeight = FontWeight.normal,
    this.bold = false,
    this.align = TextAlign.left,
    this.letterSpacing,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : TextOverflow.visible,
      style: GoogleFonts.exo(
        color: color,
        fontSize: fontSize,
        decoration: decoration,
        fontWeight: bold ? FontWeight.bold : fontWeight,
        letterSpacing: letterSpacing,
        height: height,
      ),
      textAlign: align,
    );
  }
}

class GradientText extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Gradient gradient;
  
  const GradientText({
    super.key,
    required this.text,
    required this.gradient,
    this.fontSize = 14,
    this.fontWeight = FontWeight.normal,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => gradient.createShader(bounds),
      child: Text(
        text,
        style: GoogleFonts.exo(
          color: Colors.white,
          fontSize: fontSize,
          fontWeight: fontWeight,
        ),
      ),
    );
  }
}
