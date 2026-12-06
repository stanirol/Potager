import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme.dart';
import '../data/location_repository.dart';
import '../domain/models.dart';
import '../state/app_state.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final name = TextEditingController();
  final garden = TextEditingController(text: 'Mon potager');
  final query = TextEditingController();
  final repo = DemoLocationRepository();
  Commune? selected;
  List<Commune> results = [];

  Future<void> search(String value) async {
    final found = await repo.search(value);
    if (mounted) setState(() => results = found);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFFDCE8D8),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Icon(
                  Icons.grass,
                  size: 44,
                  color: PotagerTheme.forest,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Un jardin vivant,\nà votre rythme.',
                style: Theme.of(context).textTheme.headlineLarge
                    ?.copyWith(fontWeight: FontWeight.bold, height: 1.1),
              ),
              const SizedBox(height: 12),
              const Text(
                'Des repères saisonniers pour cultiver votre potager bio. Les dates sont indicatives et varient selon votre météo et votre jardin.',
              ),
              const SizedBox(height: 26),
              TextField(
                controller: name,
                decoration: const InputDecoration(
                  labelText: 'Comment vous appeler ?',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: garden,
                decoration: const InputDecoration(
                  labelText: 'Nom de votre jardin',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: query,
                onChanged: search,
                decoration: const InputDecoration(
                  labelText: 'Commune ou code postal',
                  prefixIcon: Icon(Icons.place_outlined),
                ),
              ),
              ...results.map(
                (c) => ListTile(
                  minTileHeight: 48,
                  title: Text('${c.name} (${c.postalCode})'),
                  trailing: selected == c ? const Icon(Icons.check) : null,
                  onTap: () => setState(() => selected = c),
                ),
              ),
              if (selected != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    'Localisation du jardin : ${selected!.name}. Elle sert uniquement à adapter les repères saisonniers.',
                    style: const TextStyle(color: PotagerTheme.muted),
                  ),
                ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: selected == null
                      ? null
                      : () async {
                          await context.read<AppState>().createGarden(
                            garden.text.trim().isEmpty
                                ? 'Mon jardin'
                                : garden.text.trim(),
                            selected!,
                            user: name.text.trim(),
                          );
                        },
                  child: const Text('Créer mon jardin'),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: TextButton(
                  onPressed: () => showDialog<void>(
                    context: context,
                    builder: (c) => AlertDialog(
                      title: const Text('Localisation facultative'),
                      content: const Text(
                        'La géolocalisation n’est pas demandée automatiquement. Vous pouvez rechercher et choisir une commune ; aucune donnée n’est envoyée par cette version de démonstration.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(c),
                          child: const Text('Compris'),
                        ),
                      ],
                    ),
                  ),
                  child: const Text('Pourquoi ma commune ?'),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
