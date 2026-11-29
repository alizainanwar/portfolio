import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Animated aurora background for the portfolio: slow neon glows
/// drift over the dark background. Pure code — no image asset needed.
class AnimatedBackground extends StatefulWidget {
  const AnimatedBackground({super.key});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 28),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(color: const Color(0xFF080A0A)),
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final size = MediaQuery.of(context).size;
            final t = _controller.value * 2 * math.pi;
            return Stack(
              children: [
                _blob(
                  size.width * 0.8 + 60 * math.sin(t * 0.9),
                  size.height * 0.1 + 40 * math.cos(t * 0.7),
                  420,
                  const Color(0xFFB6FF00),
                ),
                _blob(
                  size.width * 0.12 + 50 * math.cos(t * 0.6 + 2),
                  size.height * 0.5 + 60 * math.sin(t * 0.8 + 2),
                  380,
                  const Color(0xFF00E5A0),
                ),
                _blob(
                  size.width * 0.55 + 70 * math.sin(t * 0.5 + 4),
                  size.height * 0.8 + 40 * math.cos(t * 0.9 + 4),
                  360,
                  const Color(0xFF3B82F6),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  static Widget _blob(double left, double top, double size, Color color) {
    return Positioned(
      left: left - size / 2,
      top: top - size / 2,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color.withOpacity(0.14), color.withOpacity(0)],
          ),
        ),
      ),
    );
  }
}
