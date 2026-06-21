import 'package:shared_preferences/shared_preferences.dart';

class HistoryService {
  Future<void> saveCity(String city) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> history = prefs.getStringList("cities") ?? [];

    if (!history.contains(city)) {
      history.insert(0, city);

      await prefs.setStringList("cities", history);
    }
  }

  Future<List<String>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getStringList("cities") ?? [];
  }
}
