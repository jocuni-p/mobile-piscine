import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:medium_weather_app/models/forecast.dart';

/// Pide a Open-Meteo el tiempo de unas coordenadas: el actual y el de cada hora de hoy.
Future<Forecast> fetchWeather(double latitude, double longitude) async {
  // Confección del URL que hará la petición (todos los valores tienen que ser texto)
  final uri = Uri.https('api.open-meteo.com', 'v1/forecast', {
    'latitude': latitude.toString(),
    'longitude': longitude.toString(),
    'current': 'temperature_2m,weather_code,wind_speed_10m',
    'hourly': 'temperature_2m,weather_code,wind_speed_10m',
    'timezone': 'auto',
    'forecast_days': '1',
  });
  final response = await http.get(uri);
  final Map<String, dynamic> data = jsonDecode(response.body);
  return Forecast.fromJson(data);
}
