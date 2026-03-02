import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/section_title.dart';
import 'Controller/SkillController.dart';

class SkillSection extends StatefulWidget {
  const SkillSection({super.key});

  @override
  State<SkillSection> createState() => _SkillSectionState();
}

class _SkillSectionState extends State<SkillSection> {
  final List<String> skillsRow1 = [
    "Flutter",
    "Dart",
    "Firebase",
    "GetX",
    "Bloc",
    "Riverpod",
    "Provider",
    "Clean Architecture"
  ];

  final List<String> skillsRow2 = [
    "REST API",
    "GraphQL",
    "Git",
    "CI/CD",
    "Figma",
    "Adobe XD",
    "Jira",
    "Agile"
  ];

  final List<String> skillsRow3 = [
    "Android",
    "iOS",
    "Web",
    "MacOS",
    "Windows",
    "Linux",
    "Desktop",
    "Responsive"
  ];

  @override
  void initState() {
    super.initState();
    Get.put(SkillController());
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80),
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child:
                SectionTitle(title: "My Arsenal", subtitle: "Skills & Tools"),
          ),
          const SizedBox(height: 60),
          Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 900),
              child: GlassCard(
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    _techChip("Flutter"),
                    _techChip("Dart"),
                    _techChip("Firebase"),
                    _techChip("API Integration"),
                    _techChip("GetX"),
                    _techChip("Provider"),
                    _techChip("BLoC"),
                    _techChip("MVVM"),
                    _techChip("JavaScript"),
                    _techChip("HTML/CSS"),
                    _techChip("Git/GitHub"),
                    _techChip("Clean Architecture"),
                    _techChip("Figma to Flutter"),
                    _techChip("Responsive UI"),
                  ],
                ),
              ),
            ),
          ),
          // _buildMarqueeRow(skillsRow1, duration: const Duration(seconds: 20)),
          // const SizedBox(height: 20),
          // _buildMarqueeRow(skillsRow2,
          //     duration: const Duration(seconds: 25), reverse: true),
          // const SizedBox(height: 20),
          // _buildMarqueeRow(skillsRow3, duration: const Duration(seconds: 22)),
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

  Widget _buildMarqueeRow(List<String> skills,
      {Duration duration = const Duration(seconds: 20), bool reverse = false}) {
    return SizedBox(
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 100, // Infinite illusion
        controller: ScrollController(
            initialScrollOffset:
                reverse ? 1000 : 0), // Basic placeholder, need real animation
        itemBuilder: (context, index) {
          // Real infinite scroll requires a timer or animation controller shifting the offset
          // For now, let's use a simpler approach: A looping animation widget
          return _MarqueeContent(
              skills: skills, reverse: reverse, duration: duration);
        },
      ),
    ); // This is not quite right for infinite scroll in Flutter without a package.
    // Let's replace with a custom AnimatedBuilder for true marquee.
  }
}

class _MarqueeContent extends StatefulWidget {
  final List<String> skills;
  final bool reverse;
  final Duration duration;

  const _MarqueeContent(
      {required this.skills, required this.reverse, required this.duration});

  @override
  State<_MarqueeContent> createState() => _MarqueeContentState();
}

class _MarqueeContentState extends State<_MarqueeContent>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat();

    _controller.addListener(() {
      if (_scrollController.hasClients) {
        final maxScroll = _scrollController.position.maxScrollExtent;
        final offset = widget.reverse
            ? maxScroll * (1 - _controller.value)
            : maxScroll * _controller.value;
        _scrollController.jumpTo(offset);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // We duplicate the list to ensure seamless scrolling
    final displayList = [
      ...widget.skills,
      ...widget.skills,
      ...widget.skills,
      ...widget.skills
    ];

    return SizedBox(
      height: 60,
      width: MediaQuery.of(context).size.width,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: displayList.length,
        itemBuilder: (context, index) {
          return _SkillChip(name: displayList[index]);
        },
      ),
    );
  }
}

class _SkillChip extends StatelessWidget {
  final String name;
  const _SkillChip({required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: AppColors.border),
      ),
      child: Center(
        child: Text(
          name,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
