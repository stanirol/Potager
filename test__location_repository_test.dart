import 'package:flutter_test/flutter_test.dart';
import 'package:potager/data/location_repository.dart';

void main() {
  test('recherche commune et code postal', () async {
    final repo = DemoLocationRepository();
    expect((await repo.search('Lyon')).first.name, 'Lyon');
    expect((await repo.search('750')).first.name, 'Paris');
  });
}
