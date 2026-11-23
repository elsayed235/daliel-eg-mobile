import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/motion.dart';

/// "Search for <restaurants>" where the last word rolls through examples.
/// Teaches users what the directory contains without extra copy.
class RotatingHintText extends StatefulWidget {
  final String prefix;
  final List<String> words;
  final TextStyle style;
  final Duration interval;

  const RotatingHintText({
    super.key,
    required this.prefix,
    required this.words,
    required this.style,
    this.interval = const Duration(milliseconds: 2600),
  });

  @override
  State<RotatingHintText> createState() => _RotatingHintTextState();
}

class _RotatingHintTextState extends State<RotatingHintText> {
  Timer? _timer;
  int _i = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(widget.interval, (_) {
      if (!mounted || widget.words.length < 2) return;
      // Don't animate while hidden behind another tab / route.
      if (!TickerMode.of(context)) return;
      setState(() => _i = (_i + 1) % widget.words.length);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final word = widget.words.isEmpty ? '' : widget.words[_i];
    final reduced = AppMotion.reduced(context);
    return Row(
      children: [
        Text('${widget.prefix} ', style: widget.style),
        Flexible(
          child: ClipRect(
            child: AnimatedSwitcher(
              duration: reduced ? Duration.zero : AppMotion.slow,
              switchInCurve: AppMotion.enter,
              switchOutCurve: AppMotion.exit,
              transitionBuilder: (child, anim) {
                final isIncoming = child.key == ValueKey(word);
                final slide = Tween<Offset>(
                  begin: isIncoming ? const Offset(0, 0.7) : const Offset(0, -0.7),
                  end: Offset.zero,
                ).animate(anim);
                return FadeTransition(opacity: anim, child: SlideTransition(position: slide, child: child));
              },
              layoutBuilder: (current, previous) => Stack(
                alignment: AlignmentDirectional.centerStart,
                children: [...previous, if (current != null) current],
              ),
              child: Text(
                '$word…',
                key: ValueKey(word),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: widget.style,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
