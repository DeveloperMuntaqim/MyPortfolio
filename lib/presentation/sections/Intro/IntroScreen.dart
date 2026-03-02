import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_portfolio/presentation/controllers/dashboard_controller.dart';
import 'package:get/get.dart' hide GetNumUtils;
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/responsive.dart';
import '../../widgets/animated_button.dart';
import 'Controller/IntroController.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(IntroController());
    final isDesktop = Responsive.isDesktop(context);
    final isTablet = Responsive.isTablet(context);

    return Container(
      padding:
          EdgeInsets.symmetric(horizontal: isDesktop ? 60 : 20, vertical: 30),
      constraints:
          const BoxConstraints(minHeight: 300), // Ensure full height feel
      child: isDesktop
          ? _buildDesktopLayout(context)
          : (isTablet
              ? _buildTabletLayout(context)
              : _buildMobileLayout(context)),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 6,
          child: _buildContent(context, isDesktop: true),
        ),
        Expanded(
          flex: 6,
          child: Align(
            alignment: Alignment.centerRight,
            child: HoverProfileImage(size: 400),
          ),
        ),
      ],
    );
  }

  Widget _buildTabletLayout(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildContent(context, isTablet: true),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: [
        _buildContent(context, isMobile: true),
      ],
    );
  }

  Widget _buildContent(BuildContext context,
      {bool isDesktop = false, bool isTablet = false, bool isMobile = false}) {
    final align = isMobile || isTablet
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.start;
    final textAlign = isMobile || isTablet ? TextAlign.center : TextAlign.start;
    DashboardController controller = Get.find();
    return Column(
      crossAxisAlignment: align,
      children: [
        if (isMobile || isTablet) ...[
          _buildProfileImage(size: isTablet ? 320 : 260),
          const SizedBox(height: 40),
        ],
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.primary.withOpacity(0.2)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.verified_rounded,
                  color: AppColors.primary, size: 16),
              const SizedBox(width: 8),
              Text(
                "Hi, It's Me",
                style: GoogleFonts.spaceGrotesk(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2, end: 0),

        const SizedBox(height: 32),

        // Main Title
        RichText(
          textAlign: textAlign,
          text: TextSpan(
            style: AppTheme.darkTheme.textTheme.displayLarge?.copyWith(
              fontSize: isDesktop ? 72 : (isTablet ? 56 : 42),
              height: 1.1,
            ),
            children: [
              const TextSpan(text: "Ghulam "),
              TextSpan(
                text: "Muntaqim\n",
                // style: TextStyle(
                //   color: Colors.transparent,
                //   shadows: [
                //     Shadow(color: AppColors.accent, offset: Offset(0, -5))
                //   ],
                //   decoration: TextDecoration.underline,
                //   decorationColor: AppColors.accent,
                // ),
              ),
              const TextSpan(text: "Flutter "),
              const TextSpan(
                text: "Developer",
                style: TextStyle(
                  color: Colors.transparent,
                  shadows: [
                    Shadow(color: AppColors.accent, offset: Offset(0, -5))
                  ],
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.accent,
                ),
              ),
            ],
          ),
        ).animate().fadeIn(delay: 200.ms).shimmer(duration: 2000.ms),

        const SizedBox(height: 24),

        // Subtitle
        SizedBox(
          width: isDesktop ? 600 : null,
          child: Text(
            "I transform complex problems into beautiful, high-performance mobile applications using Flutter and clean architecture.",
            style: AppTheme.darkTheme.textTheme.bodyLarge?.copyWith(
              color: AppColors.textSecondary,
              fontSize: isDesktop ? 20 : 16,
            ),
            textAlign: textAlign,
          ),
        ).animate().fadeIn(delay: 400.ms),

        const SizedBox(height: 48),

        // Buttons
        Wrap(
          spacing: 20,
          runSpacing: 20,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            AnimatedButton(
              text: "Explore Work",
              icon: Icons.arrow_outward_rounded,
              onPressed: () {
                // Navigator.pop(context);
                controller.scrollToSection(5);
              },
            ),
            AnimatedButton(
              text: "Contact Me",
              isPrimary: false,
              onPressed: () {
                // Navigator.pop(context);
                controller.scrollToSection(7);
              },
            ),
          ],
        ).animate().fadeIn(delay: 600.ms).moveY(begin: 20, end: 0),

        const SizedBox(height: 60),

        // Stats or Tech
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment:
              isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            _buildStat("3+", "Years Exp"),
            Container(
                height: 30,
                width: 1,
                color: AppColors.border,
                margin: const EdgeInsets.symmetric(horizontal: 24)),
            _buildStat("10+", "Projects"),
            Container(
                height: 30,
                width: 1,
                color: AppColors.border,
                margin: const EdgeInsets.symmetric(horizontal: 24)),
            _buildStat("100%", "Satisfaction"),
          ],
        ).animate().fadeIn(delay: 800.ms),
      ],
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      children: [
        Text(value,
            style: GoogleFonts.spaceGrotesk(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white)),
        Text(label,
            style: GoogleFonts.outfit(
                fontSize: 12, color: AppColors.textSecondary)),
      ],
    );
  }

  // Widget _buildProfileImage({double size = 520}) {
  //   return Container(
  //     width: size,
  //     height: size,
  //     decoration: BoxDecoration(
  //       borderRadius: BorderRadius.circular(2),
  //       image: const DecorationImage(
  //         image: AssetImage('assets/images/profile.png'),
  //         fit: BoxFit.fill,
  //       ),
  //       boxShadow: [
  //         BoxShadow(
  //           color: Colors.black.withOpacity(0.45),
  //           blurRadius: 80,
  //           offset: const Offset(0, 40),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildProfileImage({double size = 400}) {
    return SizedBox(
      width: size + 40,
      height: size + 60,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Transform.rotate(
            angle: 0.08,
            child: Container(
              width: size,
              height: size * 1.15,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                color: AppColors.primary.withOpacity(0.2),
              ),
            ),
          ),
          Transform.rotate(
            angle: -0.06,
            child: Container(
              width: size,
              height: size * 1.15,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                border: Border.all(color: Colors.white, width: 2),
                color: Colors.black,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  'assets/images/profile2.png', // ✅ FIX HERE
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildAbstractVisuals(BuildContext context, {double size = 500}) {
  //   return SizedBox(
  //     height: 0,
  //     // height: size,
  //     width: size,
  //     child: Stack(
  //       alignment: Alignment.center,
  //       children: [],
  //     ),
  //   );
  // }

  Widget _buildCodeSnippet() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(children: [
          CircleAvatar(radius: 6, backgroundColor: Colors.red.withOpacity(0.5)),
          const SizedBox(width: 8),
          CircleAvatar(
              radius: 6, backgroundColor: Colors.yellow.withOpacity(0.5)),
          const SizedBox(width: 8),
          CircleAvatar(
              radius: 6, backgroundColor: Colors.green.withOpacity(0.5)),
        ]),
        const SizedBox(height: 24),
        _codeLine("class Developer {", AppColors.secondary),
        _codeLine("  final String name = 'Ghulam';", AppColors.textPrimary),
        _codeLine("  final List<Skill> skills = [", AppColors.textPrimary),
        _codeLine("    'Flutter',", AppColors.green),
        _codeLine("    'Dart',", AppColors.green),
        _codeLine("    'Clean Arch'", AppColors.green),
        _codeLine("  ];", AppColors.textPrimary),
        _codeLine("  void createMagic() { ... }", AppColors.secondary),
        _codeLine("}", AppColors.secondary),
      ],
    );
  }

  Widget _codeLine(String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'monospace',
          color: color,
          fontSize: 14,
        ),
      ),
    );
  }
}

class HoverProfileImage extends StatefulWidget {
  final double size;
  const HoverProfileImage({this.size = 400, super.key});

  @override
  State<HoverProfileImage> createState() => _HoverProfileImageState();
}

class _HoverProfileImageState extends State<HoverProfileImage> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    final bool isMobile =
        MediaQuery.of(context).size.width < 768; // mobile breakpoint

    double size = widget.size;

    // 📱 Mobile → always profile2
    final imagePath = isMobile
        ? 'assets/images/profile2.png'
        : (_isHovering
            ? 'assets/images/profile2.png'
            : 'assets/images/profile.png');

    return MouseRegion(
      onEnter: isMobile ? null : (_) => setState(() => _isHovering = true),
      onExit: isMobile ? null : (_) => setState(() => _isHovering = false),
      child: SizedBox(
        width: size + 40,
        height: size + 60,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // BACK CARD
            AnimatedRotation(
              duration: const Duration(milliseconds: 300),
              turns: isMobile ? 0.08 : (_isHovering ? 0.08 : 0.02),
              child: Container(
                width: size,
                height: size * 1.15,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(26),
                  color: AppColors.primary.withOpacity(0.2),
                ),
              ),
            ),

            // FRONT CARD
            AnimatedRotation(
              duration: const Duration(milliseconds: 300),
              turns: isMobile ? 0.0 : (_isHovering ? 0.0 : -0.03),
              child: Container(
                width: size,
                height: size * 1.15,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(color: Colors.white, width: 2),
                  color: Colors.black,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
