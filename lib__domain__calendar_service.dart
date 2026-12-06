import 'models.dart';

class CalendarService {
  static List<int> shiftedMonths(List<int> months, int days) {
    final out = <int>{};
    for (final month in months) {
      final date = DateTime.utc(2024, month, 15).add(Duration(days: days));
      out.add(date.month);
    }
    return out.toList()..sort();
  }

  static List<Plant> plantsForMonth(
    List<Plant> plants,
    int month,
    PlantPeriod period, {
    int shiftDays = 0,
  }) => plants
      .where((p) => shiftedMonths(p.months(period), shiftDays).contains(month))
      .toList();
  static List<GardenTask> upcomingTasks(
    List<GardenTask> tasks, {
    DateTime? now,
    int limit = 8,
  }) {
    final today = now ?? DateTime.now();
    final floor = DateTime(today.year, today.month, today.day);
    return tasks.where((t) => !t.done && !t.dueDate.isBefore(floor)).toList()
      ..sort((a, b) => a.dueDate.compareTo(b.dueDate))
      ..truncate(limit);
  }
}

extension<T> on List<T> {
  void truncate(int limit) {
    if (length > limit && limit >= 0) removeRange(limit, length);
  }
}
