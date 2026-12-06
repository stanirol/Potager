import 'package:intl/intl.dart';

String formatDateFr(DateTime date) =>
    DateFormat('EEEE d MMMM', 'fr_FR').format(date);
String relativeDay(DateTime date, {DateTime? now}) {
  final today = now ?? DateTime.now();
  final a = DateTime(today.year, today.month, today.day),
      b = DateTime(date.year, date.month, date.day);
  final n = b.difference(a).inDays;
  if (n == 0) return "Aujourd’hui";
  if (n == 1) return 'Demain';
  if (n == -1) return 'Hier';
  if (n > 1 && n < 7) return 'Dans $n jours';
  return formatDateFr(date);
}
