import 'package:flutter/material.dart';

/// Reusable small chip for one skill.
/// Dark chip like the rest of the portfolio (dark bg, neon border).
class SkillChip extends StatelessWidget {
  const SkillChip(this.label, {super.key});

  final String label;

  static const neon = Color(0xFFB6FF00);
  static const white = Color(0xFFF2F5F2);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFF080A0A),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: neon.withOpacity(.25)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: white,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
