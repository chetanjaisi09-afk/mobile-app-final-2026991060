import 'package:shared_preferences/shared_preferences.dart';

// Saves a list of favorite meal IDs on the device.
class FavoritesService {
  static const String _key = 'favorite_ids';

  static Future<List<String>> getIds() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key) ?? [];
  }

  static Future<bool> isFavorite(String id) async {
    final ids = await getIds();
    return ids.contains(id);
  }

  // Adds the id if it is not saved, removes it if it is.
  static Future<void> toggle(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final ids = prefs.getStringList(_key) ?? [];
    if (ids.contains(id)) {
      ids.remove(id);
    } else {
      ids.add(id);
    }
    await prefs.setStringList(_key, ids);
  }
}
