import 'models.dart';

class Climate {
  static int offset(ClimateZone zone, int altitude) {
    final base = switch (zone) {
      ClimateZone.oceanic => 0,
      ClimateZone.continental => 10,
      ClimateZone.mediterranean => -21,
      ClimateZone.mountain => 28,
    };
    return base +
        (((altitude - 300).clamp(0, 10000) / 100).ceil() * 4)
            .clamp(0, 40)
            .toInt();
  }

  static ClimateZone zoneForDepartement(String d) {
    final n = int.tryParse(d.replaceAll('A', '').replaceAll('B', ''));
    if (n == null) return ClimateZone.oceanic;
    if ([13, 30, 34, 83, 84, 11, 66].contains(n) ||
        d.toUpperCase() == '2A' ||
        d.toUpperCase() == '2B')
      return ClimateZone.mediterranean;
    if ([
      67,
      68,
      54,
      55,
      57,
      88,
      25,
      39,
      21,
      71,
      10,
      51,
      52,
      8,
      89,
      90,
    ].contains(n))
      return ClimateZone.continental;
    if ([5, 38, 73, 74, 63, 15, 43, 12, 48, 65, 64, 9, 66].contains(n))
      return ClimateZone.mountain;
    return ClimateZone.oceanic;
  }
}
