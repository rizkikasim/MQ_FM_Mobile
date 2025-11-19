import 'package:shared_preferences/shared_preferences.dart';

/// 🧩 Setter Methods
Future<void> addStringToPreference({
  required String key,
  required String value,
}) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(key, value);
}

Future<void> addIntToPreference({
  required String key,
  required int value,
}) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt(key, value);
}

Future<void> addDoubleToPreference({
  required String key,
  required double value,
}) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setDouble(key, value);
}

Future<void> addBoolToPreference({
  required String key,
  bool? value,
}) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool(key, value ?? false);
}

Future<void> addStringListToPreference({
  required String key,
  required List<String> value,
}) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setStringList(key, value);
}

/// 🧠 Getter Methods
Future<String?> getStringValuesPreference({required String key}) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString(key);
}

Future<bool?> getBoolValuesPreference({required String key}) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getBool(key);
}

Future<int> getIntValuesPreference({required String key}) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getInt(key) ?? 0;
}

Future<double?> getDoubleValuesPreference({required String key}) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getDouble(key);
}

Future<List<String>> getStringListValuesPreference({
  required String key,
}) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getStringList(key) ?? [];
}

/// 🧹 Remove / Clear
Future<void> removeValuesPreference({required String key}) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove(key);
}

Future<void> removeAllValuesPreference() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.clear();
}

/// 🔄 Reload (refresh from disk)
Future<void> reloadPreference() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.reload();
}

/// ✅ Consistent naming (for simple get/remove)
Future<String?> getStringFromPreference({required String key}) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString(key);
}

Future<void> removePreference({required String key}) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove(key);
}

/// 💾 Save String (consisten dengan naming lu)
Future<void> saveStringPreference({
  required String key,
  required String value,
}) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(key, value);
}

/// 🧹 Clear ALL preferences (dipakai saat logout)
Future<void> clearPreferences() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.clear();
}
