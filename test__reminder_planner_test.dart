import 'package:flutter_test/flutter_test.dart';
import 'package:potager/domain/reminder_planner.dart';
import 'package:potager/domain/models.dart';

void main() {
  test(
    'regroupe les rappels, plafonne les éléments par rappel et évite le passé',
    () {
      final now = DateTime(2026, 5, 1, 8);
      final tasks = List.generate(
        5,
        (i) => GardenTask(
          id: '$i',
          gardenId: 'g',
          title: 'T$i',
          kind: TaskKind.sow,
          dueDate: DateTime(2026, 5, 5),
        ),
      );
      final plan = ReminderPlanner.plan(
        tasks,
        now: now,
        hour: 18,
        daysAhead: 2,
        maxPerDay: 2,
      );
      expect(plan.length, 2);
      expect(plan.every((x) => x.at.isAfter(now)), isTrue);
      expect(plan.map((x) => x.tasks.length).reduce((a, b) => a + b), 5);
      expect(plan.every((x) => x.tasks.length <= 3), isTrue);
    },
  );
}
