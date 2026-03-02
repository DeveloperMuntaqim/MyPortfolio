import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/responsive.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/section_title.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final experience = [
      {
        "role": "Senior Flutter Developer",
        "company": "Soothmedia PVT LTD.",
        "duration": "2024 - Present",
        "desc":
            "Leading the mobile team, setting up CI/CD pipelines, and architecting scalable app solutions.",
        "color": AppColors.primary,
        "isLeft": true
      },
      {
        "role": "Mobile App Developer",
        "company": "InFobay PVT LTD.",
        "duration": "2023 - 2024",
        "desc":
            "Developed 10+ mobile applications for various clients ranging from startups to enterprise.",
        "color": AppColors.secondary,
        "isLeft": false
      },
      {
        "role": "Junior Developer",
        "company": "Cyberify Multan",
        "duration": "2022 - 2023",
        "desc":
            "Assisted in backend integration and UI development for cross-platform apps.",
        "color": AppColors.accent,
        "isLeft": true
      },
    ];

    final isDesktop = Responsive.isDesktop(context);

    return Container(
      padding:
          EdgeInsets.symmetric(horizontal: isDesktop ? 60 : 20, vertical: 80),
      child: Column(
        children: [
          const SectionTitle(title: "Experience", subtitle: "My Journey"),
          const SizedBox(height: 80),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: experience.length,
            itemBuilder: (context, index) {
              return _TimelineItem(
                      data: experience[index],
                      isFirst: index == 0,
                      isLast: index == experience.length + 1,
                      isDesktop: isDesktop)
                  .animate()
                  .fadeIn(delay: (index * 200).ms)
                  .slideY(begin: 0.2, end: 0);
            },
          ),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool isFirst;
  final bool isLast;
  final bool isDesktop;

  const _TimelineItem(
      {required this.data,
      required this.isFirst,
      required this.isLast,
      required this.isDesktop});

  @override
  Widget build(BuildContext context) {
    final isLeft = data["isLeft"] as bool;
    final color = data["color"] as Color;

    if (!isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(color: color.withOpacity(0.5), blurRadius: 10)
                    ]),
              ),
              if (!isLast)
                Container(width: 2, height: 120, color: AppColors.border),
            ],
          ),
          const SizedBox(width: 24),
          Expanded(
              child: Padding(
            padding: const EdgeInsets.only(bottom: 40),
            child: _buildCard(color),
          )),
        ],
      );
    }

    return IntrinsicHeight(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: isLeft
                ? Padding(
                    padding: const EdgeInsets.only(right: 40, bottom: 40),
                    child: _buildCard(color))
                : const SizedBox(),
          ),
          Column(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                    boxShadow: [
                      BoxShadow(color: color.withOpacity(0.5), blurRadius: 15)
                    ]),
              ),
              if (!isLast)
                Expanded(child: Container(width: 2, color: AppColors.border)),
            ],
          ),
          Expanded(
            child: !isLeft
                ? Padding(
                    padding: const EdgeInsets.only(left: 40, bottom: 40),
                    child: _buildCard(color))
                : const SizedBox(),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(Color color) {
    return GlassCard(
      borderRadius: BorderRadius.circular(20),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              data["duration"],
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            data["role"],
            style: AppTheme.darkTheme.textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          Text(
            data["company"],
            style: AppTheme.darkTheme.textTheme.titleMedium
                ?.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 16),
          Text(
            data["desc"],
            style: AppTheme.darkTheme.textTheme.bodyMedium
                ?.copyWith(color: AppColors.textSecondary, height: 1.5),
          ),
        ],
      ),
    );
  }
}
