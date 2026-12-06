import 'package:flutter/material.dart';

import '../domain/models.dart';
import '../core/theme.dart';
import '../core/formatters.dart';
import 'widgets.dart';

class PlantDetailScreen extends StatelessWidget {
  final Plant plant;
  const PlantDetailScreen({required this.plant, super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(plant.name)),
    body: ListView(
      padding: const EdgeInsets.all(22),
      children: [
        Container(
          height: 160,
          decoration: BoxDecoration(
            color: const Color(0xFFDCE8D8),
            borderRadius: BorderRadius.circular(26),
          ),
          child: const Icon(Icons.eco, size: 88, color: PotagerTheme.forest),
        ),
        const SectionTitle('Une plante à accompagner'),
        Text(
          plant.description.isEmpty
              ? 'Observez ses besoins au fil de la saison et adaptez les gestes à votre jardin.'
              : plant.description,
        ),
        const SectionTitle('Repères saisonniers'),
        const Text(
          'Ces périodes sont indicatives ; elles varient selon votre commune, l’altitude et la météo.',
        ),
        ...PlantPeriod.values
            .where((p) => plant.months(p).isNotEmpty)
            .map(
              (p) => Card(
                child: ListTile(
                  leading: const Icon(Icons.calendar_today_outlined),
                  title: Text(_name(p)),
                  subtitle: Text(
                    plant
                        .months(p)
                        .map(
                          (m) =>
                              formatDateFr(DateTime(2026, m, 1))
                                  .split(' ')
                                  .last,
                        )
                        .join(', '),
                  ),
                ),
              ),
            ),
        const SectionTitle('Sensibilité'),
        Text(
          plant.frostSensitive
              ? 'Culture sensible au gel : vérifiez les prévisions locales.'
              : 'Tolérance variable selon les variétés et le stade de culture.',
        ),
      ],
    ),
  );
}

String _name(PlantPeriod p) => switch (p) {
  PlantPeriod.sow => 'Semis',
  PlantPeriod.plant => 'Plantation',
  PlantPeriod.maintain => 'Entretien',
  PlantPeriod.harvest => 'Récolte',
};
