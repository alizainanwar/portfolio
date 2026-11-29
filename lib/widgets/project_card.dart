import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/project.dart';
import 'skill_chip.dart';

/// Reusable card for one project.
/// Dark panel like the other sections (About, Experience, ...):
/// dark background, white text, neon accent.
/// Lifts + glows on hover (web).
class ProjectCard extends StatefulWidget {
  const ProjectCard(this.project, {super.key});

  final Project project;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  static const panel = Color(0xFF101414);
  static const neon = Color(0xFFB6FF00);
  static const muted = Color(0xFF9AA5A0);
  static const white = Color(0xFFF2F5F2);

  bool _hover = false;

  static Future<void> _openLink(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final project = widget.project;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _hover ? -4 : 0, 0),
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: _hover ? neon.withOpacity(.5) : Colors.white10,
          ),
          boxShadow: _hover
              ? [
                  BoxShadow(
                    color: neon.withOpacity(.12),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ]
              : null,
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
              const SizedBox(height: 14),
              Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                  onPressed: () => _openLink(project.link!),
                  icon: Icon(
                    project.link!.contains('github.com')
                        ? Icons.code
                        : Icons.open_in_new,
                    size: 16,
                  ),
                  label: Text(
                    project.link!.contains('github.com')
                        ? 'View on GitHub'
                        : 'View Live',
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: neon,
                    side: BorderSide(color: neon.withOpacity(.4)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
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
      ),
    );
  }
}
