import '../domain/models.dart';

abstract interface class WeatherProvider {
  Future<WeatherSnapshot> forecast(Commune commune, {DateTime? now});
}

class DemoWeatherProvider implements WeatherProvider {
  @override
  Future<WeatherSnapshot> forecast(Commune commune, {DateTime? now}) async {
    final today = now ?? DateTime.now();
    final seed = commune.postalCode.codeUnits.fold<int>(0, (a, b) => a + b);
    final days = List.generate(
      3,
      (i) => DailyForecast(
        date: DateTime(today.year, today.month, today.day + i),
        minTemp: ((seed + i * 3) % 9 - 2).toDouble(),
        maxTemp: (20 + (seed + i * 7) % 13).toDouble(),
      ),
    );
    return WeatherSnapshot(
      days: days,
      updatedAt: DateTime.now(),
      isDemo: true,
      sourceLabel: 'Données de démonstration',
    );
  }
}
