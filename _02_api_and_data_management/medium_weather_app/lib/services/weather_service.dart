

import 'dart:convert';
import 'package:medium_weather_app/models/current_weather.dart';
import 'package:http/http.dart' as http;

/// Peticiona a API open-meteo y retorna un objeto con Tª, tiempo previsto y velocidad de viento 
Future<CurrentWeather> fetchWeather(double latitude, double longitude) async {
  // Confección del url que hara la peticion en el navegador
  final uri = Uri.https('api.open-meteo.com', 'v1/forecast', {
    'latitude': latitude.toString(),
    'longitude': longitude.toString(),
    'current': 'temperature_2m,weather_code,wind_speed_10m',
  });
  final response = await http.get(uri);
  final Map<String, dynamic> data = jsonDecode(response.body);
  return CurrentWeather.fromJson(data['current']);
}