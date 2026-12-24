import 'package:medium_weather_app/models/current_weather.dart';
import 'package:medium_weather_app/models/daily_weather.dart';
import 'package:medium_weather_app/models/hourly_weather.dart';

/// El tiempo de un lugar: el de ahora, el de cada hora de hoy y el de los próximos 7 dias.
class Forecast {
  final CurrentWeather current;
  final List<HourlyWeather> hourly;
  final List<DailyWeather> daily;

  Forecast({required this.current, required this.hourly, required this.daily});

  /// Recibe el JSON entero de la respuesta.
  factory Forecast.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> hourly = json['hourly'];

    final Map<String, dynamic> daily = json['daily'];
    final List<dynamic> time = daily['time'];

    return Forecast(
      current: CurrentWeather.fromJson(json['current']),
      hourly: [
        for (var i = 0; i < 24; i++)
          HourlyWeather.fromJson(hourly, i),
      ],
      daily: [
        for (var i = 0; i < time.length; i++)
          DailyWeather.fromJson(daily, i),
      ],
    );
  }
}
