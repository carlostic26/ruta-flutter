import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class LoadingProgressBar extends StatelessWidget {
  final double width;
  final double lineHeight;
  final int animationDurationMs;
  final LinearGradient? linearGradient;
  final Color backgroundColor;
  final Curve curve;
  final VoidCallback? onAnimationEnd;

  const LoadingProgressBar({
    super.key,
    required this.width,
    this.lineHeight = 18.0,
    this.animationDurationMs = 3000,
    this.linearGradient,
    this.backgroundColor = const Color(0xFF0E1F3D),
    this.curve = Curves.easeInOutCubic,
    this.onAnimationEnd,
  });

  @override
  Widget build(BuildContext context) {
    return LinearPercentIndicator(
      width: width,
      lineHeight: lineHeight,
      percent: 1.0,
      animation: true,
      animationDuration: animationDurationMs,
      curve: curve,
      linearGradient: linearGradient ??
          const LinearGradient(
            colors: [
              Color(0xFF0175C2), // Azul Flutter
              Color(0xFF54C5F8), // Celeste Flutter
              Color(0xFF68A4B8), // Teal del logo
            ],
          ),
      backgroundColor: backgroundColor,
      barRadius: Radius.circular(lineHeight),
      alignment: MainAxisAlignment.center,
      onAnimationEnd: onAnimationEnd,
    );
  }
}
