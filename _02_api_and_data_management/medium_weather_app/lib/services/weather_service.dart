import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:medium_weather_app/models/forecast.dart';

/// Pide a Open-Meteo el tiempo de unas coordenadas: el actual,el de cada hora de hoy y el de los próximos 7 dias.
Future<Forecast> fetchWeather(double latitude, double longitude) async {
  // Confección del URL que hará la petición (todos los valores tienen que ser texto)
  final uri = Uri.https('api.open-meteo.com', 'v1/forecast', {
    'latitude': latitude.toString(),
    'longitude': longitude.toString(),
    'current': 'temperature_2m,weather_code,wind_speed_10m',
    'hourly': 'temperature_2m,weather_code,wind_speed_10m',
    'daily': 'temperature_2m_max,temperature_2m_min,weather_code',
    'timezone': 'auto',
    'forecast_days': '7',
  });
  // Si pasan 10 segundos sin respuesta lanza un TimeoutException
  final response = await http.get(uri).timeout(const Duration(seconds: 10));
  // Validamos si el codigo de respuesta es correcto, sino lanzamos una exception
  if (response.statusCode != 200) {
    throw Exception('HTTP ${response.statusCode}');
  }
  final Map<String, dynamic> data = jsonDecode(response.body);
  return Forecast.fromJson(data);
}
