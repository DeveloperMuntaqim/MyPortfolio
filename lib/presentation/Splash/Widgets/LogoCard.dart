import 'package:flutter/material.dart';
import 'package:flutter_portfolio/Helper/Helpers.dart';
import 'package:google_fonts/google_fonts.dart';

class LogoCard extends StatelessWidget {
  final bool isWeb;
  const LogoCard({super.key, required this.isWeb});

  @override
  Widget build(BuildContext context) {
    final double size = isWeb ? 160 : 120;

    return Hero(
      tag: 'gm-hero',
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(size * 0.3),
          gradient: AppColors.accentGradient,
          boxShadow: [
            BoxShadow(
              color: AppColors.accent.withOpacity(0.4),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 40,
              offset: const Offset(0, 15),
            ),
          ],
        ),
        child: Center(
          child: Text(
            'GM',
            style: GoogleFonts.exo(
              fontSize: isWeb ? 52 : 42,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 2,
            ),
          ),
        ),
      ),
    );
  }
}
