import 'package:material_ui/material_ui.dart';
import 'package:calculator_app/screens/calculator_screens.dart';


void main() {
  runApp(const MyApp());
}

// Is the app contener. It is a widget that never change
class MyApp extends StatelessWidget {
  // Constructor
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  // Recipe. The return contains all that has to be painted
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData(
        // Aqui los estilos GLOBALES
        // Damos un color semilla y flutter fabrica una paleta acorde (primary, secondary, surface, error, ...)
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 125, 166, 217), // azul claro
          //Fidelity: Hace que primary se parezca lo mas posible a la semilla
          dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
        ),
      ),
      home: const CalculatorPage(title: 'Calculator'),
    );
  }
}
