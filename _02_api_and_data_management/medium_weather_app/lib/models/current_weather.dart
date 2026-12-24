/// El tiempo que hace ahora en un sitio (la clave `current` de la API Forecast).
/// Solo guarda datos: no hace peticiones ni dibuja nada.

class CurrentWeather {
  final double temperature;
  final int weatherCode;
  final double windSpeed;

  CurrentWeather({
    required this.temperature,
    required this.weatherCode,
    required this.windSpeed,
  });

  /// Segundo constructor, con nombre: traduce el Map del 'current' del JSON en el tiempo que hace ahora en un sitio.
  /// Es `factory` porque no crea el objeto él solo: lo devuelve con return, llamando al constructor normal.
  /// Es el único sitio que conoce los nombres de la API.
  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    return CurrentWeather(
      temperature: (json['temperature_2m'] as num).toDouble(),
      weatherCode: json['weather_code'],
      windSpeed: (json['wind_speed_10m'] as num).toDouble(),
    );
  }
}
