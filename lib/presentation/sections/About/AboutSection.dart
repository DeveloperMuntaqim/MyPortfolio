import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/responsive.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/section_title.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: isDesktop ? 60 : 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
              title: "Who am I?", subtitle: "About Me", center: false),
          const SizedBox(height: 60),
          isDesktop ? _buildDesktopBento(context) : _buildMobileLayout(context),
        ],
      ),
    );
  }

  Widget _buildDesktopBento(BuildContext context) {
    return SizedBox(
      height: 500,
      child: Row(
        children: [
          // Left Column (Text + Bio)
          Expanded(
            flex: 4,
            child: Column(
              children: [
                Expanded(
                  flex: 2,
                  child: GlassCard(
                    opacity: 0.05,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Driven by Innovation",
                          style: GoogleFonts.spaceGrotesk(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "I am a software engineer specializing in Flutter development. I don't just write code; I craft digital solutions that solve real-world problems with elegance and efficiency.",
                          style: AppTheme.darkTheme.textTheme.bodyLarge,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  flex: 1,
                  child: Row(
                    children: [
                      Expanded(
                          child: _buildBentoItem(
                              context, "3+", "Years Exp", AppColors.primary)),
                      const SizedBox(width: 20),
                      Expanded(
                          child: _buildBentoItem(
                              context, "10+", "Projects", AppColors.secondary)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          // Right Column (Visuals/More Stats)
          Expanded(
            flex: 3,
            child: Column(
              children: [
                // Removed redundant Tech Stack card (moved to Skills section)
                const SizedBox(height: 20),
                Expanded(
                  child: GlassCard(
                    backgroundColor: AppColors.primary.withOpacity(0.1),
                    child: Center(
                      child: Text(
                        "Available for \nFreelance Projects",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: [
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Driven by Innovation",
                style: GoogleFonts.spaceGrotesk(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              const SizedBox(height: 16),
              Text(
                "I am a software engineer specializing in Flutter development. I don't just write code; I craft digital solutions that solve real-world problems.",
                style: AppTheme.darkTheme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
                child: _buildBentoItem(
                    context, "3+", "Years Exp", AppColors.primary)),
            const SizedBox(width: 16),
            Expanded(
                child: _buildBentoItem(
                    context, "10+", "Projects", AppColors.secondary)),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildBentoItem(
      BuildContext context, String value, String label, Color color) {
    return GlassCard(
      opacity: 0.05,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.outfit(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _techChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Text(
        label,
        style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
      ),
    );
  }
}
