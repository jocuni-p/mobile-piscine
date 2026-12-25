import 'package:material_ui/material_ui.dart';
import 'package:medium_weather_app/screens/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'medium_weather_app',
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 244, 23, 211),
        ),
      ),
      home: const MyHomePage(),
    );
  }
}
