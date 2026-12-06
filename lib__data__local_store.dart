import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class LocalStore {
  static const _key = 'potager_mvp_data_v1';
  final SharedPreferences prefs;
  LocalStore(this.prefs);
  Map<String, dynamic> read() =>
      jsonDecode(prefs.getString(_key) ?? '{}') as Map<String, dynamic>;
  Future<void> write(Map<String, dynamic> data) =>
      prefs.setString(_key, jsonEncode(data));
  String exportJson() => jsonEncode(read());
  Future<void> deleteAll() => prefs.remove(_key);
}
