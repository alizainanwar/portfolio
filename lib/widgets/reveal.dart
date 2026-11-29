import 'package:flutter/material.dart';

/// Fades + slides its child in the first time it scrolls into view.
/// Sections below the fold start invisible and reveal on scroll.
class Reveal extends StatefulWidget {
  const Reveal({super.key, required this.child});

  final Widget child;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> {
  bool _visible = false;
  ScrollPosition? _position;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _position?.removeListener(_check);
    _position = Scrollable.of(context).position;
    _position?.addListener(_check);
    _check();
  }

  void _check() {
    if (_visible || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _check());
      return;
    }
    final top = box.localToGlobal(Offset.zero).dy;
    final height = MediaQuery.of(context).size.height;
    if (top < height * 0.9) {
      setState(() => _visible = true);
      _position?.removeListener(_check);
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _visible ? 1 : 0,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOut,
      child: AnimatedSlide(
        offset: _visible ? Offset.zero : const Offset(0, 0.08),
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}
