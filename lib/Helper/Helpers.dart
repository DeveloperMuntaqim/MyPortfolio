import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color background = Color(0xFF0A0A0F);
  static const Color backgroundAlt = Color(0xFF12121A);
  static const Color surface = Color(0xFF1A1A24);
  static const Color surfaceLight = Color(0xFF252532);
  
  static const Color primary = Color(0xFFFF6B6B);
  static const Color primaryLight = Color(0xFFFF8E8E);
  static const Color secondary = Color(0xFF3DD6D0);
  static const Color secondaryLight = Color(0xFF6EE7E7);
  static const Color accent = Color(0xFFFFD93D);
  static const Color purple = Color(0xFFA855F7);
  static const Color blue = Color(0xFF3B82F6);
  
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFFB0B8C4);
  static const Color textMuted = Color(0xFF6B7280);
  
  static const Color border = Color(0xFF2D2D3A);
  static const Color borderLight = Color(0xFF404052);
  
  static const Color glassBg = Color(0x1AFFFFFF);
  static const Color glassStroke = Color(0x33FFFFFF);
  
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  
  static LinearGradient get primaryGradient => const LinearGradient(
    colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static LinearGradient get secondaryGradient => const LinearGradient(
    colors: [Color(0xFF3DD6D0), Color(0xFF4FACFE)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static LinearGradient get purpleGradient => const LinearGradient(
    colors: [Color(0xFFA855F7), Color(0xFF6366F1)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static LinearGradient get heroGradient => const LinearGradient(
    colors: [Color(0xFFFF6B6B), Color(0xFF3DD6D0), Color(0xFFA855F7)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static LinearGradient get glassGradient => LinearGradient(
    colors: [
      Colors.white.withOpacity(0.1),
      Colors.white.withOpacity(0.05),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static LinearGradient get accentGradient => primaryGradient;
}

class AppTypography {
  static String get _fontFamily => GoogleFonts.spaceGrotesk().fontFamily!;
  static String get _monoFamily => GoogleFonts.jetBrainsMono().fontFamily!;
  
  static TextStyle displayLarge(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    double fontSize = width > 1200 ? 72 : width > 768 ? 56 : 40;
    return TextStyle(
      fontFamily: _fontFamily,
      fontSize: fontSize,
      fontWeight: FontWeight.w800,
      color: AppColors.textPrimary,
      height: 1.1,
      letterSpacing: -2,
    );
  }
  
  static TextStyle displayMedium(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    double fontSize = width > 1200 ? 56 : width > 768 ? 44 : 32;
    return TextStyle(
      fontFamily: _fontFamily,
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
      height: 1.2,
      letterSpacing: -1,
    );
  }
  
  static TextStyle headlineLarge(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    double fontSize = width > 1200 ? 40 : width > 768 ? 32 : 28;
    return TextStyle(
      fontFamily: _fontFamily,
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
      height: 1.2,
    );
  }
  
  static TextStyle headlineMedium(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    double fontSize = width > 1200 ? 28 : width > 768 ? 24 : 20;
    return TextStyle(
      fontFamily: _fontFamily,
      fontSize: fontSize,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      height: 1.3,
    );
  }
  
  static TextStyle headlineSmall(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    double fontSize = width > 1200 ? 22 : width > 768 ? 20 : 18;
    return TextStyle(
      fontFamily: _fontFamily,
      fontSize: fontSize,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      height: 1.3,
    );
  }
  
  static TextStyle bodyLarge(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    double fontSize = width > 768 ? 18 : 16;
    return TextStyle(
      fontFamily: _fontFamily,
      fontSize: fontSize,
      fontWeight: FontWeight.w400,
      color: AppColors.textSecondary,
      height: 1.7,
    );
  }
  
  static TextStyle bodyMedium(BuildContext context) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: AppColors.textSecondary,
      height: 1.6,
    );
  }
  
  static TextStyle bodySmall(BuildContext context) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: AppColors.textMuted,
      height: 1.5,
    );
  }
  
  static TextStyle labelLarge(BuildContext context) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      letterSpacing: 0.5,
    );
  }
  
  static TextStyle labelSmall(BuildContext context) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: AppColors.textMuted,
      letterSpacing: 1.5,
    );
  }
  
  static TextStyle mono(BuildContext context) {
    return TextStyle(
      fontFamily: _monoFamily,
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: AppColors.primary,
    );
  }
}

class AppBreakpoints {
  static const double mobile = 0;
  static const double tablet = 768;
  static const double desktop = 1024;
  static const double largeDesktop = 1440;
  
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < tablet;
  }
  
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= tablet && width < desktop;
  }
  
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= desktop;
  }
  
  static bool isLargeDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= largeDesktop;
  }
  
  static double screenWidth(BuildContext context) => 
    MediaQuery.of(context).size.width;
  
  static double screenHeight(BuildContext context) => 
    MediaQuery.of(context).size.height;
  
  static T responsive<T>(BuildContext context, {
    required T mobile,
    T? tablet,
    required T desktop,
  }) {
    if (isDesktop(context)) return desktop;
    if (isTablet(context)) return tablet ?? mobile;
    return mobile;
  }
}

class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
  static const double xxxl = 64;
  static const double section = 100;
  
  static EdgeInsets get paddingXs => const EdgeInsets.all(xs);
  static EdgeInsets get paddingSm => const EdgeInsets.all(sm);
  static EdgeInsets get paddingMd => const EdgeInsets.all(md);
  static EdgeInsets get paddingLg => const EdgeInsets.all(lg);
  static EdgeInsets get paddingXl => const EdgeInsets.all(xl);
  
  static EdgeInsets get sectionPadding => const EdgeInsets.symmetric(
    horizontal: lg,
    vertical: xl,
  );
  
  static double sectionVertical(BuildContext context) {
    if (AppBreakpoints.isDesktop(context)) return 120;
    if (AppBreakpoints.isTablet(context)) return 80;
    return 60;
  }
  
  static double horizontalPadding(BuildContext context) {
    if (AppBreakpoints.isLargeDesktop(context)) return 120;
    if (AppBreakpoints.isDesktop(context)) return 80;
    if (AppBreakpoints.isTablet(context)) return 48;
    return 24;
  }
  
  static EdgeInsets responsivePadding(BuildContext context) {
    if (AppBreakpoints.isMobile(context)) {
      return const EdgeInsets.symmetric(horizontal: md, vertical: lg);
    } else if (AppBreakpoints.isTablet(context)) {
      return const EdgeInsets.symmetric(horizontal: xl, vertical: xl);
    } else {
      return const EdgeInsets.symmetric(horizontal: xxl, vertical: xxxl);
    }
  }
  
  static double responsiveGap(BuildContext context) {
    if (AppBreakpoints.isMobile(context)) return md;
    if (AppBreakpoints.isTablet(context)) return lg;
    return xl;
  }
}

class AppShadows {
  static List<BoxShadow> get subtle => [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      blurRadius: 10,
      offset: const Offset(0, 4),
    ),
  ];
  
  static List<BoxShadow> get medium => [
    BoxShadow(
      color: Colors.black.withOpacity(0.15),
      blurRadius: 20,
      offset: const Offset(0, 8),
    ),
  ];
  
  static List<BoxShadow> get elevated => [
    BoxShadow(
      color: Colors.black.withOpacity(0.25),
      blurRadius: 40,
      offset: const Offset(0, 20),
    ),
  ];
  
  static List<BoxShadow> glow(Color color) => [
    BoxShadow(
      color: color.withOpacity(0.4),
      blurRadius: 30,
      offset: const Offset(0, 10),
    ),
  ];
}

class AppDecorations {
  static BoxDecoration get glassCard => BoxDecoration(
    gradient: AppColors.glassGradient,
    borderRadius: BorderRadius.circular(24),
    border: Border.all(color: AppColors.glassStroke, width: 1),
    boxShadow: AppShadows.elevated,
  );
  
  static BoxDecoration get surfaceCard => BoxDecoration(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: AppColors.border, width: 1),
  );
  
  static BoxDecoration get card => BoxDecoration(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: AppColors.border, width: 1),
  );
  
  static BoxDecoration get cardHovered => BoxDecoration(
    color: AppColors.surfaceLight,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: AppColors.primary.withOpacity(0.5), width: 1),
    boxShadow: AppShadows.glow(AppColors.primary),
  );
  
  static BoxDecoration get inputField => BoxDecoration(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: AppColors.border, width: 1),
  );
  
  static BoxDecoration get badge => BoxDecoration(
    color: Colors.white.withOpacity(0.1),
    borderRadius: BorderRadius.circular(24),
    border: Border.all(color: Colors.white.withOpacity(0.15), width: 1),
  );
  
  static BoxDecoration get accentCard => BoxDecoration(
    gradient: AppColors.primaryGradient,
    borderRadius: BorderRadius.circular(16),
    boxShadow: AppShadows.glow(AppColors.primary),
  );
}

class GlassContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final Color? backgroundColor;
  final Border? border;
  
  const GlassContainer({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius = 24,
    this.backgroundColor,
    this.border,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.glassBg,
        borderRadius: BorderRadius.circular(borderRadius),
        border: border ?? Border.all(color: AppColors.glassStroke, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 40,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: child,
    );
  }
}

class GradientText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final Gradient gradient;
  
  const GradientText({
    super.key,
    required this.text,
    required this.style,
    required this.gradient,
  });
  
  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: Text(
        text,
        style: style.copyWith(color: Colors.white),
      ),
    );
  }
}

class AnimatedGradientButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isPrimary;
  final IconData? icon;
  
  const AnimatedGradientButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isPrimary = true,
    this.icon,
  });
  
  @override
  State<AnimatedGradientButton> createState() => _AnimatedGradientButtonState();
}

class _AnimatedGradientButtonState extends State<AnimatedGradientButton> {
  bool _isHovered = false;
  
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          padding: EdgeInsets.symmetric(
            horizontal: widget.isPrimary ? 32 : 28,
            vertical: widget.isPrimary ? 18 : 16,
          ),
          decoration: BoxDecoration(
            gradient: widget.isPrimary ? AppColors.primaryGradient : null,
            color: widget.isPrimary ? null : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            border: widget.isPrimary 
                ? null 
                : Border.all(color: _isHovered ? AppColors.primary : AppColors.border, width: 2),
            boxShadow: _isHovered && widget.isPrimary
                ? AppShadows.glow(AppColors.primary)
                : null,
          ),
          transform: _isHovered 
              ? Matrix4.translationValues(0, -4, 0)
              : Matrix4.identity(),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.text,
                style: TextStyle(
                  fontFamily: GoogleFonts.spaceGrotesk().fontFamily,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: widget.isPrimary ? Colors.white : (_isHovered ? AppColors.primary : AppColors.textPrimary),
                ),
              ),
              if (widget.icon != null) ...[
                const SizedBox(width: 8),
                Icon(
                  widget.icon,
                  size: 20,
                  color: widget.isPrimary ? Colors.white : (_isHovered ? AppColors.primary : AppColors.textPrimary),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class TypewriterText extends StatefulWidget {
  final List<String> texts;
  final TextStyle style;
  final Duration typingSpeed;
  final Duration pauseDuration;
  
  const TypewriterText({
    super.key,
    required this.texts,
    required this.style,
    this.typingSpeed = const Duration(milliseconds: 100),
    this.pauseDuration = const Duration(seconds: 2),
  });
  
  @override
  State<TypewriterText> createState() => _TypewriterTextState();
}

class _TypewriterTextState extends State<TypewriterText> {
  String _displayText = '';
  int _textIndex = 0;
  int _charIndex = 0;
  bool _isDeleting = false;
  bool _showCursor = true;
  
  @override
  void initState() {
    super.initState();
    _startTyping();
    _startCursorBlink();
  }
  
  void _startCursorBlink() {
    Future.delayed(const Duration(milliseconds: 530), () {
      if (mounted) {
        setState(() => _showCursor = !_showCursor);
        _startCursorBlink();
      }
    });
  }
  
  void _startTyping() {
    Future.delayed(
      _isDeleting 
          ? Duration(milliseconds: widget.typingSpeed.inMilliseconds ~/ 2)
          : widget.typingSpeed,
      () {
        if (!mounted) return;
        
        final currentText = widget.texts[_textIndex];
        
        if (!_isDeleting) {
          if (_charIndex < currentText.length) {
            setState(() {
              _charIndex++;
              _displayText = currentText.substring(0, _charIndex);
            });
            _startTyping();
          } else {
            Future.delayed(widget.pauseDuration, () {
              if (mounted) {
                setState(() => _isDeleting = true);
                _startTyping();
              }
            });
          }
        } else {
          if (_charIndex > 0) {
            setState(() {
              _charIndex--;
              _displayText = currentText.substring(0, _charIndex);
            });
            _startTyping();
          } else {
            setState(() {
              _isDeleting = false;
              _textIndex = (_textIndex + 1) % widget.texts.length;
            });
            _startTyping();
          }
        }
      },
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(_displayText, style: widget.style),
        AnimatedOpacity(
          duration: const Duration(milliseconds: 100),
          opacity: _showCursor ? 1.0 : 0.0,
          child: Container(
            width: 3,
            height: widget.style.fontSize ?? 24,
            margin: const EdgeInsets.only(left: 2),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
      ],
    );
  }
}

class FloatingOrb extends StatefulWidget {
  final double size;
  final Color color;
  final Duration duration;
  final Offset offset;
  
  const FloatingOrb({
    super.key,
    this.size = 300,
    this.color = const Color(0xFFFF6B6B),
    this.duration = const Duration(seconds: 8),
    this.offset = Offset.zero,
  });
  
  @override
  State<FloatingOrb> createState() => _FloatingOrbState();
}

class _FloatingOrbState extends State<FloatingOrb> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    )..repeat(reverse: true);
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(
            widget.offset.dx + (20 * _controller.value),
            widget.offset.dy + (30 * _controller.value),
          ),
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  widget.color.withOpacity(0.3),
                  widget.color.withOpacity(0.1),
                  widget.color.withOpacity(0.0),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class SectionWrapper extends StatelessWidget {
  final Widget child;
  final String? sectionId;
  final Color? backgroundColor;
  
  const SectionWrapper({
    super.key,
    required this.child,
    this.sectionId,
    this.backgroundColor,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: backgroundColor ?? AppColors.background,
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.horizontalPadding(context),
        vertical: AppSpacing.sectionVertical(context),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: child,
        ),
      ),
    );
  }
}

class AnimatedCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  
  const AnimatedCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.borderRadius = 20,
  });
  
  @override
  State<AnimatedCard> createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<AnimatedCard> {
  bool _isHovered = false;
  
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          padding: widget.padding ?? const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: _isHovered ? AppColors.surfaceLight : AppColors.surface,
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: Border.all(
              color: _isHovered ? AppColors.primary.withOpacity(0.5) : AppColors.border,
              width: 1,
            ),
            boxShadow: _isHovered ? AppShadows.glow(AppColors.primary) : null,
          ),
          transform: _isHovered 
              ? Matrix4.translationValues(0, -8, 0)
              : Matrix4.identity(),
          child: widget.child,
        ),
      ),
    );
  }
}

class SkillBar extends StatefulWidget {
  final String name;
  final int percentage;
  final Color color;
  final bool animate;
  
  const SkillBar({
    super.key,
    required this.name,
    required this.percentage,
    required this.color,
    this.animate = false,
  });
  
  @override
  State<SkillBar> createState() => _SkillBarState();
}

class _SkillBarState extends State<SkillBar> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: widget.percentage / 100)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
  }
  
  @override
  void didUpdateWidget(SkillBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate && !oldWidget.animate) {
      _controller.forward();
    }
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(widget.name, style: AppTypography.labelLarge(context)),
            AnimatedBuilder(
              animation: _animation,
              builder: (context, _) {
                return Text(
                  '${(_animation.value * 100).toInt()}%',
                  style: AppTypography.mono(context),
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          height: 8,
          decoration: BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(4),
          ),
          child: AnimatedBuilder(
            animation: _animation,
            builder: (context, _) {
              return FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: _animation.value,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [widget.color, widget.color.withOpacity(0.7)],
                    ),
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: [
                      BoxShadow(
                        color: widget.color.withOpacity(0.4),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class Helpers {
  static const int primaryColor = 0xFF0A0A0F;
  static const int secondaryColor = 0xFFFF6B6B;
}
