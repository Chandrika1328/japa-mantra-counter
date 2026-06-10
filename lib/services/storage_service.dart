import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _countKey = 'count';
  static const String _targetKey = 'target';
  static const String _malaKey = 'mala';
  static const String _bgKey = 'bg';

  // Save
  Future<void> saveCount(int count) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_countKey, count);
  }

  Future<void> saveTarget(int target) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_targetKey, target);
  }

  Future<void> saveMala(int mala) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_malaKey, mala);
  }

  Future<void> saveBg(String path) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_bgKey, path);
  }

  // Load
  Future<int> loadCount() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_countKey) ?? 0;
  }

  Future<int> loadTarget() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_targetKey) ?? 108;
  }

  Future<int> loadMala() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_malaKey) ?? 0;
  }

  Future<String> loadBg() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(_bgKey) ?? 'assets/images/universe.jpg';
  }

  // Clear all
  Future<void> clearAll() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}