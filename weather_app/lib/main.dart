import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'weather_app',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  //final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  //String _myGeolocation = '';
  String _Location = '';

  void _onSubmitted(String value) {
    setState(() {
      _Location = value;
      debugPrint('LOCATION');
    });
  }

  void _onPressed() {
    //La forma de llamar a setState: pasandole otra funcion anonima como parametro
    // Un setState sirve para cambiar una variable y avisar a Flutter de que vuelva a dibujar la pantalla.
    setState(() {
      if (_Location == '') {
        _Location = 'Geolocation';
      }
      debugPrint('GEOLOCATION');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        //foregroundColor: Theme.of(context).colorScheme.onPrimary,
        // El title como padre de TextField ya le pone unos limites de espacio
        title: TextField(
          //controller: _resultCtrl,
          decoration: const InputDecoration(hintText: "Search a city"),
          onSubmitted: _onSubmitted,
        ),
        //actions es una lista de widgets
        actions: [
          // Icons: es un catalogo de iconos ya hechos
          // Icon: es un widget (con uno del catalogo y lo dibuja)
          IconButton(
            icon: const Icon(Icons.my_location),
            onPressed: _onPressed,
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [Text(_Location)],
        ),
      ),
    );
  }
}
