import 'package:material_ui/material_ui.dart';

// Starting point. Create MyApp and never change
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
      title: 'Mod-0 ex01',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(),
    );
  }
}

// Es casi un envoltorio, solo crea su State
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// Clase privada (por el '_'), guarda los datos que cambian y contiene el build
// El guión bajo _ significa privado al archivo, no a la clase
class _MyHomePageState extends State<MyHomePage> {
  bool _showHelloWorld = false; // ESTADO

  void _toggleText() {
    // metodo que cambia el estado. Si cambio _showHelloWorld sin el setState() la variable cambia pero la pantalla NO se entera.
    setState(() {
      _showHelloWorld = !_showHelloWorld;
    });
  }

  @override
  Widget build(BuildContext context) {
    // pinta según el estado
    return Scaffold(
      body: Center(
        // Center its content on both axis
        child: Column(
          //Put his children one below the other
          mainAxisAlignment: .center, // mainAxis is vertical
          children: [
            Text(_showHelloWorld ? 'Hello World!' : 'A simple text'),
            ElevatedButton(
              onPressed: _toggleText, // se pasa la función sin ()
              child: const Text('Click me'),
            ),
          ],
        ),
      ),
    );
  }
}
