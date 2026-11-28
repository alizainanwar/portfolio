import 'package:flutter/material.dart';

/// Reusable small chip for one skill.
class SkillChip extends StatelessWidget {
  const SkillChip(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      backgroundColor: Colors.teal.shade50,
      side: BorderSide(color: Colors.teal.shade100),
    );
  }
}
