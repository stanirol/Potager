import 'package:flutter_test/flutter_test.dart';
import 'package:potager/data/demo_advices.dart';

void main() {
  test('conseils sans recommandations de produits interdits et niveaux initiaux par thème', () {
    final forbidden = RegExp(
      r'\b(pesticide|insecticide|fongicide|herbicide|glyphosate|chimique)\b',
      caseSensitive: false,
    );
    expect(
      demoAdvices.where((a) => forbidden.hasMatch('${a.title} ${a.body}')),
      isEmpty,
    );
    for (final theme in demoAdvices.map((a) => a.theme).toSet()) {
      expect(
        demoAdvices.any((a) => a.theme == theme && a.approachLevel == 1),
        isTrue,
        reason: theme,
      );
    }
  });
}
