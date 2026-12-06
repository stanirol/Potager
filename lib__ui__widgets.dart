import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../core/formatters.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final String? trailing;
  final VoidCallback? onTap;
  const SectionTitle(this.title, {this.trailing, this.onTap, super.key});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 24, bottom: 12),
    child: Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: PotagerTheme.ink,
            ),
          ),
        ),
        if (trailing != null)
          TextButton(onPressed: onTap, child: Text(trailing!)),
      ],
    ),
  );
}

class EmptyState extends StatelessWidget {
  final String title, body;
  final IconData icon;
  const EmptyState({
    required this.title,
    required this.body,
    this.icon = Icons.spa_outlined,
    super.key,
  });
  @override
  Widget build(BuildContext context) => Semantics(
    label: '$title. $body',
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFECEFE3),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Icon(icon, size: 38, color: PotagerTheme.forest),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
          ),
          const SizedBox(height: 6),
          Text(
            body,
            textAlign: TextAlign.center,
            style: const TextStyle(color: PotagerTheme.muted),
          ),
        ],
      ),
    ),
  );
}

class DatePill extends StatelessWidget {
  final DateTime date;
  const DatePill(this.date, {super.key});
  @override
  Widget build(BuildContext context) => Text(
    relativeDay(date),
    style: const TextStyle(
      color: PotagerTheme.forest,
      fontWeight: FontWeight.w600,
    ),
  );
}
