import 'package:flutter_test/flutter_test.dart';
import 'package:potager/domain/climate.dart';
import 'package:potager/domain/models.dart';

void main() {
  test('décalages de zones et altitude', () {
    expect(Climate.offset(ClimateZone.oceanic, 300), 0);
    expect(Climate.offset(ClimateZone.continental, 300), 10);
    expect(Climate.offset(ClimateZone.mediterranean, 300), -21);
    expect(Climate.offset(ClimateZone.mountain, 300), 28);
    expect(Climate.offset(ClimateZone.oceanic, 500), 8);
    expect(Climate.offset(ClimateZone.oceanic, 3000), 40);
  });
  test(
    'département méditerranéen reconnu',
    () => expect(Climate.zoneForDepartement('13'), ClimateZone.mediterranean),
  );
}
