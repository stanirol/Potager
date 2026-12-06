enum PlantPeriod { sow, plant, maintain, harvest }

enum TaskKind { sow, plant, water, maintain, harvest, custom }

enum PlantCategory { vegetable, fruit, herb, flower }

enum ClimateZone { oceanic, continental, mediterranean, mountain }

class Commune {
  final String name, postalCode, departement;
  final double latitude, longitude;
  final int altitude;
  const Commune({
    required this.name,
    required this.postalCode,
    required this.departement,
    required this.latitude,
    required this.longitude,
    this.altitude = 0,
  });
  Map<String, dynamic> toJson() => {
    'name': name,
    'postalCode': postalCode,
    'departement': departement,
    'latitude': latitude,
    'longitude': longitude,
    'altitude': altitude,
  };
  factory Commune.fromJson(Map<String, dynamic> j) => Commune(
    name: j['name'] ?? '',
    postalCode: j['postalCode'] ?? '',
    departement: j['departement'] ?? '',
    latitude: (j['latitude'] as num?)?.toDouble() ?? 0,
    longitude: (j['longitude'] as num?)?.toDouble() ?? 0,
    altitude: (j['altitude'] as num?)?.toInt() ?? 0,
  );
}

class Plant {
  final String id, name, description;
  final PlantCategory category;
  final Map<PlantPeriod, List<int>> periods;
  final bool frostSensitive;
  final int frostThreshold, heatThreshold;
  const Plant({
    required this.id,
    required this.name,
    required this.category,
    this.description = '',
    this.periods = const {},
    this.frostSensitive = false,
    this.frostThreshold = 0,
    this.heatThreshold = 32,
  });
  List<int> months(PlantPeriod p) => periods[p] ?? const [];
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'category': category.name,
    'description': description,
    'periods': periods.map((k, v) => MapEntry(k.name, v)),
    'frostSensitive': frostSensitive,
    'frostThreshold': frostThreshold,
    'heatThreshold': heatThreshold,
  };
}

class Garden {
  final String id, name;
  final Commune commune;
  const Garden({required this.id, required this.name, required this.commune});
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'commune': commune.toJson(),
  };
  factory Garden.fromJson(Map<String, dynamic> j) => Garden(
    id: j['id'],
    name: j['name'],
    commune: Commune.fromJson(Map<String, dynamic>.from(j['commune'])),
  );
}

class GardenCrop {
  final String id, plantId;
  final DateTime plantedAt;
  final int quantity;
  final String notes;
  const GardenCrop({
    required this.id,
    required this.plantId,
    required this.plantedAt,
    this.quantity = 1,
    this.notes = '',
  });
  Map<String, dynamic> toJson() => {
    'id': id,
    'plantId': plantId,
    'plantedAt': plantedAt.toIso8601String(),
    'quantity': quantity,
    'notes': notes,
  };
  factory GardenCrop.fromJson(Map<String, dynamic> j) => GardenCrop(
    id: j['id'],
    plantId: j['plantId'],
    plantedAt: DateTime.parse(j['plantedAt']),
    quantity: j['quantity'] ?? 1,
    notes: j['notes'] ?? '',
  );
}

class GardenTask {
  final String id, gardenId, title;
  final TaskKind kind;
  final DateTime dueDate;
  final String? plantId;
  final bool done;
  const GardenTask({
    required this.id,
    required this.gardenId,
    required this.title,
    required this.kind,
    required this.dueDate,
    this.plantId,
    this.done = false,
  });
  Map<String, dynamic> toJson() => {
    'id': id,
    'gardenId': gardenId,
    'title': title,
    'kind': kind.name,
    'dueDate': dueDate.toIso8601String(),
    'plantId': plantId,
    'done': done,
  };
  factory GardenTask.fromJson(Map<String, dynamic> j) => GardenTask(
    id: j['id'],
    gardenId: j['gardenId'],
    title: j['title'],
    kind: TaskKind.values.firstWhere(
      (e) => e.name == j['kind'],
      orElse: () => TaskKind.custom,
    ),
    dueDate: DateTime.parse(j['dueDate']),
    plantId: j['plantId'],
    done: j['done'] ?? false,
  );
}

class JournalEntry {
  final String id, gardenId, title, body;
  final DateTime date;
  final String type;
  final String? photoPath;
  const JournalEntry({
    required this.id,
    required this.gardenId,
    required this.title,
    required this.body,
    required this.date,
    this.type = 'observation',
    this.photoPath,
  });
  Map<String, dynamic> toJson() => {
    'id': id,
    'gardenId': gardenId,
    'title': title,
    'body': body,
    'date': date.toIso8601String(),
    'type': type,
    'photoPath': photoPath,
  };
  factory JournalEntry.fromJson(Map<String, dynamic> j) => JournalEntry(
    id: j['id'],
    gardenId: j['gardenId'],
    title: j['title'],
    body: j['body'] ?? '',
    date: DateTime.parse(j['date']),
    type: j['type'] ?? 'observation',
    photoPath: j['photoPath'],
  );
}

class Advice {
  final String id, title, body, theme;
  final int approachLevel;
  final bool needsExpertCheck;
  final double confidence;
  const Advice({
    required this.id,
    required this.title,
    required this.body,
    required this.theme,
    required this.approachLevel,
    this.needsExpertCheck = false,
    this.confidence = .8,
  });
}

class WeatherAlert {
  final String kind, message, explanation, sourceLabel;
  final DateTime date, updatedAt;
  final List<String> plantNames;
  final bool isDemo;
  const WeatherAlert({
    required this.kind,
    required this.message,
    required this.explanation,
    required this.date,
    required this.updatedAt,
    required this.plantNames,
    this.isDemo = true,
    this.sourceLabel = 'Données de démonstration',
  });
}

class DailyForecast {
  final DateTime date;
  final double minTemp, maxTemp;
  const DailyForecast({
    required this.date,
    required this.minTemp,
    required this.maxTemp,
  });
}

class WeatherSnapshot {
  final List<DailyForecast> days;
  final DateTime updatedAt;
  final bool isDemo;
  final String sourceLabel;
  const WeatherSnapshot({
    required this.days,
    required this.updatedAt,
    this.isDemo = true,
    this.sourceLabel = 'Données de démonstration',
  });
}

class UserSettings {
  final bool reminders, frostAlerts, heatAlerts, locationConsent, photoConsent;
  final int reminderHour, daysAhead, maxNotificationsPerDay;
  const UserSettings({
    this.reminders = true,
    this.frostAlerts = true,
    this.heatAlerts = true,
    this.locationConsent = false,
    this.photoConsent = false,
    this.reminderHour = 18,
    this.daysAhead = 2,
    this.maxNotificationsPerDay = 3,
  });
  UserSettings copyWith({
    bool? reminders,
    bool? frostAlerts,
    bool? heatAlerts,
    bool? locationConsent,
    bool? photoConsent,
    int? reminderHour,
    int? daysAhead,
    int? maxNotificationsPerDay,
  }) => UserSettings(
    reminders: reminders ?? this.reminders,
    frostAlerts: frostAlerts ?? this.frostAlerts,
    heatAlerts: heatAlerts ?? this.heatAlerts,
    locationConsent: locationConsent ?? this.locationConsent,
    photoConsent: photoConsent ?? this.photoConsent,
    reminderHour: reminderHour ?? this.reminderHour,
    daysAhead: daysAhead ?? this.daysAhead,
    maxNotificationsPerDay:
        maxNotificationsPerDay ?? this.maxNotificationsPerDay,
  );
  Map<String, dynamic> toJson() => {
    'reminders': reminders,
    'frostAlerts': frostAlerts,
    'heatAlerts': heatAlerts,
    'locationConsent': locationConsent,
    'photoConsent': photoConsent,
    'reminderHour': reminderHour,
    'daysAhead': daysAhead,
    'maxNotificationsPerDay': maxNotificationsPerDay,
  };
  factory UserSettings.fromJson(Map<String, dynamic> j) => UserSettings(
    reminders: j['reminders'] ?? true,
    frostAlerts: j['frostAlerts'] ?? true,
    heatAlerts: j['heatAlerts'] ?? true,
    locationConsent: j['locationConsent'] ?? false,
    photoConsent: j['photoConsent'] ?? false,
    reminderHour: j['reminderHour'] ?? 18,
    daysAhead: j['daysAhead'] ?? 2,
    maxNotificationsPerDay: j['maxNotificationsPerDay'] ?? 3,
  );
}
