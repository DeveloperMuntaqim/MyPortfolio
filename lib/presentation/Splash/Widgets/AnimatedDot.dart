import 'package:flutter/material.dart';
import '../../../Helper/Helpers.dart';

class AnimatedDots extends StatelessWidget {
  final double progress;
  const AnimatedDots({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    final int active = (progress * 4).clamp(0, 3).floor();
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (i) {
        final bool isActive = i == active;
        final bool isPassed = i < active;
        
        return AnimatedContainer(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
          margin: const EdgeInsets.symmetric(horizontal: 5),
          width: isActive ? 24 : 10,
          height: 10,
          decoration: BoxDecoration(
            color: isActive 
              ? AppColors.accent 
              : (isPassed ? AppColors.accent.withOpacity(0.5) : AppColors.border),
            borderRadius: BorderRadius.circular(5),
            boxShadow: isActive
              ? [
                  BoxShadow(
                    color: AppColors.accent.withOpacity(0.4),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  )
                ]
              : [],
          ),
        );
      }),
    );
  }
}
