
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/portfolio_controller.dart';
import '../widgets/custom_button.dart';
import '../widgets/info_row.dart';
import '../widgets/project_card.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  static const bg = Color(0xFF080A0A);
  static const panel = Color(0xFF101414);
  static const neon = Color(0xFFB6FF00);
  static const muted = Color(0xFF9AA5A0);

  final _scrollController = ScrollController();
  final _aboutKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _contactKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Smoothly scrolls to a section when its AppBar link is tapped.
  void _scrollTo(GlobalKey key) {
    final context = key.currentContext;
    if (context == null) return;
    Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      alignment: 0.05,
    );
  }

  /// AppBar navigation items: label + section to scroll to.
  List<(String, GlobalKey)> get _navItems => [
        ('About', _aboutKey),
        ('Skills', _skillsKey),
        ('Projects', _projectsKey),
        ('Experience', _experienceKey),
        ('Contact', _contactKey),
      ];

  Widget _navButton(String label, GlobalKey key) {
    return TextButton(
      onPressed: () => _scrollTo(key),
      child: Text(
        label,
        style: const TextStyle(
          color: muted,
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  /// Opens a link in the browser / dialer instead of just showing it.
  static Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      Get.snackbar('Could not open', url);
    }
  }

  /// Copies text (e.g. the email address) instead of opening a mail app,
  /// because mailto: does not open on the user's phone.
  static Future<void> _copy(String text, String label) async {
    await Clipboard.setData(ClipboardData(text: text));
    Get.snackbar('$label copy ho gaya', text);
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.find<PortfolioController>();
    final compact = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        elevation: 0,
        title: InkWell(
          onTap: () => _scrollController.animateTo(
            0,
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut,
          ),
          child: const Text(
            'AZ. / PORTFOLIO',
            style: TextStyle(
              color: neon,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
              fontSize: 14,
            ),
          ),
        ),
        actions: [
          if (!compact)
            ..._navItems.map((item) => _navButton(item.$1, item.$2)),
          if (compact)
            PopupMenuButton<GlobalKey>(
              icon: const Icon(Icons.menu, color: neon),
              color: panel,
              onSelected: _scrollTo,
              itemBuilder: (context) => _navItems
                  .map(
                    (item) => PopupMenuItem<GlobalKey>(
                      value: item.$2,
                      child: Text(
                        item.$1,
                        style: const TextStyle(color: white),
                      ),
                    ),
                  )
                  .toList(),
            ),
          Padding(
            padding: const EdgeInsets.only(right: 18),
            child: _status(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Padding(
              padding: EdgeInsets.all(compact ? 18 : 35),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // HERO
                  Container(
                    padding: EdgeInsets.all(compact ? 22 : 38),
                    decoration: BoxDecoration(
                      color: panel,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: neon.withOpacity(.35),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: neon.withOpacity(.05),
                          blurRadius: 30,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('01 / INTRODUCTION'),
                        const SizedBox(height: 25),

                        if (compact)
                          Center(child: _profile())
                        else
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: _intro(c, compact),
                              ),
                              const SizedBox(width: 30),
                              _profile(),
                            ],
                          ),

                        if (compact) ...[
                          const SizedBox(height: 25),
                          _intro(c, compact),
                        ],

                        const SizedBox(height: 25),

                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            CustomButton(
                              label: 'Phone',
                              icon: Icons.phone_outlined,
                              onPressed: () => _open('tel:${c.phone}'),
                            ),
                            CustomButton(
                              label: 'Email',
                              icon: Icons.mail_outline,
                              onPressed: () => _copy(c.email, 'Email'),
                            ),
                            CustomButton(
                              label: 'LinkedIn',
                              icon: Icons.work_outline,
                              onPressed: () => _open(c.linkedin),
                            ),
                            CustomButton(
                              label: 'GitHub',
                              icon: Icons.code,
                              onPressed: () => _open(c.github),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 45),

                  // ABOUT
                  KeyedSubtree(
                    key: _aboutKey,
                    child: _label('02 / ABOUT'),
                  ),
                  const SizedBox(height: 15),

                  _panel(
                    child: Text(
                      c.about,
                      style: const TextStyle(
                        color: muted,
                        fontSize: 15,
                        height: 1.8,
                      ),
                    ),
                  ),

                  const SizedBox(height: 45),

                  // SKILLS
                  KeyedSubtree(
                    key: _skillsKey,
                    child: _label('03 / TECH STACK'),
                  ),
                  const SizedBox(height: 15),

                  _panel(
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 12,
                      children: c.skills.map((s) {
                        return _techChip(s);
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 45),

                  // PROJECTS
                  KeyedSubtree(
                    key: _projectsKey,
                    child: _label('04 / PROJECT ARCHIVE'),
                  ),
                  const SizedBox(height: 15),

                  Obx(
                    () => Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: c.filters.map((f) {
                        final selected = c.filter.value == f;

                        return FilterChip(
                          label: Text(f),
                          selected: selected,
                          onSelected: (_) => c.filter.value = f,
                          backgroundColor: panel,
                          selectedColor: neon.withOpacity(.15),
                          side: BorderSide(
                            color: selected ? neon : Colors.white12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          labelStyle: TextStyle(
                            color: selected ? neon : muted,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 18),

                  Obx(
                    () => Column(
                      children: c.filteredProjects
                          .map(
                            (p) => Padding(
                              padding: const EdgeInsets.only(
                                bottom: 15,
                              ),
                              child: ProjectCard(p),
                            ),
                          )
                          .toList(),
                    ),
                  ),

                  const SizedBox(height: 45),

                  // EXPERIENCE
                  KeyedSubtree(
                    key: _experienceKey,
                    child: _label('05 / EXPERIENCE'),
                  ),
                  const SizedBox(height: 15),

                  _timeline(
                    icon: Icons.work_outline,
                    title: c.experienceRole,
                    subtitle: c.experienceOrg,
                    detail:
                        '${c.experiencePeriod}\n${c.experiencePlace}',
                  ),

                  const SizedBox(height: 45),

                  // EDUCATION
                  _label('06 / EDUCATION'),
                  const SizedBox(height: 15),

                  _timeline(
                    icon: Icons.school_outlined,
                    title: 'Education',
                    subtitle: c.education,
                    detail: 'Academic background',
                  ),

                  const SizedBox(height: 45),

                  // CERTIFICATIONS
                  _label('07 / CERTIFICATIONS'),
                  const SizedBox(height: 15),

                  _panel(
                    child: Column(
                      children: c.certifications.map((cert) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                          ),
                          child: Row(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              const Text(
                                '[✓]',
                                style: TextStyle(
                                  color: neon,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Text(
                                  cert,
                                  style: const TextStyle(
                                    color: white,
                                    fontSize: 14,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 45),

                  // CONTACT
                  Container(
                    key: _contactKey,
                    width: double.infinity,
                    padding: EdgeInsets.all(compact ? 22 : 35),
                    decoration: BoxDecoration(
                      color: const Color(0xFF151B0D),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: neon.withOpacity(.45),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('08 / CONTACT'),

                        const SizedBox(height: 20),

                        Text(
                          "LET'S BUILD\nTHE FUTURE.",
                          style: TextStyle(
                            fontSize: compact ? 35 : 52,
                            fontWeight: FontWeight.w900,
                            color: neon,
                            height: 1.1,
                            letterSpacing: -1.5,
                          ),
                        ),

                        const SizedBox(height: 15),

                        const Text(
                          'Got an idea? Let’s turn it into reality.',
                          style: TextStyle(
                            color: muted,
                            fontSize: 14,
                          ),
                        ),

                        const SizedBox(height: 25),

                        InfoRow(
                          icon: Icons.phone_outlined,
                          label: 'Phone',
                          value: c.phone,
                          onTap: () => _open('tel:${c.phone}'),
                        ),
                        const SizedBox(height: 12),
                        InfoRow(
                          icon: Icons.mail_outline,
                          label: 'Email',
                          value: c.email,
                          onTap: () => _copy(c.email, 'Email'),
                        ),
                        const SizedBox(height: 12),
                        InfoRow(
                          icon: Icons.code,
                          label: 'GitHub',
                          value: c.github,
                          onTap: () => _open(c.github),
                        ),
                        const SizedBox(height: 12),
                        InfoRow(
                          icon: Icons.work_outline,
                          label: 'LinkedIn',
                          value: c.linkedin,
                          onTap: () => _open(c.linkedin),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  const Center(
                    child: Text(
                      '© AZ / DEVELOPED WITH PRECISION',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white30,
                        fontSize: 10,
                        letterSpacing: 2,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _intro(PortfolioController c, bool compact) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'HELLO, I AM',
          style: TextStyle(
            color: neon,
            letterSpacing: 4,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          c.name.toUpperCase(),
          style: TextStyle(
            fontSize: compact ? 34 : 48,
            color: white,
            fontWeight: FontWeight.w900,
            letterSpacing: -1.5,
            height: 1.1,
          ),
        ),

        const SizedBox(height: 15),

        Text(
          c.headline,
          style: const TextStyle(
            color: muted,
            fontSize: 16,
            height: 1.7,
          ),
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            const Icon(
              Icons.location_on_outlined,
              color: neon,
              size: 17,
            ),
            const SizedBox(width: 8),
            Text(
              c.location,
              style: const TextStyle(
                color: muted,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _profile() {
    return Container(
      width: 170,
      height: 190,
      decoration: BoxDecoration(
        color: const Color(0xFF171E13),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: neon.withOpacity(.5)),
        boxShadow: [
          BoxShadow(
            color: neon.withOpacity(.10),
            blurRadius: 30,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Image.asset(
          'assets/images/profile.jpg',
          width: 170,
          height: 190,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _status() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: neon.withOpacity(.35)),
        color: neon.withOpacity(.06),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, color: neon, size: 7),
          SizedBox(width: 7),
          Text(
            'ONLINE',
            style: TextStyle(
              color: neon,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _label(String text) {
    return Row(
      children: [
        Text(
          text,
          style: const TextStyle(
            color: neon,
            fontSize: 12,
            letterSpacing: 2,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            height: 1,
            color: neon.withOpacity(.18),
          ),
        ),
      ],
    );
  }

  Widget _techChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 11,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: neon.withOpacity(.25),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.code,
            color: neon,
            size: 15,
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              color: white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _panel({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white10),
      ),
      child: child,
    );
  }

  Widget _timeline({
    required IconData icon,
    required String title,
    required String subtitle,
    required String detail,
  }) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: neon.withOpacity(.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: neon.withOpacity(.25),
              ),
            ),
            child: Icon(icon, color: neon, size: 24),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: neon,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  detail,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 13,
                    height: 1.7,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static const white = Color(0xFFF2F5F2);
}
