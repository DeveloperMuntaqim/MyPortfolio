import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/responsive.dart';
import '../../widgets/animated_button.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/section_title.dart';

class ContactMeSection extends StatelessWidget {
  const ContactMeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return Container(
      padding:
          EdgeInsets.symmetric(horizontal: isDesktop ? 60 : 20, vertical: 80),
      child: Column(
        children: [
          const SectionTitle(title: "Contact", subtitle: "Let's Talk"),
          const SizedBox(height: 60),
          isDesktop
              ? _buildDesktopLayout(context)
              : _buildMobileLayout(context),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 2, child: _buildInfo(context)),
        const SizedBox(width: 80),
        Expanded(flex: 3, child: _buildForm(context)),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: [
        _buildInfo(context),
        const SizedBox(height: 60),
        _buildForm(context),
      ],
    );
  }

  Widget _buildInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Let's work together!",
          style: AppTheme.darkTheme.textTheme.displaySmall,
        ),
        const SizedBox(height: 16),
        Text(
          "I'm always open to discussing product design work or partnership opportunities.",
          style: AppTheme.darkTheme.textTheme.bodyLarge
              ?.copyWith(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 40),
        _infoItem(
          Icons.email_outlined,
          "Email",
          "muntaqim.developer785@gmail.com",
          () => _launchUrl("mailto:muntaqim.developer785@gmail.com"),
        ),
        const SizedBox(height: 24),
        _infoItem(
          Icons.phone_outlined,
          "Phone",
          "+92 311 6157942",
          () => _launchUrl("tel:+923116157942"),
        ),
        const SizedBox(height: 24),
        _infoItem(
            Icons.location_on_outlined, "Address", "Lahore, Pakistan", () {}),
      ],
    );
  }

  Future<void> _launchUrl(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      throw Exception('Could not launch $url');
    }
  }

  Widget _infoItem(
      IconData icon, String label, String value, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        color: AppColors.textSecondary, fontSize: 13)),
                Text(value,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: _CustomTextField(label: "Name")),
              const SizedBox(width: 20),
              Expanded(child: _CustomTextField(label: "Email")),
            ],
          ),
          const SizedBox(height: 20),
          _CustomTextField(label: "Subject"),
          const SizedBox(height: 20),
          _CustomTextField(label: "Message", maxLines: 5),
          const SizedBox(height: 40),
          AnimatedButton(
            text: "Send Message",
            onPressed: () => launchUrl(Uri.parse(
                "mailto:muntaqim.developer785@gmail.com?subject=Portfolio Inquiry")),
            icon: Icons.send_rounded,
            width: double.infinity,
          ),
        ],
      ),
    );
  }
}

class _CustomTextField extends StatefulWidget {
  final String label;
  final int maxLines;
  const _CustomTextField({required this.label, this.maxLines = 1});

  @override
  State<_CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<_CustomTextField> {
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    return FocusScope(
      onFocusChange: (focus) => setState(() => _isFocused = focus),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isFocused ? AppColors.primary : AppColors.border,
          ),
        ),
        child: TextField(
          maxLines: widget.maxLines,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: widget.label,
            hintStyle: const TextStyle(color: AppColors.textSecondary),
            contentPadding: EdgeInsets.zero,
            isDense: true,
          ),
        ),
      ),
    );
  }
}
