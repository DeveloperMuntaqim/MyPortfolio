import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/responsive.dart';
import '../../widgets/gradient_text.dart';
import '../../widgets/section_title.dart';

class ProjectProcessSection extends StatefulWidget {
  const ProjectProcessSection({super.key});

  @override
  State<ProjectProcessSection> createState() => _ProjectProcessSectionState();
}

class _ProjectProcessSectionState extends State<ProjectProcessSection> {
  final List<Map<String, dynamic>> steps = [
    {
      "number": "01",
      "title": "Discovery",
      "description":
          "Understanding your vision through detailed discussions to define scope and goals.",
      "icon": Icons.lightbulb_rounded,
      "color": AppColors.primary,
    },
    {
      "number": "02",
      "title": "Planning",
      "description":
          "Creating detailed roadmap with milestones and timelines for efficient development.",
      "icon": Icons.architecture_rounded,
      "color": AppColors.secondary,
    },
    {
      "number": "03",
      "title": "Design",
      "description":
          "Crafting wireframes and prototypes focused on exceptional user experience.",
      "icon": Icons.palette_rounded,
      "color": AppColors.purple,
    },
    {
      "number": "04",
      "title": "Launch",
      "description":
          "Implementation with clean code, testing, and seamless deployment.",
      "icon": Icons.rocket_launch_rounded,
      "color": AppColors.accent,
    },
  ];

  final List<bool> _visibleSteps = [false, false, false, false];

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isTablet = Responsive.isTablet(context);

    return VisibilityDetector(
      key: const Key("process-section"),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.15) {
          for (int i = 0; i < steps.length; i++) {
            Future.delayed(Duration(milliseconds: 200 + i * 150), () {
              if (mounted) {
                setState(() => _visibleSteps[i] = true);
              }
            });
          }
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: isDesktop ? 60 : 20),
        child: Column(
          children: [
            const SectionTitle(title: "My Process", subtitle: "Workflow"),
            SizedBox(height: isDesktop ? 60 : 40),
            isDesktop
                ? _buildDesktopLayout(context)
                : isTablet
                    ? _buildTabletLayout(context)
                    : _buildMobileLayout(context),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(steps.length, (index) {
        final step = steps[index];
        final isLast = index == steps.length - 1;

        return Expanded(
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 500),
            opacity: _visibleSteps[index] ? 1 : 0,
            child: AnimatedSlide(
              duration: const Duration(milliseconds: 500),
              offset: _visibleSteps[index] ? Offset.zero : const Offset(0, 0.2),
              child: Row(
                children: [
                  Expanded(child: _ProcessCard(step: step)),
                  if (!isLast)
                    Container(
                      width: 40,
                      height: 2,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            (step["color"] as Color).withOpacity(0.5),
                            AppColors.border,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(1),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildTabletLayout(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 24,
        mainAxisSpacing: 24,
        childAspectRatio: 1.1,
      ),
      itemCount: steps.length,
      itemBuilder: (context, index) {
        return _ProcessCard(step: steps[index])
            .animate()
            .fadeIn(delay: (index * 150).ms);
      },
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: List.generate(steps.length, (index) {
        final step = steps[index];
        final isLast = index == steps.length - 1;

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTimelineIndicator(step, isLast),
              const SizedBox(width: 20),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: isLast ? 0 : 32),
                  child: _ProcessCard(step: step),
                ),
              ),
            ],
          ),
        )
            .animate()
            .fadeIn(delay: (index * 150).ms)
            .slideY(begin: 0.1, end: 0, delay: (index * 150).ms);
      }),
    );
  }

  Widget _buildTimelineIndicator(Map<String, dynamic> step, bool isLast) {
    final color = step["color"] as Color;

    return Column(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [color, color.withOpacity(0.7)]),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.4),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
        if (!isLast)
          Expanded(
            child: Container(
              width: 2,
              margin: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    color.withOpacity(0.5),
                    AppColors.border,
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _ProcessCard extends StatefulWidget {
  final Map<String, dynamic> step;

  const _ProcessCard({required this.step});

  @override
  State<_ProcessCard> createState() => _ProcessCardState();
}

class _ProcessCardState extends State<_ProcessCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final color = widget.step["color"] as Color;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _isHovered ? AppColors.surfaceLight : AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: _isHovered ? color.withOpacity(0.5) : AppColors.border,
            width: 1,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.15),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  )
                ]
              : [],
        ),
        transform: Matrix4.identity()..translate(0.0, _isHovered ? -8.0 : 0.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: _isHovered
                        ? LinearGradient(
                            colors: [color, color.withOpacity(0.7)])
                        : null,
                    color: _isHovered ? null : color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    widget.step["icon"],
                    color: _isHovered ? Colors.white : color,
                    size: 24,
                  ),
                ),
                GradientText(
                  widget.step["number"],
                  style: AppTheme.darkTheme.textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 32,
                  ),
                  gradient: LinearGradient(
                    colors: [
                      color.withOpacity(0.3),
                      color.withOpacity(0.1),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              widget.step["title"],
              style: AppTheme.darkTheme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.step["description"],
              style: AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(
                height: 1.6,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
