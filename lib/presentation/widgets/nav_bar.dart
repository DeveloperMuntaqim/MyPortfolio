import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';
import '../controllers/dashboard_controller.dart';
import 'glass_card.dart';

class NavBar extends GetView<DashboardController> {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 20,
      left: 0,
      right: 0,
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Responsive.isDesktop(context)
              ? _buildDesktopNav(context)
              : _buildMobileNav(context),
        )
            .animate()
            .fadeIn(duration: 800.ms)
            .slideY(begin: -1, end: 0, curve: Curves.easeOutBack),
      ),
    );
  }

  Widget _buildDesktopNav(BuildContext context) {
    return GlassCard(
      borderRadius: BorderRadius.circular(100),
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
      opacity: 0.1, // Glass effect
      blur: 20,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildLogo(),
          const SizedBox(width: 48),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(controller.sections.length, (index) {
              final section = controller.sections[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Obx(() {
                  final isActive = controller.rxActiveSection.value == index;
                  return _NavItem(
                    title: section["name"],
                    isActive: isActive,
                    onTap: () => controller.scrollToSection(index),
                  );
                }),
              );
            }),
          ),
          const SizedBox(width: 48),
          _buildActionBtn(),
        ],
      ),
    );
  }

  Widget _buildMobileNav(BuildContext context) {
    return GlassCard(
      borderRadius: BorderRadius.circular(100),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      opacity: 0.1,
      blur: 20,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildLogo(),
          IconButton(
            icon: const Icon(Icons.menu_rounded, color: AppColors.primary),
            onPressed: () => Scaffold.of(context).openEndDrawer(),
          ),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 40,
          width: 40,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppColors.heroGradient,
          ),
          // child: ClipRRect(
          //   borderRadius: BorderRadius.circular(100),
          //   child: Image.asset(
          //     "assets/images/profile.png",
          //     fit: BoxFit.fill,
          //   ),
          // ),
          child: Center(
            child: Text(
              "GM",
              style: GoogleFonts.spaceGrotesk(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 18,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionBtn() {
    return InkWell(
      onTap: () => controller.scrollToSection(7),
      borderRadius: BorderRadius.circular(30),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Text(
          "Let's Talk",
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final inactiveColor = AppColors.textSecondary;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color:
                widget.isActive ? AppColors.surfaceLight : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            widget.title,
            style: GoogleFonts.outfit(
              color:
                  widget.isActive || _isHovered ? Colors.white : inactiveColor,
              fontWeight: widget.isActive ? FontWeight.w600 : FontWeight.normal,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}
