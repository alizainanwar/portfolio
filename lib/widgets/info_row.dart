import 'package:flutter/material.dart';

/// Reusable icon + label + value row (contact, experience, education).
/// Dark theme like the rest of the portfolio: neon icon, muted label,
/// white value — otherwise the value is dark-on-dark and unreadable.
class InfoRow extends StatelessWidget {
  const InfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;

  /// When set, the whole row is tappable (e.g. open a link).
  final VoidCallback? onTap;

  static const neon = Color(0xFFB6FF00);
  static const muted = Color(0xFF9AA5A0);
  static const white = Color(0xFFF2F5F2);

  @override
  Widget build(BuildContext context) {
    final row = Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: neon),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: muted)),
                Text(
                  value,
                  style: const TextStyle(fontSize: 15, color: white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
    if (onTap == null) return row;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: row,
    );
  }
}
