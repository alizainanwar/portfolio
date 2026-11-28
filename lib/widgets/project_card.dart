import 'package:flutter/material.dart';

import '../models/project.dart';
import 'skill_chip.dart';

/// Reusable card for one project.
/// Dark panel like the other sections (About, Experience, ...):
/// dark background, white text, neon accent.
class ProjectCard extends StatelessWidget {
  const ProjectCard(this.project, {super.key});

  final Project project;

  static const panel = Color(0xFF101414);
  static const neon = Color(0xFFB6FF00);
  static const muted = Color(0xFF9AA5A0);
  static const white = Color(0xFFF2F5F2);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  project.title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: white,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: neon.withOpacity(.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: neon.withOpacity(.25)),
                ),
                child: Text(
                  project.type,
                  style: const TextStyle(
                    fontSize: 12,
                    color: neon,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            project.description,
            style: const TextStyle(color: muted, fontSize: 14, height: 1.6),
          ),
          if (project.link != null) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.link, color: neon, size: 16),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    project.link!,
                    style: const TextStyle(color: neon, fontSize: 13),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: project.techs.map((t) => SkillChip(t)).toList(),
          ),
        ],
      ),
    );
  }
}
