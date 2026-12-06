import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/app_state.dart';
import '../domain/models.dart';
import '../data/demo_catalog.dart';
import '../core/theme.dart';
import 'widgets.dart';
import 'plant_detail_screen.dart';
import '../domain/calendar_service.dart';
import '../core/formatters.dart';

class GardenScreen extends StatelessWidget {
  const GardenScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final garden = state.gardens.first;
    final planted = state.crops[garden.id] ?? [];
    final upcoming = CalendarService.upcomingTasks(
      state.tasks.where((t) => t.gardenId == garden.id).toList(),
      limit: 5,
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(garden.name),
        actions: [
          IconButton(
            tooltip: 'Profil',
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Ouvrez l’onglet Profil pour vos réglages.'),
              ),
            ),
            icon: const Icon(Icons.tune),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: PotagerTheme.forest,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'AU FIL DES SAISONS',
                  style: TextStyle(
                    color: Color(0xFFDCE8D8),
                    letterSpacing: 1.4,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Bonjour${state.userName.isEmpty ? '' : ', ${state.userName}'} 🌱',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${garden.commune.name} · ${DateTime.now().day}/${DateTime.now().month} · Repères indicatifs',
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          if (state.alerts.isNotEmpty) ...[
            const SectionTitle('À surveiller'),
            ...state.alerts
                .take(2)
                .map(
                  (a) => Card(
                    child: ListTile(
                      leading: const Icon(
                        Icons.cloud_outlined,
                        color: PotagerTheme.terracotta,
                      ),
                      title: Text(a.message),
                      subtitle: Text(
                        '${a.explanation}\n${formatDateFr(a.date)} · mise à jour ${formatDateFr(a.updatedAt)} · ${a.sourceLabel}${a.isDemo ? ' · Démo' : ''}',
                      ),
                      isThreeLine: true,
                    ),
                  ),
                ),
          ],
          SectionTitle(
            'Vos cultures',
            trailing: 'Ajouter',
            onTap: () => _addPlant(context),
          ),
          if (planted.isEmpty)
            EmptyState(
              title: 'Le premier rang est à vous',
              body: 'Ajoutez une plante pour composer votre potager de saison.',
              icon: Icons.eco_outlined,
            )
          else
            ...planted.map((c) {
              final p = demoPlants.firstWhere(
                (x) => x.id == c.plantId,
                orElse: () => demoPlants.first,
              );
              return Card(
                child: ListTile(
                  minTileHeight: 60,
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFFE7EBDD),
                    child: const Icon(Icons.eco, color: PotagerTheme.forest),
                  ),
                  title: Text(p.name),
                  subtitle: Text(
                    'Plantée le ${formatDateFr(c.plantedAt)} · dates indicatives',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PlantDetailScreen(plant: p),
                    ),
                  ),
                ),
              );
            }),
          SectionTitle(
            'À faire bientôt',
            trailing: 'Planifier',
            onTap: () => _addTask(context),
          ),
          if (upcoming.isNotEmpty)
            const Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: Text(
                'Échéances indicatives : adaptez-les à votre météo et à vos cultures.',
                style: TextStyle(color: PotagerTheme.muted),
              ),
            ),
          if (upcoming.isEmpty)
            const EmptyState(
              title: 'Aucune tâche planifiée',
              body: 'Vous pouvez commencer par noter un semis ou une observation.',
              icon: Icons.check_circle_outline,
            )
          else
            ...upcoming.map(
              (t) => Card(
                child: CheckboxListTile(
                  value: t.done,
                  title: Text(t.title),
                  subtitle: Text(relativeDay(t.dueDate)),
                  onChanged: (v) => state.setTaskDone(t.id, v ?? false),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _addTask(BuildContext context) async {
    final title = TextEditingController();
    DateTime date = DateTime.now().add(const Duration(days: 1));
    await showDialog(
      context: context,
      builder: (dialog) => StatefulBuilder(
        builder: (dialog, setD) => AlertDialog(
          title: const Text('Planifier une tâche'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: title,
                decoration: const InputDecoration(labelText: 'À faire'),
              ),
              ListTile(
                title: Text(formatDateFr(date)),
                trailing: const Icon(Icons.calendar_month),
                onTap: () async {
                  final d = await showDatePicker(
                    context: dialog,
                    initialDate: date,
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2100),
                    locale: const Locale('fr'),
                  );
                  if (d != null) setD(() => date = d);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialog),
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (title.text.trim().isEmpty) return;
                final s = context.read<AppState>();
                await s.addTask(
                  s.gardens.first.id,
                  title.text.trim(),
                  TaskKind.custom,
                  date,
                );
                if (dialog.mounted) Navigator.pop(dialog);
              },
              child: const Text('Ajouter'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addPlant(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (c) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'Choisir une plante',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            ...demoPlants.map(
              (p) => ListTile(
                title: Text(p.name),
                subtitle: Text(switch (p.category) {
                  PlantCategory.vegetable => 'Légume',
                  PlantCategory.fruit => 'Fruit',
                  PlantCategory.herb => 'Aromatique',
                  PlantCategory.flower => 'Fleur',
                }),
                onTap: () async {
                  await context.read<AppState>().addCrop(
                    context.read<AppState>().gardens.first.id,
                    p,
                  );
                  if (c.mounted) Navigator.pop(c);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
