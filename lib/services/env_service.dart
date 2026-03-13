import 'dart:convert';
import 'package:flutter/services.dart';

class EnvService {
  static late Map<String, dynamic> _env;

  static Future<void> load() async {
    final jsonString = await rootBundle.loadString('env.json');
    _env = json.decode(jsonString);
  }

  static String get newsApiKey => _env['NEWS_API_KEY'];
}