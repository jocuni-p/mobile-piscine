/// El tiempo previsto para un día de la semana.
class DailyWeather {
  final DateTime date;
  final double temperatureMin;
  final double temperatureMax;
  final int weatherCode;

  DailyWeather({
    required this.date,
    required this.temperatureMin,
    required this.temperatureMax,
    required this.weatherCode,
  });

  /// Crea el día que está en la posición [index] de la lista de `daily`.
  factory DailyWeather.fromJson(Map<String, dynamic> daily, int index) {
    return DailyWeather(
      date: DateTime.parse(daily['time'][index]),
      temperatureMin: (daily['temperature_2m_min'][index] as num).toDouble(),
      temperatureMax: (daily['temperature_2m_max'][index] as num).toDouble(),
      weatherCode: daily['weather_code'][index],
    );
  }
}