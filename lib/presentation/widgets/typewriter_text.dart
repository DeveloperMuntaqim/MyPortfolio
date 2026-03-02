import 'package:flutter/material.dart';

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
          child: Text('|', style: widget.style.copyWith(color: Colors.white)),
        ),
      ],
    );
  }
}
