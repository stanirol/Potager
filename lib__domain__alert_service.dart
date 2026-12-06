import 'models.dart';

class AlertService {
  static List<WeatherAlert> buildAlerts(
    WeatherSnapshot weather,
    List<Plant> plants, {
    Set<String> alreadySent = const {},
    bool frostEnabled = true,
    bool heatEnabled = true,
  }) {
    final out = <WeatherAlert>[];
    for (final day in weather.days.take(3)) {
      for (final type in ['frost', 'heat']) {
        if ((type == 'frost' && !frostEnabled) ||
            (type == 'heat' && !heatEnabled))
          continue;
        final affected = plants
            .where(
              (p) => type == 'frost'
                  ? (p.frostSensitive && day.minTemp <= p.frostThreshold)
                  : day.maxTemp >= p.heatThreshold,
            )
            .toList();
        if (affected.isEmpty) continue;
        final key = '$type-${day.date.toIso8601String().substring(0, 10)}';
        if (alreadySent.contains(key)) continue;
        final names = affected.map((p) => p.name).toSet().toList();
        out.add(
          WeatherAlert(
            kind: type,
            message: type == 'frost'
                ? 'Risque de gel annoncé'
                : 'Épisode chaud possible',
            explanation: type == 'frost'
                ? 'Prévision indicative : protégez les cultures sensibles si nécessaire. Vérifiez les conditions locales.'
                : 'Prévision indicative : surveillez l’humidité du sol et adaptez l’arrosage. Vérifiez les conditions locales.',
            date: day.date,
            updatedAt: weather.updatedAt,
            plantNames: names,
            isDemo: weather.isDemo,
            sourceLabel: weather.sourceLabel,
          ),
        );
      }
    }
    return out;
  }
}
