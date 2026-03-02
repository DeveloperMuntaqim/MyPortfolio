import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../controllers/dashboard_controller.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/responsive.dart';
import '../../widgets/gradient_text.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isMobile = Responsive.isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: isDesktop ? 80 : 60,
        horizontal: isDesktop ? 60 : 20,
      ),
      child: Column(
        children: [
          _buildDivider(),
          const SizedBox(height: 60),
          if (isDesktop)
            _buildDesktopFooter(context)
          else if (!isMobile) // Tablet
            _buildTabletFooter(context)
          else
            _buildMobileFooter(context),
          const SizedBox(height: 60),
          _buildDivider(),
          const SizedBox(height: 32),
          _buildCopyright(context),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            AppColors.border.withOpacity(0.5),
            Colors.transparent,
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopFooter(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: _buildBrandSection(context),
        ),
        const SizedBox(width: 80),
        Expanded(
          flex: 2,
          child: _buildQuickLinks(context),
        ),
        Expanded(
          flex: 2,
          child: _buildServicesLinks(context),
        ),
        Expanded(
          flex: 2,
          child: _buildConnectSection(context),
        ),
      ],
    );
  }

  Widget _buildTabletFooter(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildBrandSection(context)),
            const SizedBox(width: 40),
            Expanded(child: _buildQuickLinks(context)),
            Expanded(child: _buildConnectSection(context)),
          ],
        ),
      ],
    );
  }

  Widget _buildMobileFooter(BuildContext context) {
    return Column(
      children: [
        _buildBrandSection(context, isMobile: true),
        const SizedBox(height: 30),
        // _buildQuickLinks(context),
        // const SizedBox(height: 30),
        // _buildServicesLinks(context),
        // const SizedBox(height: 30),
        _buildConnectSection(context),
        const SizedBox(height: 40),
        _buildSocialIcons(context),
      ],
    );
  }

  Widget _buildBrandSection(BuildContext context, {bool isMobile = false}) {
    return Column(
      crossAxisAlignment:
          isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: isMobile ? MainAxisSize.min : MainAxisSize.max,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  'GM',
                  style: AppTheme.darkTheme.textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: isMobile
                    ? CrossAxisAlignment.center
                    : CrossAxisAlignment.start,
                children: [
                  GradientText(
                    'Ghulam Muntaqim',
                    style: AppTheme.darkTheme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                    gradient: AppColors.heroGradient,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Flutter & Mobile Developer',
                    style: AppTheme.darkTheme.textTheme.labelSmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Container(
          constraints:
              BoxConstraints(maxWidth: isMobile ? double.infinity : 350),
          child: Text(
            'Building beautiful, high-performance mobile applications with Flutter. Passionate about creating exceptional user experiences and clean code.',
            style:
                AppTheme.darkTheme.textTheme.bodySmall?.copyWith(height: 1.7),
            textAlign: isMobile ? TextAlign.center : TextAlign.left,
          ),
        ),
        if (!isMobile) ...[
          const SizedBox(height: 28),
          _buildSocialIcons(context),
        ],
      ],
    );
  }

  Widget _buildQuickLinks(BuildContext context) {
    final links = {
      'Home': 0,
      'About': 1,
      'Skills': 2,
      'Projects': 5,
      'Contact': 7
    };
    final controller = Get.find<DashboardController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Links',
          style: AppTheme.darkTheme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 24),
        ...links.entries.map((entry) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _FooterLink(
                  title: entry.key,
                  onTap: () => controller.scrollToSection(entry.value)),
            )),
      ],
    );
  }

  Widget _buildServicesLinks(BuildContext context) {
    final services = [
      'Mobile Apps',
      'UI/UX Design',
      'Flutter Dev',
      'Consulting'
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Services',
          style: AppTheme.darkTheme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 24),
        ...services.map((service) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _FooterLink(title: service, onTap: () {}),
            )),
      ],
    );
  }

  Widget _buildConnectSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Get in Touch',
          style: AppTheme.darkTheme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 24),
        _buildContactItem(
          context,
          icon: Icons.email_rounded,
          text: 'muntaqim.developer786@gmail.com',
          onTap: () =>
              launchUrl(Uri.parse("mailto:muntaqim.developer786@gmail.com")),
        ),
        const SizedBox(height: 14),
        _buildContactItem(
          context,
          icon: Icons.phone_rounded,
          text: '+92 311 6157942',
          onTap: () => launchUrl(Uri.parse("tel:+923116157942")),
        ),
        const SizedBox(height: 14),
        _buildContactItem(
          context,
          icon: Icons.location_on_rounded,
          text: 'Lahore, Pakistan',
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildContactItem(BuildContext context,
      {required IconData icon,
      required String text,
      required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primary, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialIcons(BuildContext context) {
    final socials = [
      {'icon': Icons.code, 'color': AppColors.primary},
      {'icon': Icons.link, 'color': AppColors.secondary},
      {'icon': Icons.alternate_email, 'color': AppColors.purple},
      {'icon': Icons.play_circle_outline, 'color': AppColors.orange},
    ];

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: socials
          .map((social) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: _SocialIcon(
                  icon: social['icon'] as IconData,
                  color: social['color'] as Color,
                  onTap: () {},
                ),
              ))
          .toList(),
    );
  }

  Widget _buildCopyright(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Made with ',
              style: AppTheme.darkTheme.textTheme.bodySmall,
            ),
            const Icon(Icons.favorite, color: AppColors.primary, size: 16),
            Text(
              ' using Flutter',
              style: AppTheme.darkTheme.textTheme.bodySmall,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          '© ${DateTime.now().year} Ghulam Muntaqim. All rights reserved.',
          style: AppTheme.darkTheme.textTheme.labelSmall
              ?.copyWith(color: AppColors.textMuted),
        ),
      ],
    );
  }
}

class _FooterLink extends StatefulWidget {
  final String title;
  final VoidCallback onTap;

  const _FooterLink({required this.title, required this.onTap});

  @override
  State<_FooterLink> createState() => _FooterLinkState();
}

class _FooterLinkState extends State<_FooterLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: _isHovered ? 20 : 0,
              height: 2,
              margin: EdgeInsets.only(right: _isHovered ? 10 : 0),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
            Text(
              widget.title,
              style: AppTheme.darkTheme.textTheme.bodySmall?.copyWith(
                color: _isHovered ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialIcon extends StatefulWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _SocialIcon(
      {required this.icon, required this.color, required this.onTap});

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            gradient: _isHovered
                ? LinearGradient(
                    colors: [widget.color, widget.color.withOpacity(0.7)])
                : null,
            color: _isHovered ? null : AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _isHovered ? widget.color : AppColors.border,
            ),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: widget.color.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    )
                  ]
                : null,
          ),
          transform: _isHovered
              ? Matrix4.translationValues(0, -4, 0)
              : Matrix4.identity(),
          child: Icon(
            widget.icon,
            color: Colors.white,
            size: 22,
          ),
        ),
      ),
    );
  }
}
