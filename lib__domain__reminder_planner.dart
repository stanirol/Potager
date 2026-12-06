import 'models.dart';

class PlannedReminder {
  final DateTime at;
  final List<GardenTask> tasks;
  const PlannedReminder(this.at, this.tasks);
}

class ReminderPlanner {
  static List<PlannedReminder> plan(
    List<GardenTask> tasks, {
    required DateTime now,
    int hour = 18,
    int daysAhead = 2,
    int maxPerDay = 3,
  }) {
    final groups = <String, List<GardenTask>>{};
    for (final t in tasks) {
      if (t.done) continue;
      final targetDate = DateTime(
        t.dueDate.year,
        t.dueDate.month,
        t.dueDate.day,
      ).subtract(Duration(days: daysAhead));
      final target = DateTime(
        targetDate.year,
        targetDate.month,
        targetDate.day,
        hour,
      );
      if (!target.isAfter(now)) continue;
      final key = '${target.year}-${target.month}-${target.day}';
      (groups[key] ??= []).add(t);
    }
    final result = <PlannedReminder>[];
    final cap = maxPerDay.clamp(1, 100).toInt();
    for (final entry in groups.entries) {
      final dates = entry.key.split('-').map(int.parse).toList();
      final at = DateTime(dates[0], dates[1], dates[2], hour);
      final items = entry.value;
      final count = items.length < cap ? items.length : cap;
      final buckets = List.generate(count, (_) => <GardenTask>[]);
      for (var i = 0; i < items.length; i++) {
        buckets[i % count].add(items[i]);
      }
      for (final bucket in buckets) {
        result.add(PlannedReminder(at, List.unmodifiable(bucket)));
      }
    }
    return result..sort((a, b) => a.at.compareTo(b.at));
  }
}
