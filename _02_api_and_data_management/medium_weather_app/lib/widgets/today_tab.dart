import 'package:material_ui/material_ui.dart';
import 'package:medium_weather_app/models/forecast.dart';
import 'package:medium_weather_app/utils/weather_description.dart';

/// Contenido de la pestaña Today: la ciudad y el tiempo de cada hora de hoy.
class TodayTab extends StatelessWidget {
  final String location;
  final bool isLoading;
  final Forecast? forecast;

  const TodayTab({
    super.key,
    required this.location,
    required this.isLoading,
    required this.forecast,
  });

  @override
  Widget build(BuildContext context) {
    final hours = forecast?.hourly;
    return Column(
      children: [
        Text(location),
        if (isLoading) const CircularProgressIndicator(),
        if (hours != null)
          Expanded(
            child: ListView(
              children: [
                for (final hour in hours)
                  ListTile(
                    leading: Text(
                      '${hour.time.hour}:00',
                    ), // leading: hueco de la izquierda
                    title: Text('${hour.temperature} °C'),
                    subtitle: Text(
                      weatherDescription(hour.weatherCode),
                    ), // la descripción
                    trailing: Text(
                      '${hour.windSpeed} km/h',
                    ), // trailing: hueco de la derecha
                  ),
              ],
            ),
          ),
      ],
    );
  }
}