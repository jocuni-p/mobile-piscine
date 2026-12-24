import 'package:medium_weather_app/models/current_weather.dart';
import 'package:medium_weather_app/models/hourly_weather.dart';

/// El tiempo de un lugar: el de ahora y el de cada hora de hoy.
class Forecast {
  final CurrentWeather current;
  final List<HourlyWeather> hourly;

  Forecast({required this.current, required this.hourly});

  /// Recibe el JSON entero de la respuesta.
  factory Forecast.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> hourly = json['hourly'];
    final List<dynamic> times = hourly['time'];
    return Forecast(
      current: CurrentWeather.fromJson(json['current']),
      hourly: [for (var i = 0; i < times.length; i++) 
	  	HourlyWeather.fromJson(hourly, i)],
    );
  }
}
