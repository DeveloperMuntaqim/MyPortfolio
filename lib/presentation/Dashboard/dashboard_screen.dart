import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../controllers/dashboard_controller.dart';
import '../widgets/animated_button.dart';
import '../sections/Intro/IntroScreen.dart';
import '../sections/About/AboutSection.dart';
import '../sections/Skill/SkillSection.dart';
import '../sections/services/ServicesSection.dart'; // New
import '../sections/experience/ExperienceSection.dart';
import '../sections/recent_works/RecentWorksSection.dart';
import '../sections/process/ProjectSection.dart';
import '../sections/contact/ContactMeSection.dart';
import '../sections/Footer/FooterSection.dart';
import '../widgets/nav_bar.dart';

// Note: Ensure imports match the moved/renamed file paths.
// Some files might still have old names if I didn't rename files inside folders yet.

class Dashboard extends GetView<DashboardController> {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    // Determine if we need to initialize controller (if not using bindings yet)
    // For simplicity, we can put Get.put here or use bindings. Use Get.put for now.
    final controller = Get.put(DashboardController());

    return Scaffold(
      backgroundColor: AppColors.background,
      endDrawer: Responsive.isMobile(context)
          ? _buildDrawer(context, controller)
          : null,
      body: SafeArea(
        child: Stack(
          children: [
            _buildBackgroundEffects(),
            SingleChildScrollView(
              controller: controller.scrollController,
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  SizedBox(height: 100), // Top spacing for the floating navbar
                  _Section(id: 0, child: IntroScreen(key: controller.introKey)),
                  _Section(
                      id: 1, child: AboutSection(key: controller.aboutKey)),
                  _Section(
                      id: 2, child: SkillSection(key: controller.skillsKey)),
                  _Section(
                      id: 3,
                      child:
                          ServicesSection(key: controller.servicesKey)), // New
                  _Section(
                      id: 4,
                      child: ExperienceSection(
                          key: controller
                              .experienceKey)), // Resequence IDs not strictly needed but good for consistency
                  _Section(
                      id: 5,
                      child: RecentWorksSection(key: controller.projectsKey)),
                  _Section(
                      id: 6,
                      child: ProjectProcessSection(key: controller.processKey)),
                  _Section(
                      id: 7,
                      child: ContactMeSection(key: controller.contactKey)),
                  FooterSection(key: controller.footerKey),
                ],
              ),
            ),
            const NavBar(), // Floating Navbar on top
          ],
        ),
      ),
      floatingActionButton: Obx(() => controller.rxIsScrolled.value
          ? FloatingActionButton(
              onPressed: controller.scrollToTop,
              backgroundColor: AppColors.primary,
              child: const Icon(Icons.arrow_upward, color: Colors.white),
            )
          : const SizedBox.shrink()),
    );
  }

  PreferredSizeWidget _buildAppBar(
      BuildContext context, DashboardController controller) {
    return AppBar(
      toolbarHeight: 90,
      backgroundColor: Colors
          .transparent, // Handled by Obx usually, or keep transparent for glass effect
      flexibleSpace: Obx(() => Container(
            color: controller.rxIsScrolled.value
                ? AppColors.background.withOpacity(0.9)
                : Colors.transparent,
            child: controller.rxIsScrolled.value
                ? const SizedBox.expand() // Could add blur here if needed
                : null,
          )),
      elevation: 0,
      title: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: Row(
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  "assets/images/logo.png",
                  fit: BoxFit.cover,
                ),
              ),
              // child: Center(
              //   child: Text(
              //     "GM",
              //     style: GoogleFonts.spaceGrotesk(
              //       fontWeight: FontWeight.bold,
              //       color: Colors.white,
              //     ),
              //   ),
              // ),
            ),
            if (!Responsive.isMobile(context)) ...[
              const SizedBox(width: 12),
              Text(
                "Ghulam Muntaqim",
                style: AppTheme.darkTheme.textTheme.headlineSmall,
              ),
            ],
          ],
        ),
      ),
      actions: [
        if (Responsive.isDesktop(context))
          Padding(
            padding: const EdgeInsets.only(right: 32.0),
            child: Row(
              children: [
                ...List.generate(controller.sections.length, (index) {
                  final section = controller.sections[index];
                  return Obx(() {
                    final isActive = controller.rxActiveSection.value == index;
                    return TextButton(
                      onPressed: () => controller.scrollToSection(index),
                      style: TextButton.styleFrom(
                        foregroundColor: isActive
                            ? AppColors.primary
                            : AppColors.textSecondary,
                      ),
                      child: Text(
                        section["name"],
                        style: TextStyle(
                          fontWeight:
                              isActive ? FontWeight.bold : FontWeight.normal,
                          fontSize: 16,
                        ),
                      ),
                    );
                  });
                }),
                const SizedBox(width: 24),
                AnimatedButton(
                  text: "Resume",
                  onPressed: () {}, // Download resume
                  icon: Icons.download,
                ),
              ],
            ),
          )
        else
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
      ],
    );
  }

  Widget _buildDrawer(BuildContext context, DashboardController controller) {
    return Drawer(
      backgroundColor: AppColors.surface,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 40),
          ...List.generate(controller.sections.length, (index) {
            final section = controller.sections[index];
            return ListTile(
              leading: Icon(section["icon"], color: AppColors.primary),
              title: Text(section["name"],
                  style: AppTheme.darkTheme.textTheme.bodyLarge),
              onTap: () {
                Navigator.pop(context);
                controller.scrollToSection(index);
              },
            );
          }),
        ],
      ),
    );
  }

  Widget _buildBackgroundEffects() {
    return Positioned.fill(
      child: Stack(
        children: [
          // Add floating orbs or gradients here
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 500,
              height: 500,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withOpacity(0.05),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.1),
                    blurRadius: 100,
                    spreadRadius: 20,
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final int id;
  final Widget child;
  const _Section({required this.id, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      // key will be assigned in child usually, or we can wrap here if controller keys were passed to this widget
      child: child,
    );
  }
}
