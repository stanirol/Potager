import 'package:flutter_test/flutter_test.dart';
import 'package:potager/domain/calendar_service.dart';
import 'package:potager/domain/models.dart';
import 'package:potager/data/demo_catalog.dart';

void main() {
  test('mois décalés traversent la fin d’année', () {
    expect(CalendarService.shiftedMonths([1], -21), contains(12));
  });
  test('plantsForMonth renvoie des plantes dans la période', () {
    expect(
      CalendarService.plantsForMonth(demoPlants, 3, PlantPeriod.sow),
      isNotEmpty,
    );
  });
  test('tâches à venir indicatives excluent celles passées et faites', () {
    final now = DateTime(2026, 5, 2);
    final ts = [
      GardenTask(
        id: 'a',
        gardenId: 'g',
        title: 'A',
        kind: TaskKind.sow,
        dueDate: DateTime(2026, 5, 3),
      ),
      GardenTask(
        id: 'b',
        gardenId: 'g',
        title: 'B',
        kind: TaskKind.sow,
        dueDate: DateTime(2026, 5, 1),
      ),
      GardenTask(
        id: 'c',
        gardenId: 'g',
        title: 'C',
        kind: TaskKind.sow,
        dueDate: DateTime(2026, 5, 4),
        done: true,
      ),
    ];
    expect(CalendarService.upcomingTasks(ts, now: now).map((e) => e.id), ['a']);
  });
}
