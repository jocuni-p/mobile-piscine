import 'package:material_ui/material_ui.dart';
import 'package:medium_weather_app/models/forecast.dart';
import 'package:medium_weather_app/utils/weather_description.dart';

/// Contenido de la pestaña Weekly: la ciudad y el tiempo de cada día de la semana.
class WeeklyTab extends StatelessWidget {
  final String location;
  final bool isLoading;
  final Forecast? forecast;

  const WeeklyTab({
    super.key,
    required this.location,
    required this.isLoading,
    required this.forecast,
  });

  @override
  Widget build(BuildContext context) {
    final days = forecast?.daily;
    return Column(
      children: [
        Text(location),
        if (isLoading) const CircularProgressIndicator(),
        if (days != null)
          Expanded(
            child: ListView(
              children: [
                for (final item in days)
                  ListTile(
                    leading: Text(
                      '${item.date.day}/${item.date.month}',
                    ), // leading: hueco de la izquierda
                    title: Text(
                      '${item.temperatureMin} °C / ${item.temperatureMax} °C',
                    ),
                    trailing: Text(
                      weatherDescription(item.weatherCode),
                    ), // trailing: hueco de la derecha
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
