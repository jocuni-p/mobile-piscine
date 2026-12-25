import 'package:material_ui/material_ui.dart';
import 'package:medium_weather_app/models/forecast.dart';
import 'package:medium_weather_app/utils/weather_description.dart';

/// Contenido de la pestaña Currently: la ciudad y su tiempo actual.
class CurrentTab extends StatelessWidget {
  final String location;
  final bool isLoading;
  final Forecast? forecast;

  const CurrentTab({
    super.key,
    required this.location,
    required this.isLoading,
    required this.forecast,
  });

  @override
  Widget build(BuildContext context) {
    final weather = forecast?.current;
    return Column(
      mainAxisAlignment: .center,
      children: [
        Text(location),
        if (isLoading) const CircularProgressIndicator(),
        if (weather != null) ...[
          // Solo si se cumple la condicion añade los widgets a la lista
          Text('${weather.temperature} °C'),
          Text(weatherDescription(weather.weatherCode)),
          Text('${weather.windSpeed} km/h'),
        ],
      ],
    );
  }
}