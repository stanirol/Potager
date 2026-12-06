import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../domain/models.dart';
import '../data/local_store.dart';
import '../data/demo_catalog.dart';
import '../data/demo_advices.dart';
import '../data/weather_provider.dart';
import '../domain/alert_service.dart';

class AppState extends ChangeNotifier {
  final LocalStore store;
  final _uuid = const Uuid();
  String userName = '';
  final List<Garden> gardens = [];
  final Map<String, List<GardenCrop>> crops = {};
  final List<GardenTask> tasks = [];
  final List<JournalEntry> journal = [];
  UserSettings settings = const UserSettings();
  List<WeatherAlert> alerts = [];
  AppState(this.store) {
    _load();
  }
  bool get onboarded => gardens.isNotEmpty;
  void _load() {
    final j = store.read();
    userName = j['userName'] ?? '';
    for (final x in (j['gardens'] as List? ?? [])) {
      final g = Garden.fromJson(Map<String, dynamic>.from(x));
      gardens.add(g);
      crops[g.id] = ((j['crops'] as Map? ?? {})[g.id] as List? ?? [])
          .map((e) => GardenCrop.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }
    tasks.addAll(
      ((j['tasks'] as List?) ?? []).map(
        (e) => GardenTask.fromJson(Map<String, dynamic>.from(e)),
      ),
    );
    journal.addAll(
      ((j['journal'] as List?) ?? []).map(
        (e) => JournalEntry.fromJson(Map<String, dynamic>.from(e)),
      ),
    );
    if (j['settings'] != null)
      settings = UserSettings.fromJson(
        Map<String, dynamic>.from(j['settings']),
      );
  }

  Future<void> _save() async => store.write({
    'userName': userName,
    'gardens': gardens.map((g) => g.toJson()).toList(),
    'crops': crops.map(
      (k, v) => MapEntry(k, v.map((c) => c.toJson()).toList()),
    ),
    'tasks': tasks.map((t) => t.toJson()).toList(),
    'journal': journal.map((e) => e.toJson()).toList(),
    'settings': settings.toJson(),
  });
  Future<void> createGarden(
    String name,
    Commune commune, {
    String user = '',
  }) async {
    userName = user;
    final g = Garden(id: _uuid.v4(), name: name, commune: commune);
    gardens.add(g);
    crops[g.id] = [];
    await _save();
    notifyListeners();
  }

  Future<void> addGarden(Garden garden) async {
    gardens.add(garden);
    crops[garden.id] = [];
    await _save();
    notifyListeners();
  }

  Future<void> updateGarden(Garden updated) async {
    final i = gardens.indexWhere((g) => g.id == updated.id);
    if (i >= 0) gardens[i] = updated;
    await _save();
    notifyListeners();
  }

  Future<void> removeGarden(String id) async {
    gardens.removeWhere((g) => g.id == id);
    crops.remove(id);
    tasks.removeWhere((t) => t.gardenId == id);
    journal.removeWhere((e) => e.gardenId == id);
    await _save();
    notifyListeners();
  }

  Future<void> addCrop(String gardenId, Plant p) async {
    (crops[gardenId] ??= []).add(
      GardenCrop(id: _uuid.v4(), plantId: p.id, plantedAt: DateTime.now()),
    );
    await _save();
    notifyListeners();
  }

  Future<void> removeCrop(String gardenId, String cropId) async {
    crops[gardenId]?.removeWhere((c) => c.id == cropId);
    await _save();
    notifyListeners();
  }

  Future<void> addTask(
    String gardenId,
    String title,
    TaskKind kind,
    DateTime date, {
    String? plantId,
  }) async {
    tasks.add(
      GardenTask(
        id: _uuid.v4(),
        gardenId: gardenId,
        title: title,
        kind: kind,
        dueDate: date,
        plantId: plantId,
      ),
    );
    await _save();
    notifyListeners();
  }

  Future<void> setTaskDone(String id, bool done) async {
    final i = tasks.indexWhere((t) => t.id == id);
    if (i >= 0) {
      final t = tasks[i];
      tasks[i] = GardenTask(
        id: t.id,
        gardenId: t.gardenId,
        title: t.title,
        kind: t.kind,
        dueDate: t.dueDate,
        plantId: t.plantId,
        done: done,
      );
    }
    await _save();
    notifyListeners();
  }

  Future<void> addJournal(JournalEntry entry) async {
    journal.add(entry);
    await _save();
    notifyListeners();
  }

  Future<void> updateSettings(UserSettings value) async {
    settings = value;
    await _save();
    notifyListeners();
  }

  Future<void> refreshAlerts(WeatherProvider weather) async {
    if (gardens.isEmpty) return;
    final snapshot = await weather.forecast(gardens.first.commune);
    final planted = (crops[gardens.first.id] ?? [])
        .map(
          (c) => demoPlants.firstWhere(
            (p) => p.id == c.plantId,
            orElse: () => demoPlants.first,
          ),
        )
        .toList();
    alerts = AlertService.buildAlerts(
      snapshot,
      planted,
      frostEnabled: settings.frostAlerts,
      heatEnabled: settings.heatAlerts,
    );
    notifyListeners();
  }

  String exportJson() => store.exportJson();
  Future<void> deleteAllData() async {
    await store.deleteAll();
    userName = '';
    gardens.clear();
    crops.clear();
    tasks.clear();
    journal.clear();
    alerts.clear();
    settings = const UserSettings();
    notifyListeners();
  }

  List<Advice> get advices => demoAdvices;
}
