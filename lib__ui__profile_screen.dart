import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../state/app_state.dart';
import '../domain/models.dart';
import '../core/theme.dart';
import '../data/demo_communes.dart';
import 'widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Votre espace')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            s.userName.isEmpty ? 'Jardinier·ère' : s.userName,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SectionTitle('Mes jardins'),
          OutlinedButton.icon(
            onPressed: () => _addGarden(context),
            icon: const Icon(Icons.add),
            label: const Text('Ajouter un jardin'),
          ),
          ...s.gardens.map(
            (g) => Card(
              child: ListTile(
                leading: const Icon(Icons.yard, color: PotagerTheme.forest),
                title: Text(g.name),
                subtitle: Text('${g.commune.name} · ${g.commune.postalCode}'),
                trailing: IconButton(
                  tooltip: 'Supprimer le jardin',
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => _removeGarden(context, g.id),
                ),
              ),
            ),
          ),
          const SectionTitle('Rappels et alertes'),
          SwitchListTile(
            title: const Text('Rappels de tâches'),
            subtitle: const Text(
              'Planification locale à connecter dans cette version',
            ),
            value: s.settings.reminders,
            onChanged: (v) =>
                s.updateSettings(s.settings.copyWith(reminders: v)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Expanded(child: Text('Heure du rappel')),
                DropdownButton<int>(
                  value: s.settings.reminderHour,
                  items: List.generate(
                    24,
                    (i) => DropdownMenuItem(
                      value: i,
                      child: Text('${i.toString().padLeft(2, '0')} h'),
                    ),
                  ),
                  onChanged: (v) =>
                      s.updateSettings(s.settings.copyWith(reminderHour: v)),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Expanded(child: Text('Jours avant la tâche')),
                DropdownButton<int>(
                  value: s.settings.daysAhead,
                  items: List.generate(
                    8,
                    (i) => DropdownMenuItem(value: i, child: Text('$i j')),
                  ),
                  onChanged: (v) =>
                      s.updateSettings(s.settings.copyWith(daysAhead: v)),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Expanded(child: Text('Maximum de rappels par jour')),
                DropdownButton<int>(
                  value: s.settings.maxNotificationsPerDay,
                  items: List.generate(5, (i) => i + 1)
                      .map((i) => DropdownMenuItem(value: i, child: Text('$i')))
                      .toList(),
                  onChanged: (v) => s.updateSettings(
                    s.settings.copyWith(maxNotificationsPerDay: v),
                  ),
                ),
              ],
            ),
          ),
          SwitchListTile(
            title: const Text('Alerte gel'),
            value: s.settings.frostAlerts,
            onChanged: (v) =>
                s.updateSettings(s.settings.copyWith(frostAlerts: v)),
          ),
          SwitchListTile(
            title: const Text('Alerte chaleur'),
            value: s.settings.heatAlerts,
            onChanged: (v) =>
                s.updateSettings(s.settings.copyWith(heatAlerts: v)),
          ),
          const SectionTitle('Confidentialité'),
          SwitchListTile(
            title: const Text('Autoriser l’ajout facultatif de photos'),
            subtitle: const Text('Les photos restent sur votre appareil.'),
            value: s.settings.photoConsent,
            onChanged: (v) =>
                s.updateSettings(s.settings.copyWith(photoConsent: v)),
          ),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'La commune sert à adapter les repères. La localisation GPS n’est pas utilisée dans cette démo. Les photos restent sur votre appareil et leur ajout est facultatif. Aucune vente de données.',
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.ios_share),
            title: const Text('Exporter mes données'),
            subtitle: const Text('Créer un export JSON'),
            onTap: () => _export(context),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => _deleteAll(context),
            icon: const Icon(Icons.delete_forever_outlined),
            label: const Text('Supprimer le compte et les données'),
            style: OutlinedButton.styleFrom(
              foregroundColor: PotagerTheme.terracotta,
              minimumSize: const Size(48, 52),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Cette version fonctionne localement. Authentification, synchronisation et notifications sont à connecter.',
            style: TextStyle(color: PotagerTheme.muted),
          ),
        ],
      ),
    );
  }

  Future<void> _addGarden(BuildContext context) async {
    final name = TextEditingController(text: 'Mon jardin');
    Commune commune = demoCommunes.first;
    await showDialog(
      context: context,
      builder: (dialog) => StatefulBuilder(
        builder: (dialog, setD) => AlertDialog(
          title: const Text('Ajouter un jardin'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: name,
                decoration: const InputDecoration(labelText: 'Nom du jardin'),
              ),
              DropdownButtonFormField<Commune>(
                value: commune,
                decoration: const InputDecoration(labelText: 'Commune'),
                items: demoCommunes
                    .map(
                      (c) => DropdownMenuItem(
                        value: c,
                        child: Text('${c.name} · ${c.postalCode}'),
                      ),
                    )
                    .toList(),
                onChanged: (v) => setD(() => commune = v ?? commune),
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
                final state = context.read<AppState>();
                final garden = Garden(
                  id: const Uuid().v4(),
                  name: name.text.trim().isEmpty
                      ? 'Mon jardin'
                      : name.text.trim(),
                  commune: commune,
                );
                await state.addGarden(garden);
                if (dialog.mounted) Navigator.pop(dialog);
              },
              child: const Text('Créer'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _export(BuildContext context) async {
    final data = context.read<AppState>().exportJson();
    try {
      final bytes = Uint8List.fromList(utf8.encode(data));
      await Share.shareXFiles([
        XFile.fromData(
          bytes,
          mimeType: 'application/json',
          name: 'potager-export.json',
        ),
      ], text: 'Export de mes données Potager');
    } catch (_) {
      if (context.mounted)
        showDialog(
          context: context,
          builder: (c) => AlertDialog(
            title: const Text('Export JSON'),
            content: SelectableText(data),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(c),
                child: const Text('Fermer'),
              ),
            ],
          ),
        );
    }
  }

  Future<void> _deleteAll(BuildContext context) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Tout supprimer ?'),
        content: const Text(
          'Cette action efface localement jardins, cultures, tâches, journal et réglages. Elle est irréversible.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
    if (yes == true && context.mounted)
      await context.read<AppState>().deleteAllData();
  }

  Future<void> _removeGarden(BuildContext context, String id) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Supprimer ce jardin ?'),
        content: const Text(
          'Ses cultures, tâches et notes seront aussi supprimées.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
    if (yes == true && context.mounted)
      await context.read<AppState>().removeGarden(id);
  }
}
