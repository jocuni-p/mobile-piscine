/// El tiempo previsto para una hora del día.
class HourlyWeather {
  final DateTime time;
  final double temperature;
  final int weatherCode;
  final double windSpeed;

  HourlyWeather({
    required this.time,
    required this.temperature,
    required this.weatherCode,
    required this.windSpeed,
  });

  /// Crea la hora que está en la posición [index] de las listas de `hourly`.
  factory HourlyWeather.fromJson(Map<String, dynamic> hourly, int index) {
    return HourlyWeather(
      // DateTime.parse convierte el texto "2026-12-23T15:00" en una fecha.
      time: DateTime.parse(hourly['time'][index]),
      temperature: (hourly['temperature_2m'][index] as num).toDouble(),
      weatherCode: hourly['weather_code'][index],
      windSpeed: (hourly['wind_speed_10m'][index] as num).toDouble(),
    );
  }
}