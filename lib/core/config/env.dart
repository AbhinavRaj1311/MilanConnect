// lib/core/config/env.dart
import 'dart:io';

class Env {
  static String baseApiUrl = 'https://api.example.com';

  static Future<void> load() async {
    // Load .env file if exists; otherwise use defaults.
    final envFile = File('.env');
    if (await envFile.exists()) {
      final lines = await envFile.readAsLines();
      for (var line in lines) {
        final parts = line.split('=');
        if (parts.length != 2) continue;
        final key = parts[0].trim();
        final value = parts[1].trim();
        if (key == 'BASE_API_URL' && value.isNotEmpty) {
          baseApiUrl = value;
        }
      }
    }
  }
}
