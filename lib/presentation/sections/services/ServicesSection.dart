import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/responsive.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/section_title.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final services = [
      {
        "title": "Mobile App\nDevelopment",
        "desc":
            "Native & Cross-platform apps that run smoothly on iOS and Android.",
        "icon": Icons.phone_iphone_rounded,
        "color": AppColors.primary
      },
      // {
      //   "title": "Web\nDevelopment",
      //   "desc":
      //       "Responsive, high-performance web applications using Flutter Web & React.",
      //   "icon": Icons.laptop_mac_rounded,
      //   "color": AppColors.secondary
      // },
      // {
      //   "title": "UI/UX\nDesign",
      //   "desc":
      //       "User-centric design with focusing on engagement and accessibility.",
      //   "icon": Icons.brush_rounded,
      //   "color": AppColors.accent
      // },
      // {
      //   "title": "Backend\nIntegration",
      //   "desc":
      //       "Seamless API integration, Firebase setup, and database management.",
      //   "icon": Icons.storage_rounded,
      //   "color": AppColors.purple
      // },
    ];

    final isDesktop = Responsive.isDesktop(context);

    return Container(
      padding:
          EdgeInsets.symmetric(horizontal: isDesktop ? 60 : 20, vertical: 80),
      child: Column(
        children: [
          const SectionTitle(title: "What I Do", subtitle: "Services"),
          const SizedBox(height: 60),
          Center(
            child: Wrap(
              spacing: 24,
              runSpacing: 24,
              alignment: WrapAlignment.center,
              children: services
                  .map(
                    (service) => _ServiceCard(service: service)
                        .animate()
                        .fadeIn(delay: 200.ms)
                        .slideY(begin: 0.2, end: 0),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatefulWidget {
  final Map<String, dynamic> service;
  const _ServiceCard({required this.service});

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final color = widget.service["color"] as Color;
    final isDesktop = Responsive.isDesktop(context);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: 300.ms,
        transform: Matrix4.identity()..translate(0.0, _isHovered ? -10.0 : 0.0),
        child: GlassCard(
          borderRadius: BorderRadius.circular(24),
          padding: const EdgeInsets.all(32),
          backgroundColor: _isHovered ? color.withOpacity(0.1) : null,
          borderGradient: _isHovered
              ? LinearGradient(
                  colors: [color.withOpacity(0.5), Colors.transparent])
              : null,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: isDesktop || Responsive.isTablet(context)
                ? MainAxisAlignment.spaceBetween
                : MainAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(widget.service["icon"],
                    color: _isHovered ? Colors.white : color, size: 32),
              ).animate(target: _isHovered ? 1 : 0).scale(
                  begin: const Offset(1, 1), end: const Offset(1.1, 1.1)),
              isDesktop || Responsive.isTablet(context)
                  ? const SizedBox(height: 20)
                  : const SizedBox(height: 20),
              Text(
                widget.service["title"],
                style: AppTheme.darkTheme.textTheme.headlineSmall?.copyWith(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                widget.service["desc"],
                style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
