import 'package:flutter/material.dart';
import '../../../Helper/Helpers.dart';

class DecorCircle extends StatelessWidget {
  final double diameter;
  final double opacity;
  final Color? color;
  
  const DecorCircle(
    this.diameter, {
    super.key,
    this.opacity = 0.08,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final circleColor = color ?? AppColors.accent;
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            circleColor.withOpacity(opacity * 1.4),
            circleColor.withOpacity(opacity),
            Colors.transparent,
          ],
          stops: const [0.0, 0.5, 1.0],
        ),
      ),
    );
  }
}
