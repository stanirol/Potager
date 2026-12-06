import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/app_state.dart';
import '../domain/models.dart';
import '../core/theme.dart';
import 'widgets.dart';

class AdviceScreen extends StatefulWidget {
  const AdviceScreen({super.key});
  @override
  State<AdviceScreen> createState() => _AdviceScreenState();
}

class _AdviceScreenState extends State<AdviceScreen> {
  String theme = 'Tous';
  @override
  Widget build(BuildContext context) {
    final all = context.watch<AppState>().advices;
    final themes = ['Tous', ...all.map((a) => a.theme).toSet()];
    final shown = theme == 'Tous'
        ? all
        : all.where((a) => a.theme == theme).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Conseils du jardinier')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Des gestes simples, en prévention d’abord. Conseils généraux : adaptez-les à votre jardin et aux recommandations locales.',
            style: TextStyle(color: PotagerTheme.muted),
          ),
          SizedBox(
            height: 54,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: themes
                  .map(
                    (t) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(t),
                        selected: t == theme,
                        onSelected: (_) => setState(() => theme = t),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          ...shown.map((a) => _AdviceCard(advice: a)),
        ],
      ),
    );
  }
}

class _AdviceCard extends StatelessWidget {
  final Advice advice;
  const _AdviceCard({required this.advice});
  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 12),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  advice.title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE6EBDD),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Niveau ${advice.approachLevel}',
                  style: const TextStyle(
                    color: PotagerTheme.forest,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(advice.body),
          const SizedBox(height: 10),
          Text(advice.theme, style: const TextStyle(color: PotagerTheme.muted)),
          if (advice.needsExpertCheck)
            const Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text(
                'À vérifier avec un spécialiste',
                style: TextStyle(
                  color: PotagerTheme.terracotta,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    ),
  );
}
