import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:qr_toolkit/models/qr_configuration.dart';

class ConfigService {
  // A unique key to store our data under
  static const String _storageKey = 'saved_qr_configuration';

  // Save the configuration
  static Future<void> saveConfiguration(QrConfiguration config) async {
    final prefs = await SharedPreferences.getInstance();
    // Convert the object to a JSON string
    final String jsonString = jsonEncode(config.toJson());
    await prefs.setString(_storageKey, jsonString);
  }

  // Load the configuration
  static Future<QrConfiguration?> loadConfiguration() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(_storageKey);

    if (jsonString == null) return null; // Nothing saved yet

    try {
      // Decode the JSON string back into a Map, then build the object
      final Map<String, dynamic> jsonMap = jsonDecode(jsonString);
      return QrConfiguration.fromJson(jsonMap);
    } catch (e) {
      // If the saved data is corrupted or old, return null
      return null;
    }
  }
}
