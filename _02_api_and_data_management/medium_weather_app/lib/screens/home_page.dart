import 'package:material_ui/material_ui.dart';
import 'package:medium_weather_app/models/city.dart';
import 'package:medium_weather_app/models/forecast.dart';
import 'package:medium_weather_app/services/geocoding_service.dart';
import 'package:medium_weather_app/services/location_service.dart';
import 'package:medium_weather_app/services/weather_service.dart';
import 'package:medium_weather_app/widgets/city_search_field.dart';
import 'package:medium_weather_app/widgets/current_tab.dart';
import 'package:medium_weather_app/widgets/today_tab.dart';
import 'package:medium_weather_app/widgets/weekly_tab.dart';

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

  ///Control de la última petición de un lugar, para que no se mezclen respuestas que han llegado a diferente velocidad. Fuera de setState porque no ha de redibujar y build no la usa.
  int _lastRequest = 0;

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
    try {
      final cities = await searchCities(value);
      if (value != _controller.text) return; // respuesta vieja: no la uso (evito que aparezca la lista de las ciudades de la respuesta vieja y mas lenta)
      setState(() {
        _cities = cities;
      });
    } catch (e) {
      if (value != _controller.text) return;
      debugPrint(e.toString());
      _showConnectionError();
    }
  }

  /// Se ejecuta al hacerle enter al search. Busca el texto escrito y, sin elegir ninguna sugerencia, enseña la primera ciudad que encaja.
  /// Si no encaja ninguna, avisa en las pestañas.
  Future<void> _onSubmitted(String value) async {
    final request =
        ++_lastRequest; // descarta lo que estuviera pendiente (el GPS)
    final name = value.trim();
    if (name.isEmpty) {
      setState(() {
        _location = 'Please, enter a valid city name';
        _forecast = null;
        _isLoading = false;
      });
      return;
    }
    try {
      final cities = await searchCities(name);
      if (request != _lastRequest) return; // respuesta vieja: no la uso
      if (cities.isEmpty) {
        setState(() {
          _location = 'No city found for "$name"';
          _forecast = null;
          _isLoading = false;
        });
        return;
      }
      await _onCitySelected(cities.first);
    } catch (e) {
      if (request != _lastRequest) return; // respuesta vieja: no la uso
      debugPrint(e.toString());
      _showConnectionError();
    }
  }

  /// Avisa en las pestañas de que ha fallado la conexión con la API.
  /// Vacía también las sugerencias, para que la lista no tape el mensaje de error.
  void _showConnectionError() {
    setState(() {
      _location = 'Connection to the API failed. Check your internet connection and try again.';
      _forecast = null;
      _isLoading = false;
      _cities = [];
    });
  }

  /// Pide el tiempo de unas coordenadas y lo guarda en _forecast.
  Future<void> _loadWeather(double latitude, double longitude) async {
    final request = _lastRequest;
    setState(() {
      _isLoading = true;
    });
    try {
      final forecast = await fetchWeather(latitude, longitude);
      if (request != _lastRequest) return; // respuesta vieja: no la uso
      setState(() {
        _forecast = forecast;
        _isLoading = false;
      });
      // Pillará las posibles exceptions del fetchWeather (fallos de conexion y códigos 400 )
    } catch (e) {
      if (request != _lastRequest) return; // respuesta vieja: no la uso
      debugPrint(e.toString());
      _showConnectionError();
    }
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
    ++_lastRequest;
    setState(() {
      _location = city.fullName;
      _forecast = null; // Limpia lo que pueda contener de una ciudad anterior
    });
    _closeSearch();
    await _loadWeather(city.latitude, city.longitude);
  }

  /// Botón del GPS: cierra la búsqueda y pide la posición.
  Future<void> _onLocationPressed() async {
    _closeSearch();
    setState(() {
      _location = ''; // Limpia location anterior mientras obtiene la posicion y nueva location
      _isLoading = true; // Para ver el spinner mientras obtiene la posición
      _forecast = null; // Limpia el weather anterior mientras obtiene el nuevo
    });
    await _getPosition();
  }

  /// Nombre del lugar que hay en unas coordenadas.
  /// Si no se puede saber, devuelve las coordenadas como texto.
  Future<String> _placeName(double latitude, double longitude) async {
    try {
      final city = await cityFromCoordinates(latitude, longitude);
      if (city != null) return city.fullName;
    } catch (e) {
      debugPrint('Reverse geocoding failed: $e');
    }
    return ('$latitude, $longitude');
  }

  /// Pide la posición al servicio y guarda en _location las coordenadas o un mensaje para el  usuario.
  /// El try es necesario: quien la llama (initState, onPressed) no hace await,
  /// así que sin él nadie capturaría el error y saldría `Unhandled Exception`.
  Future<void> _getPosition() async {
    final request = ++_lastRequest;
    try {
      final coords = await myPosition();
      final name = await _placeName(coords.latitude, coords.longitude);

      if (request != _lastRequest) return; // respuesta vieja: no la uso
      //La forma de llamar a setState: pasandole una funcion anónima como parámetro
      // Un setState sirve para cambiar una variable y avisar a Flutter de que vuelva a dibujar la pantalla.
      setState(() {
        _location = name;
        _forecast = null;
      });
      await _loadWeather(coords.latitude, coords.longitude);
    } on LocationException catch (e) {
      if (request != _lastRequest) return; // respuesta vieja: no la uso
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
      if (request != _lastRequest) return; // respuesta vieja: no la uso
      // Genérico para pillar los posibles errores que no sean de tipo LocationException
      debugPrint(e.toString());
      setState(() {
        _location =
            'Could not get your location. Try again or search for a city.';
        _forecast = null;
        _isLoading = false;
      });
    }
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
          title: CitySearchField(
            controller: _controller,
            onChanged: _onChanged,
            onSubmitted: _onSubmitted,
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
                  // Pasa a CurrentTab los valores del state por las props
                  CurrentTab(
                    location: _location,
                    isLoading: _isLoading,
                    forecast: _forecast,
                  ),
                  TodayTab(
                    location: _location,
                    isLoading: _isLoading,
                    forecast: _forecast,
                  ),
                  WeeklyTab(
                    location: _location,
                    isLoading: _isLoading,
                    forecast: _forecast,
                  ),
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
