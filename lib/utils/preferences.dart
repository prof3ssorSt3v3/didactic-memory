import 'package:shared_preferences/shared_preferences.dart';

final String key = 'favquote';

Future<int> getFav() async {
  final asyncPrefs = SharedPreferencesAsync();
  //final prefs = await SharedPreferences.getInstance();
  int fav = await asyncPrefs.getInt(key) ?? 0;
  return fav;
}

Future<void> setFav(int value) async {
  final asyncPrefs = SharedPreferencesAsync();
  await asyncPrefs.setInt(key, value);
}
