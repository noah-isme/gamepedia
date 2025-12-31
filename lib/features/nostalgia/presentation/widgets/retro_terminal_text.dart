import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RetroTerminalText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final Duration speed;

  const RetroTerminalText({
    super.key,
    required this.text,
    this.style,
    this.speed = const Duration(milliseconds: 50),
  });

  @override
  State<RetroTerminalText> createState() => _RetroTerminalTextState();
}

class _RetroTerminalTextState extends State<RetroTerminalText> {
  String _displayedText = '';
  int _charIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTyping();
  }

  void _startTyping() {
    _timer = Timer.periodic(widget.speed, (timer) {
      if (_charIndex < widget.text.length) {
        if (mounted) {
          setState(() {
            _displayedText += widget.text[_charIndex];
            _charIndex++;
          });
        }
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      '$_displayedText${_charIndex < widget.text.length ? '█' : ''}', // Blinking cursor effect simulation
      style: widget.style ??
          TextStyle(
            fontFamily: 'Courier', // Fallback monospace
            color: Colors.greenAccent,
            fontSize: 14.sp,
          ),
    );
  }
}
