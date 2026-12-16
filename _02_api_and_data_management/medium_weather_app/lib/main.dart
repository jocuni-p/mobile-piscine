import 'package:material_ui/material_ui.dart';
import 'package:medium_weather_app/services/location_service.dart';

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

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String _location = '';
  void _onSubmitted(String value) {
    setState(() {
      _location = value;
    });
  }

  Future<void> _onPressed() async {
    final coords = await myPosition();
    //La forma de llamar a setState: pasandole una funcion anónima como parámetro
    // Un setState sirve para cambiar una variable y avisar a Flutter de que vuelva a dibujar la pantalla.
    setState(() {
      _location = '${coords.latitude}, ${coords.longitude}';
    });
  }

  // Metodo privado que devuelve un Widget y recibe un String
  Widget _buildTabPage(String tabName) {
    return Column(
      mainAxisAlignment: .center,
      children: [Text(tabName), Text(_location)],
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      // tiene el parametro por default initialIndex = 0, para definir por cual empieza
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          // El title como padre de TextField ya le pone unos limites de espacio
          title: TextField(
            cursorColor: Theme.of(context).colorScheme.onPrimary,
            style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),
            decoration: InputDecoration(
              // Hace un poco mas bajo el TextField para que se vean sus bordes en el appBar
              isDense: true,
              hintText: "Search a city",
              hintStyle: TextStyle(
                color: Theme.of(context).colorScheme.onPrimary,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(30)),
                borderSide: BorderSide(
                  color: Theme.of(context).colorScheme.onPrimary,
                  width: 1.5,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(30)),
                borderSide: BorderSide(
                  color: Theme.of(context).colorScheme.onPrimary,
                  width: 1.5,
                ),
              ),
              prefixIcon: Icon(Icons.search),
              prefixIconColor: Theme.of(context).colorScheme.onPrimary,
            ),
            //La función (_onSubmitted) ha de tener la forma que espera el TextField, con parametro string
            onSubmitted: _onSubmitted,
          ),
          //actions es una lista de widgets
          actions: [
            // Icons: catalogo de iconos ya hechos
            // Icon: widget (catalogo.icono)
            IconButton(
              icon: const Icon(Icons.my_location),
              color: Theme.of(context).colorScheme.onPrimary,
              onPressed: _onPressed,
            ),
          ],
        ),
        body: TabBarView(
          children: [
            _buildTabPage('Currently'),
            _buildTabPage('Today'),
            _buildTabPage('Weekly'),
          ],
        ),
        bottomNavigationBar: BottomAppBar(
          child: const TabBar(
            tabs: [
              Tab(text: 'Currently', icon: Icon(Icons.schedule)),
              Tab(text: 'Today', icon: Icon(Icons.calendar_today_rounded)),
              Tab(text: 'Weekly', icon: Icon(Icons.calendar_view_week)),
            ],
          ),
        ),
      ),
    );
  }
}
