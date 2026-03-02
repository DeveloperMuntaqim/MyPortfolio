import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/responsive.dart';
import '../../widgets/animated_button.dart';
import '../../widgets/section_title.dart';

class RecentWorksSection extends StatelessWidget {
  const RecentWorksSection({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample Data
    final projects = [
      {
        "title": "E-Commerce App",
        "category": "Mobile App",
        "description":
            "A complete shopping experience with real-time tracking, payment integration, and AI-powered recommendations.",
        "image": "assets/images/project1.png", // Placeholder
        "tags": ["Flutter", "Firebase", "Stripe"],
        "color": AppColors.primary
      },
      {
        "title": "Finance Dashboard",
        "category": "Web Dashboard",
        "description":
            "Comprehensive financial tracking tool with interactive charts, dark mode, and export capabilities.",
        "image": "assets/images/project2.png",
        "tags": ["Flutter Web", "GetX", "Charts"],
        "color": AppColors.secondary
      },
      {
        "title": "Social Connect",
        "category": "Social Platform",
        "description":
            "Connect with professionals in your area. Features include chat, event planning, and verified profiles.",
        "image": "assets/images/project3.png",
        "tags": ["Flutter", "Node.js", "Socket.io"],
        "color": AppColors.accent
      },
    ];

    final isDesktop = Responsive.isDesktop(context);

    return Container(
      padding:
          EdgeInsets.symmetric(horizontal: isDesktop ? 60 : 20, vertical: 80),
      child: Column(
        children: [
          const SectionTitle(
              title: "Recent Works", subtitle: "Featured Projects"),
          const SizedBox(height: 60),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: projects.length,
            separatorBuilder: (c, i) => const SizedBox(height: 100),
            itemBuilder: (context, index) {
              return _ProjectCard(
                project: projects[index],
                isReversed: index % 2 != 0,
              );
            },
          ),
          const SizedBox(height: 80),
          AnimatedButton(
              text: "View All Projects", onPressed: () {}, isPrimary: false),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final Map<String, dynamic> project;
  final bool isReversed;

  const _ProjectCard({required this.project, this.isReversed = false});

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final color = widget.project["color"] as Color;

    // Content Widget
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          widget.project["category"],
          style: GoogleFonts.spaceGrotesk(
              color: color, fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
        const SizedBox(height: 16),
        Text(
          widget.project["title"],
          style: AppTheme.darkTheme.textTheme.displaySmall
              ?.copyWith(fontSize: isDesktop ? 40 : 32),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surfaceLight.withOpacity(0.5),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white10),
          ),
          child: Text(
            widget.project["description"],
            style:
                AppTheme.darkTheme.textTheme.bodyMedium?.copyWith(height: 1.6),
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: (widget.project["tags"] as List).map<Widget>((tag) {
            return Text(
              "#$tag",
              style: TextStyle(
                  color: AppColors.textSecondary,
                  fontFamily: GoogleFonts.spaceMono().fontFamily),
            );
          }).toList(),
        ),
        const SizedBox(height: 32),
        Row(
          children: [
            IconButton(
                onPressed: () {},
                icon:
                    const FaIcon(FontAwesomeIcons.github, color: Colors.white)),
            const SizedBox(width: 16),
            IconButton(
                onPressed: () {},
                icon: const Icon(Icons.open_in_new, color: Colors.white)),
          ],
        )
      ],
    );

    // Image Widget
    final image = MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedContainer(
            duration: 500.ms,
            height: isDesktop ? 400 : 300,
            width: double.infinity,
            transform: Matrix4.identity()..scale(_isHovered ? 1.02 : 1.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: AppColors.surfaceLight,
              // image: DecorationImage(image: AssetImage(widget.project["image"]), fit: BoxFit.cover), // Uncomment when assets exist
              boxShadow: _isHovered
                  ? [
                      BoxShadow(
                          color: color.withOpacity(0.2),
                          blurRadius: 50,
                          offset: const Offset(0, 20))
                    ]
                  : [],
            ),
            child: Center(
                child: Icon(Icons.image,
                    size: 64, color: Colors.white10)), // Placeholder
          ),
          // Overlay on hover
          if (_isHovered)
            Container(
              height: isDesktop ? 400 : 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: Colors.black45,
              ),
              child: Center(
                child:
                    AnimatedButton(text: "View Case Study", onPressed: () {}),
              ),
            ).animate().fadeIn(duration: 300.ms),
        ],
      ),
    );

    if (!isDesktop) {
      return Column(
        children: [
          image,
          const SizedBox(height: 40),
          content,
        ],
      ).animate().fadeIn().slideY(begin: 0.1, end: 0);
    }

    return Row(
      children: [
        if (!widget.isReversed) ...[
          Expanded(flex: 7, child: content),
          const SizedBox(width: 60),
          Expanded(flex: 8, child: image),
        ] else ...[
          Expanded(flex: 8, child: image),
          const SizedBox(width: 60),
          Expanded(flex: 7, child: content),
        ],
      ],
    ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.1, end: 0);
  }
}
