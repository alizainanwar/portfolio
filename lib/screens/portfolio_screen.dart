
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/portfolio_controller.dart';
import '../widgets/animated_background.dart';
import '../widgets/custom_button.dart';
import '../widgets/info_row.dart';
import '../widgets/project_card.dart';
import '../widgets/reveal.dart';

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

  double _progress = 0;
  bool _showBackToTop = false;
  String? _activeSection;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  /// Tracks scroll progress (top bar), the back-to-top button,
  /// and the active section for the AppBar (scroll-spy).
  void _onScroll() {
    final max = _scrollController.position.maxScrollExtent;
    final offset = _scrollController.position.pixels;
    final progress = max <= 0 ? 0.0 : (offset / max).clamp(0.0, 1.0);
    final showTop = offset > 600;
    String? active;
    for (final item in _navItems) {
      final box =
          item.$2.currentContext?.findRenderObject() as RenderBox?;
      if (box == null || !box.hasSize) continue;
      if (box.localToGlobal(Offset.zero).dy <= 140) active = item.$1;
    }
    if (progress != _progress ||
        showTop != _showBackToTop ||
        active != _activeSection) {
      setState(() {
        _progress = progress;
        _showBackToTop = showTop;
        _activeSection = active;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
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
    final active = _activeSection == label;
    return TextButton(
      onPressed: () => _scrollTo(key),
      child: Text(
        label,
        style: TextStyle(
          color: active ? neon : muted,
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  /// Thin neon scroll-progress bar under the AppBar.
  Widget _progressBar() {
    return Container(
      height: 3,
      color: Colors.white10,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
          width: MediaQuery.of(context).size.width * _progress,
          height: 3,
          color: neon,
        ),
      ),
    );
  }

  /// Small neon-outlined icon button for the footer socials.
  Widget _footerIconButton(IconData icon, String url) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: neon.withOpacity(.35)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: IconButton(
        onPressed: () => _open(url),
        icon: Icon(icon, color: neon, size: 20),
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
          const SizedBox(width: 18),
        ],
      ),
      floatingActionButton: _showBackToTop
          ? FloatingActionButton(
              onPressed: () => _scrollController.animateTo(
                0,
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOut,
              ),
              backgroundColor: neon,
              child: const Icon(Icons.arrow_upward, color: bg),
            )
          : null,
      body: Stack(
        children: [
          const AnimatedBackground(),
          Column(
            children: [
              _progressBar(),
              Expanded(
                child: SingleChildScrollView(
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
                  Reveal(
                    child: Container(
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
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: neon.withOpacity(.08),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: neon.withOpacity(.35),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: neon,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(
                                    'Available for Flutter roles',
                                    style: TextStyle(
                                      color: neon,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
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

                        const SizedBox(height: 28),

                        _stats(c),
                      ],
                    ),
                  ),
                  ),

                  const SizedBox(height: 45),

                  // ABOUT
                  Reveal(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                      ],
                    ),
                  ),

                  const SizedBox(height: 45),

                  // SKILLS
                  Reveal(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        KeyedSubtree(
                    key: _skillsKey,
                    child: _label('03 / TECH STACK'),
                  ),
                  const SizedBox(height: 15),

                  _panel(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var i = 0; i < c.skillGroups.length; i++) ...[
                          Text(
                            c.skillGroups[i].$1,
                            style: const TextStyle(
                              color: neon,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 10,
                            runSpacing: 12,
                            children: c.skillGroups[i].$2.map((s) {
                              return _techChip(s);
                            }).toList(),
                          ),
                          if (i < c.skillGroups.length - 1)
                            const SizedBox(height: 20),
                        ],
                      ],
                    ),
                  ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 45),

                  // PROJECTS
                  Reveal(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                    () {
                      // Read the observable here, inside Obx's tracking:
                      // LayoutBuilder's builder runs later (during layout),
                      // so reading filteredProjects there leaves Obx with
                      // nothing to track and GetX throws.
                      final projects = c.filteredProjects;
                      return LayoutBuilder(
                        builder: (context, constraints) {
                          final wide = constraints.maxWidth >= 650;
                          final cardWidth = wide
                              ? (constraints.maxWidth - 15) / 2
                              : constraints.maxWidth;
                          return Wrap(
                            spacing: 15,
                            runSpacing: 15,
                            children: projects
                                .map(
                                  (p) => SizedBox(
                                    width: cardWidth,
                                    child: ProjectCard(p),
                                  ),
                                )
                                .toList(),
                          );
                        },
                      );
                    },
                  ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 45),

                  // EXPERIENCE — journey timeline
                  Reveal(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        KeyedSubtree(
                    key: _experienceKey,
                    child: _label('05 / EXPERIENCE'),
                  ),
                  const SizedBox(height: 15),

                  Stack(
                    children: [
                      Positioned(
                        left: 7,
                        top: 12,
                        bottom: 12,
                        child: Container(
                          width: 2,
                          color: neon.withOpacity(.25),
                        ),
                      ),
                      Column(
                        children: [
                          _timelineEntry(
                            icon: Icons.work_outline,
                            title: c.experienceRole,
                            subtitle: c.experienceOrg,
                            detail:
                                '${c.experiencePeriod}\n${c.experiencePlace}',
                          ),
                          const SizedBox(height: 16),
                          _timelineEntry(
                            icon: Icons.school_outlined,
                            title: 'Education',
                            subtitle: c.education,
                            detail: 'Academic background',
                          ),
                        ],
                      ),
                    ],
                  ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 45),

                  // CERTIFICATIONS
                  Reveal(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('06 / CERTIFICATIONS'),
                  const SizedBox(height: 15),

                  LayoutBuilder(
                    builder: (context, constraints) {
                      final wide = constraints.maxWidth >= 650;
                      final cardWidth = wide
                          ? (constraints.maxWidth - 12) / 2
                          : constraints.maxWidth;
                      return Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: c.certifications.map((cert) {
                          return SizedBox(
                            width: cardWidth,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                              decoration: BoxDecoration(
                                color: panel,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: Colors.white10),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.verified,
                                    color: neon,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      cert,
                                      style: const TextStyle(
                                        color: white,
                                        fontSize: 14,
                                        height: 1.4,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 45),

                  // CONTACT
                  Reveal(
                    child: Container(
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
                        _label('07 / CONTACT'),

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
                  ),

                  const SizedBox(height: 30),

                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _footerIconButton(Icons.work_outline, c.linkedin),
                          const SizedBox(width: 12),
                          _footerIconButton(Icons.code, c.github),
                        ],
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        '© 2026 Ali Zain Anwar',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white30,
                          fontSize: 11,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'BUILT WITH FLUTTER',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white30,
                          fontSize: 10,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
              ),
              ),
            ],
          ),
        ],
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

        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [white, neon],
          ).createShader(bounds),
          blendMode: BlendMode.srcIn,
          child: Text(
            c.name.toUpperCase(),
            style: TextStyle(
              fontSize: compact ? 34 : 48,
              fontWeight: FontWeight.w900,
              letterSpacing: -1.5,
              height: 1.1,
            ),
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
      width: 176,
      height: 196,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [neon, Color(0xFF00E5A0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: neon.withOpacity(.25),
            blurRadius: 40,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(21),
        child: Image.asset(
          'assets/images/profile.jpg',
          width: 170,
          height: 190,
          fit: BoxFit.cover,
        ),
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

  /// Hero stats: years of experience, projects built, tax clients.
  /// Numbers count up once when the page loads.
  Widget _stats(PortfolioController c) {
    final stats = [
      (1, '+', 'Years Experience'),
      (c.projects.length, '', 'Projects Built'),
      (50, '+', 'Tax Clients'),
    ];
    return Wrap(
      spacing: 36,
      runSpacing: 16,
      children: stats.map((s) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _CountUp(target: s.$1, suffix: s.$2),
            const SizedBox(height: 4),
            Text(
              s.$3,
              style: const TextStyle(
                color: muted,
                fontSize: 12,
              ),
            ),
          ],
        );
      }).toList(),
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

  /// One entry in the journey timeline: neon dot on the line + card.
  Widget _timelineEntry({
    required IconData icon,
    required String title,
    required String subtitle,
    required String detail,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 16,
          height: 16,
          margin: const EdgeInsets.only(top: 22),
          decoration: BoxDecoration(
            color: neon,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: neon.withOpacity(.5),
                blurRadius: 12,
              ),
            ],
          ),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Container(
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
          ),
        ),
      ],
    );
  }

  static const white = Color(0xFFF2F5F2);
}

/// Counts a number up from 0 once when first built.
class _CountUp extends StatelessWidget {
  const _CountUp({required this.target, required this.suffix});

  final int target;
  final String suffix;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: target.toDouble()),
      duration: const Duration(milliseconds: 1200),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Text(
          '${value.toInt()}$suffix',
          style: const TextStyle(
            color: Color(0xFFB6FF00),
            fontSize: 26,
            fontWeight: FontWeight.w900,
          ),
        );
      },
    );
  }
}
