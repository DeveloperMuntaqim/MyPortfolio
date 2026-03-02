import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool center;

  const SectionTitle({
    super.key,
    required this.title,
    this.subtitle,
    this.center = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: center ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        if (subtitle != null) ...[
          Text(
            subtitle!.toUpperCase(),
            style: AppTheme.darkTheme.textTheme.labelMedium?.copyWith(
              color: AppColors.primary,
              letterSpacing: 2,
              fontWeight: FontWeight.bold,
            ),
          ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, end: 0),
          const SizedBox(height: 8),
        ],
        Text(
          title,
          style: AppTheme.darkTheme.textTheme.displayMedium,
          textAlign: center ? TextAlign.center : TextAlign.start,
        ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.2, end: 0),
        const SizedBox(height: 16),
        Container(
          width: 60,
          height: 4,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(2),
          ),
        ).animate().scaleX(duration: 1000.ms, alignment: Alignment.centerLeft),
      ],
    );
  }
}
