import 'package:flutter/material.dart';

/// Reusable section heading with a small neon underline.
/// White text so it stays readable on the dark background.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key});

  final String title;

  static const neon = Color(0xFFB6FF00);
  static const white = Color(0xFFF2F5F2);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: white,
          ),
        ),
        const SizedBox(height: 6),
        Container(height: 3, width: 48, color: neon),
      ],
    );
  }
}
