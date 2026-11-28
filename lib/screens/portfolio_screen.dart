import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/portfolio_controller.dart';
import '../widgets/custom_button.dart';
import '../widgets/info_row.dart';
import '../widgets/project_card.dart';
import '../widgets/section_title.dart';
import '../widgets/skill_chip.dart';

/// One scrollable portfolio page. Stateless only - all state
/// lives in PortfolioController (GetX).
class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PortfolioController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Portfolio'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 44,
                    backgroundColor: Colors.teal,
                    child: Text(
                      'AZ',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    controller.name,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    controller.headline,
                    style: const TextStyle(fontSize: 15, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  InfoRow(
                    icon: Icons.location_on,
                    label: 'Based in',
                    value: controller.location,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      CustomButton(
                        label: 'Email',
                        icon: Icons.email,
                        onPressed: () => Get.snackbar('Email', controller.email),
                      ),
                      CustomButton(
                        label: 'LinkedIn',
                        icon: Icons.work,
                        onPressed: () =>
                            Get.snackbar('LinkedIn', controller.linkedin),
                      ),
                      CustomButton(
                        label: 'GitHub',
                        icon: Icons.code,
                        onPressed: () =>
                            Get.snackbar('GitHub', controller.github),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // About
            const SectionTitle('About'),
            const SizedBox(height: 12),
            Text(controller.about, style: const TextStyle(fontSize: 15)),
            const SizedBox(height: 32),

            // Skills
            const SectionTitle('Skills'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children:
                  controller.skills.map((s) => SkillChip(s)).toList(),
            ),
            const SizedBox(height: 32),

            // Projects
            const SectionTitle('Projects'),
            const SizedBox(height: 12),
            Obx(
              () => Wrap(
                spacing: 8,
                children: controller.filters
                    .map(
                      (f) => ChoiceChip(
                        label: Text(f),
                        selected: controller.filter.value == f,
                        onSelected: (_) => controller.filter.value = f,
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 12),
            Obx(
              () => Column(
                children: controller.filteredProjects
                    .map((p) => ProjectCard(p))
                    .toList(),
              ),
            ),
            const SizedBox(height: 32),

            // Experience
            const SectionTitle('Experience'),
            const SizedBox(height: 12),
            InfoRow(
              icon: Icons.work,
              label: controller.experienceRole,
              value:
                  '${controller.experienceOrg} · ${controller.experiencePeriod}\n${controller.experiencePlace}',
            ),
            const SizedBox(height: 32),

            // Education
            const SectionTitle('Education'),
            const SizedBox(height: 12),
            InfoRow(
              icon: Icons.school,
              label: 'Degree',
              value: controller.education,
            ),
            const SizedBox(height: 32),

            // Certifications
            const SectionTitle('Certifications'),
            const SizedBox(height: 12),
            ...controller.certifications.map(
              (c) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Text('•  $c', style: const TextStyle(fontSize: 15)),
              ),
            ),
            const SizedBox(height: 32),

            // Contact
            const SectionTitle('Contact'),
            const SizedBox(height: 12),
            InfoRow(icon: Icons.email, label: 'Email', value: controller.email),
            InfoRow(icon: Icons.code, label: 'GitHub', value: controller.github),
            InfoRow(
              icon: Icons.work,
              label: 'LinkedIn',
              value: controller.linkedin,
            ),
            const SizedBox(height: 24),
            const Center(
              child: Text(
                'Ali Zain Anwar — Flutter Developer, Lahore, Pakistan',
                style: TextStyle(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
