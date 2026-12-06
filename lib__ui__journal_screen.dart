import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'package:image_picker/image_picker.dart';

import '../state/app_state.dart';
import '../domain/models.dart';
import '../core/theme.dart';
import '../core/formatters.dart';
import 'widgets.dart';

class JournalScreen extends StatelessWidget {
  const JournalScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>();
    final g = s.gardens.first;
    final entries = s.journal.where((e) => e.gardenId == g.id).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Carnet de jardin'),
        actions: [
          IconButton(
            tooltip: 'Ajouter une note',
            onPressed: () => _add(context),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _add(context),
        icon: const Icon(Icons.edit_note),
        label: const Text('Nouvelle note'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Gardez une trace des semis, des récoltes et de vos observations.',
            style: TextStyle(color: PotagerTheme.muted),
          ),
          const SectionTitle('Vos notes'),
          if (entries.isEmpty)
            const EmptyState(
              title: 'Votre carnet commence ici',
              body: 'Notez une plantation, une tâche, une observation ou une récolte.',
              icon: Icons.menu_book_outlined,
            )
          else
            ...entries.map(
              (e) => Card(
                child: ListTile(
                  leading: kIsWeb && e.photoPath?.startsWith('data:image/') == true
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.memory(
                            base64Decode(e.photoPath!.split(',').last),
                            width: 48,
                            height: 48,
                            fit: BoxFit.cover,
                          ),
                        )
                      : const Icon(
                          Icons.spa_outlined,
                          color: PotagerTheme.forest,
                        ),
                  title: Text(e.title),
                  subtitle: Text(
                    '${formatDateFr(e.date)} · ${e.type}${e.body.isEmpty ? '' : '\n${e.body}'}',
                  ),
                  isThreeLine: true,
                  trailing: e.photoPath == null
                      ? null
                      : const Icon(Icons.photo_outlined),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _add(BuildContext context) async {
    final title = TextEditingController(), body = TextEditingController();
    String type = 'observation';
    DateTime date = DateTime.now();
    String? path;
    final s = context.read<AppState>();
    final garden = s.gardens.first;
    await showDialog(
      context: context,
      builder: (dialog) => StatefulBuilder(
        builder: (dialog, setD) => AlertDialog(
          title: const Text('Nouvelle note'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: title,
                  decoration: const InputDecoration(labelText: 'Titre'),
                ),
                TextField(
                  controller: body,
                  decoration: const InputDecoration(labelText: 'Détails'),
                  maxLines: 3,
                ),
                DropdownButtonFormField<String>(
                  value: type,
                  decoration: const InputDecoration(labelText: 'Type'),
                  items: const ['plantation', 'tâche', 'observation', 'récolte']
                      .map((x) => DropdownMenuItem(value: x, child: Text(x)))
                      .toList(),
                  onChanged: (v) => setD(() => type = v ?? type),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(formatDateFr(date)),
                  trailing: const Icon(Icons.calendar_month),
                  onTap: () async {
                    final d = await showDatePicker(
                      context: dialog,
                      initialDate: date,
                      firstDate: DateTime(2010),
                      lastDate: DateTime(2100),
                      locale: const Locale('fr'),
                    );
                    if (d != null) setD(() => date = d);
                  },
                ),
                TextButton.icon(
                  onPressed: () async {
                    final consent = await showDialog<bool>(
                      context: dialog,
                      builder: (c) => AlertDialog(
                        title: const Text('Ajouter une photo'),
                        content: const Text(
                          'La photo choisie est conservée dans l’application, sur votre appareil. Son ajout est facultatif.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(c, false),
                            child: const Text('Annuler'),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(c, true),
                            child: const Text('Continuer'),
                          ),
                        ],
                      ),
                    );
                    if (consent != true) return;
                    await context.read<AppState>().updateSettings(
                      context.read<AppState>().settings.copyWith(
                        photoConsent: true,
                      ),
                    );
                    final picked = await ImagePicker().pickImage(
                      source: ImageSource.gallery,
                      imageQuality: 75,
                    );
                    if (picked != null) {
                      final selectedPhoto = kIsWeb
                          ? 'data:image/jpeg;base64,${base64Encode(await picked.readAsBytes())}'
                          : picked.path;
                      setD(() => path = selectedPhoto);
                    }
                  },
                  icon: const Icon(Icons.photo_camera_outlined),
                  label: Text(
                    path == null
                        ? 'Ajouter une photo (facultatif)'
                        : 'Photo ajoutée',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialog),
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (title.text.trim().isEmpty) return;
                await s.addJournal(
                  JournalEntry(
                    id: const Uuid().v4(),
                    gardenId: garden.id,
                    title: title.text.trim(),
                    body: body.text.trim(),
                    date: date,
                    type: type,
                    photoPath: path,
                  ),
                );
                if (dialog.mounted) Navigator.pop(dialog);
              },
              child: const Text('Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }
}
