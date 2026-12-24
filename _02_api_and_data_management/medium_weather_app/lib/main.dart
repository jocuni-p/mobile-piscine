import 'package:material_ui/material_ui.dart';
import 'package:medium_weather_app/models/city.dart';
import 'package:medium_weather_app/models/forecast.dart';
import 'package:medium_weather_app/services/geocoding_service.dart';
import 'package:medium_weather_app/services/location_service.dart';
import 'package:medium_weather_app/services/weather_service.dart';
import 'package:medium_weather_app/utils/weather_description.dart';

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
  List<City> _cities = [];
  Forecast? _forecast;
  bool _isLoading = true;

  final TextEditingController _controller = TextEditingController();

  /// Se ejecuta una sola vez, al crear el State y antes del primer build.
  /// Llama a _getPosition sin await (sin esperarla) porque initState no puede ser async.
  /// Cuando llegue la posición, _getPosition hará el setState.
  @override
  void initState() {
    super.initState(); // obligatorio siempre en la primera línea (para que el padre haga su parte primero)
    _getPosition();
  }

  /// Libera el controller del TextField cuando la pantalla desaparece
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Cada vez que cambia el texto en el buscador obtiene de una API las ciudades que encajan con ese texto y actualiza con el resultado la lista _cities del state.
  Future<void> _onChanged(String value) async {
    if (value.length < 2) {
      setState(() {
        _cities = [];
      });
      return;
    }
    final cities = await searchCities(value);
    setState(() {
      _cities = cities;
    });
  }

  /// Busca el texto escrito y, sin elegir ninguna sugerencia, enseña la primera ciudad que encaja.
  /// Si no encaja ninguna, avisa en las pestañas.
  Future<void> _onSubmitted(String value) async {
    final cities = await searchCities(value);
    if (cities.isEmpty) {
      setState(() {
        _location = 'No city found for "$value"';
        _forecast = null;
      });
      return;
    }
    await _onCitySelected(cities.first);
  }

  /// Pide el tiempo de unas coordenadas y lo guarda en _forecast.
  Future<void> _loadWeather(double latitude, double longitude) async {
    setState(() {
      _isLoading = true;
    });
    final forecast = await fetchWeather(latitude, longitude);
    setState(() {
      _forecast = forecast;
      _isLoading = false;
    });
  }

  /// Cierra la búsqueda: vacía las sugerencias y el texto, y esconde el teclado.
  void _closeSearch() {
    setState(() {
      _cities = [];
    });
    // Quitar el foco al TextField para que se cierre el teclado.
    FocusScope.of(context).unfocus();
    // Limpiar el buscador mediante el controller
    _controller.clear();
  }

  /// Enseña en las pestañas la ciudad elegida, cierra la lista y el teclado, y vacía el buscador.
  Future<void> _onCitySelected(City city) async {
    setState(() {
      _location = [city.name, city.region, city.country].nonNulls.join(', ');
      _forecast = null; // Limpia lo que pueda contener de una ciudad anterior
    });
    _closeSearch();
    await _loadWeather(city.latitude, city.longitude);
  }

  /// Botón del GPS: cierra la búsqueda y pide la posición.
  Future<void> _onLocationPressed() async {
    _closeSearch();
    await _getPosition();
  }

  /// Pide la posición al servicio y guarda en _location las coordenadas o un mensaje para el  usuario.
  /// El try es necesario: quien la llama (initState, onPressed) no hace await,
  /// así que sin él nadie capturaría el error y saldría `Unhandled Exception`.
  Future<void> _getPosition() async {
    try {
      final coords = await myPosition();
      //La forma de llamar a setState: pasandole una funcion anónima como parámetro
      // Un setState sirve para cambiar una variable y avisar a Flutter de que vuelva a dibujar la pantalla.
      setState(() {
        _location = '${coords.latitude}, ${coords.longitude}';
        _forecast = null;
      });
      await _loadWeather(coords.latitude, coords.longitude);
    } on LocationException catch (e) {
      // traduce e.reason a un texto para el usuario
      final message = switch (e.reason) {
        LocationError.serviceDisabled => 'Location services are off. Turn them on in your device settings, or search for a city.',
        LocationError.permissionDenied => 'Geolocation permission is denied, please enable it by tapping the location button or search for a city in the text field',
        LocationError.permissionDeniedForever => 'Geolocation permission is denied permanently, please enable it in your app settings or search for a city in the text field',
      };
      setState(() {
        _location = message;
        _forecast = null;
        _isLoading = false;
      });
    } catch (e) {
      // Genérico para pillar los posibles errores que no entren en LocationException
      debugPrint(e.toString());
      setState(() {
        _location = 'Could not get your location';
        _forecast = null;
        _isLoading = false;
      });
    }
  }

  /// Contenido de una pestaña: su nombre y el texto de _location.
  Widget _buildTabPage(String tabName) {
    return Column(
      mainAxisAlignment: .center,
      children: [Text(tabName), Text(_location)],
    );
  }

  /// Contenido de la pestaña Currently: la ciudad y su tiempo actual.
  Widget _buildCurrentPage() {
    final weather = _forecast?.current;
    return Column(
      mainAxisAlignment: .center,
      children: [
        Text(_location),
        if (_isLoading) const CircularProgressIndicator(),
        if (weather != null) ...[
          // Solo si se cumple la condicion añade los widgets a la lista
          Text('${weather.temperature} °C'),
          Text(weatherDescription(weather.weatherCode)),
          Text('${weather.windSpeed} km/h'),
        ],
      ],
    );
  }

  /// Contenido de la pestaña Today: la ciudad y el tiempo de cada hora de hoy.
  Widget _buildTodayPage() {
    final forecast = _forecast;
    return Column(
      children: [
        Text(_location),
        if (_isLoading) const CircularProgressIndicator(),
        if (forecast != null)
          Expanded(
            child: ListView(
              children: [
                for (final hour in forecast.hourly)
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

  /// Contenido de la pestaña Weekly: la ciudad y el tiempo de cada día de la semana.
  Widget _buildWeeklyPage() {
    final forecast = _forecast;
    return Column(
      children: [
        Text(_location),
        if (_isLoading) const CircularProgressIndicator(),
        if (forecast != null)
          Expanded(
            child: ListView(
              children: [
                for (final item in forecast.daily)
                  ListTile(
                    leading: Text(
                      '${item.date.day}/${item.date.month}',
                    ), // leading: hueco de la izquierda
                    title: Text('${item.temperatureMin} °C / ${item.temperatureMax} °C'),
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

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      // tiene el parametro por default initialIndex = 0, para definir por cual empieza
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          // El AppBar le da al title un ancho limitado. TextField lo necesita: sin límite de ancho, da error.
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
            // Objeto que conecto al TextField y que me deja leer o cambiar su texto
            controller: _controller,
            //La función (_onSubmitted) ha de tener la forma que espera el TextField, con parametro string
            onSubmitted: _onSubmitted,
            onChanged: _onChanged,
          ),
          //actions es una lista de widgets
          actions: [
            // Icons: catalogo de iconos ya hechos
            // Icon: widget (catalogo.icono)
            IconButton(
              icon: const Icon(Icons.my_location),
              color: Theme.of(context).colorScheme.onPrimary,
              onPressed: _onLocationPressed,
            ),
          ],
        ),
        body: _cities.isEmpty
            ? TabBarView(
                children: [
                  _buildCurrentPage(),
                  _buildTodayPage(),
                  _buildWeeklyPage(),
                ],
              )
            : ListView(
                children: [
                  for (final city in _cities)
                    ListTile(
                      title: Text(city.name),
                      // Si ninguno de los dos es null, juntalos con coma-espacio
                      subtitle: Text(
                        [city.region, city.country].nonNulls.join(', '),
                      ),
                      onTap: () => _onCitySelected(city),
                    ),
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
