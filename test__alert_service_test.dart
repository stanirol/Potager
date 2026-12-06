import 'package:flutter_test/flutter_test.dart';
import 'package:potager/domain/alert_service.dart';
import 'package:potager/domain/models.dart';
import 'package:potager/data/demo_catalog.dart';

void main() {
  test('alerte gel générée une seule fois par type et jour', () {
    final now = DateTime(2026, 1, 1);
    final snap = WeatherSnapshot(
      days: [DailyForecast(date: now, minTemp: -5, maxTemp: 4)],
      updatedAt: now,
    );
    final plant = demoPlants.firstWhere((p) => p.id == 'tomate');
    final result = AlertService.buildAlerts(snap, [plant]);
    expect(result.where((a) => a.kind == 'frost'), hasLength(1));
    expect(
      AlertService.buildAlerts(
        snap,
        [plant],
        alreadySent: {'frost-2026-01-01'},
      ),
      isEmpty,
    );
    expect(result.first.isDemo, isTrue);
  });
}
