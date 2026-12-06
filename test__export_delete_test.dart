import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:potager/data/local_store.dart';
import 'package:potager/state/app_state.dart';

void main() {
  test('exporte JSON et suppression efface les données', () async {
    SharedPreferences.setMockInitialValues({'potager_mvp_data_v1': '{"x":1}'});
    final prefs = await SharedPreferences.getInstance();
    final store = LocalStore(prefs);
    expect(store.exportJson(), contains('"x":1'));
    final state = AppState(store);
    await state.deleteAllData();
    expect(store.exportJson(), '{}');
  });
}
