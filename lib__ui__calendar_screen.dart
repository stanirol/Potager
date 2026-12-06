import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme.dart';
import '../data/demo_catalog.dart';
import '../domain/calendar_service.dart';
import '../domain/climate.dart';
import '../domain/models.dart';
import '../state/app_state.dart';
import 'plant_detail_screen.dart';
import 'widgets.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});
  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  int month = DateTime.now().month;
  PlantCategory? category;
  PlantPeriod period = PlantPeriod.sow;

  @override
  Widget build(BuildContext context) {
    final garden = context.watch<AppState>().gardens.first;
    final shift = Climate.offset(
      Climate.zoneForDepartement(garden.commune.departement),
      garden.commune.altitude,
    );
    final selectedPlants = demoPlants
        .where((p) => category == null || p.category == category)
        .toList();
    final plants = CalendarService.plantsForMonth(
      selectedPlants,
      month,
      period,
      shiftDays: shift,
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Calendrier du potager')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Un fil saisonnier à adapter à votre région, votre altitude et la météo. Toutes les périodes sont indicatives.',
            style: TextStyle(color: PotagerTheme.muted),
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<PlantPeriod>(
            value: period,
            decoration: const InputDecoration(labelText: 'Période'),
            items: PlantPeriod.values
                .map((p) => DropdownMenuItem(value: p, child: Text(_period(p))))
                .toList(),
            onChanged: (v) => setState(() => period = v ?? period),
          ),
          const SectionTitle('Votre année'),
          SizedBox(
            height: 62,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: List.generate(12, (i) {
                final m = i + 1;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(_month(m)),
                    selected: m == month,
                    onSelected: (_) => setState(() => month = m),
                  ),
                );
              }),
            ),
          ),
          const SectionTitle('Catégorie'),
          Wrap(
            spacing: 8,
            children: <PlantCategory?>[null, ...PlantCategory.values]
                .map(
                  (c) => ChoiceChip(
                    label: Text(c == null ? 'Toutes' : _category(c)),
                    selected: category == c,
                    onSelected: (_) => setState(() => category = c),
                  ),
                )
                .toList(),
          ),
          SectionTitle('${_period(period)} en ${_month(month)}'),
          if (plants.isEmpty)
            const EmptyState(
              title: 'Pas de repère ce mois-ci',
              body: 'Explorez un autre mois : certaines périodes traversent plusieurs saisons.',
            )
          else
            ...plants.map(
              (p) => Card(
                child: ListTile(
                  title: Text(p.name),
                  subtitle: Text(
                    'Repère indicatif · décalage local estimé ${shift} j',
                  ),
                  trailing: const Icon(Icons.add_circle_outline),
                  onTap: () => showModalBottomSheet<void>(
                    context: context,
                    builder: (c) => SafeArea(
                      child: Wrap(
                        children: [
                          ListTile(
                            title: Text(
                              p.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          ListTile(
                            leading: const Icon(Icons.info_outline),
                            title: const Text('Voir la fiche'),
                            onTap: () {
                              Navigator.pop(c);
                              Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (_) => PlantDetailScreen(plant: p),
                                ),
                              );
                            },
                          ),
                          ListTile(
                            leading: const Icon(Icons.add),
                            title: const Text('Ajouter à mon jardin'),
                            onTap: () async {
                              await context.read<AppState>().addCrop(
                                context.read<AppState>().gardens.first.id,
                                p,
                              );
                              if (c.mounted) Navigator.pop(c);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _month(int m) => const [
    'janvier',
    'février',
    'mars',
    'avril',
    'mai',
    'juin',
    'juillet',
    'août',
    'septembre',
    'octobre',
    'novembre',
    'décembre',
  ][m - 1];
  String _period(PlantPeriod p) => switch (p) {
    PlantPeriod.sow => 'Semis',
    PlantPeriod.plant => 'Plantation',
    PlantPeriod.maintain => 'Entretien',
    PlantPeriod.harvest => 'Récolte',
  };
  String _category(PlantCategory c) => switch (c) {
    PlantCategory.vegetable => 'Légumes',
    PlantCategory.fruit => 'Fruits',
    PlantCategory.herb => 'Aromatiques',
    PlantCategory.flower => 'Fleurs',
  };
}
