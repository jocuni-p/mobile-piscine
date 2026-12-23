/// Traduce el weather_code de Open-Meteo a un texto para el usuario.
String weatherDescription(int code) {
  return switch (code) {
    0 => 'Clear sky',
    1 || 2 => 'Partly cloudy',
    3 => 'Cloudy',
    45 || 48 => 'Fog',
    51 || 53 || 55 || 56 || 57 => 'Drizzle',
    61 || 63 || 65 || 66 || 67 => 'Rain',
    71 || 73 || 75 || 77 => 'Snow',
    80 || 81 || 82 => 'Rain showers',
    85 || 86 => 'Snow showers',
    95 || 96 || 99 => 'Thunderstorm',
    _ => 'Unknown',
  };
}