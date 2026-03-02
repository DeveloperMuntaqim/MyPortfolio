import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';

class AnimatedButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool isPrimary;
  final double? width;

  const AnimatedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.isPrimary = true,
    this.width,
  });

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: widget.width,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: widget.isPrimary
                ? (_isHovered
                    ? AppColors.heroGradient // Gradient on hover
                    : AppColors.primaryGradient)
                : null,
            color: widget.isPrimary ? null : Colors.transparent,
            border: widget.isPrimary
                ? null
                : Border.all(
                    color: _isHovered ? AppColors.primary : AppColors.border,
                    width: 1.5,
                  ),
            boxShadow: _isHovered && widget.isPrimary
                ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.4),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                    BoxShadow(
                      color: AppColors.secondary.withOpacity(0.3),
                      blurRadius: 40,
                      spreadRadius: -5,
                    ),
                  ]
                : [],
          ),
          transform: Matrix4.identity()..scale(_isHovered ? 1.05 : 1.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                widget.text,
                style: AppTheme.darkTheme.textTheme.labelLarge?.copyWith(
                  color:
                      widget.isPrimary ? Colors.white : AppColors.textPrimary,
                  fontSize: 16,
                  letterSpacing: 1,
                ),
              ),
              if (widget.icon != null) ...[
                const SizedBox(width: 8),
                Icon(
                  widget.icon,
                  size: 18,
                  color:
                      widget.isPrimary ? Colors.white : AppColors.textPrimary,
                ).animate(target: _isHovered ? 1 : 0).moveX(begin: 0, end: 4),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
