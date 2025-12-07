import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:weatherviewer/src/models/weather_day.dart';

class WeatherService {
  static const String _baseUrl =
      'http://agent-weathermap-env-env.eba-6pzgqekp.us-east-2.elasticbeanstalk.com/api/weather';
  static const String _apiKey =
      'AgentWeather2024_a8f3b9c1d7e2f5g6h4i9j0k1l2m3n4o5p6';

  Future<List<WeatherDay>> fetchWeather(String city) async {
    final uri = Uri.parse('$_baseUrl?city=${Uri.encodeComponent(city)}&days=7&APPID=$_apiKey');
    final response = await http.get(uri).timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List list = data['days'] as List<dynamic>;
      return list.map((e) => WeatherDay.fromJson(e as Map<String, dynamic>)).toList();
    }

    throw Exception('Cidade não encontrada');
  }
}
