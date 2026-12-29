//https://geocoding-api.open-meteo.com/v1/search?name=Barcelona&count=5&language=en

import 'dart:convert';
import 'dart:ui';

//import 'package:flutter/foundation.dart'; // para debugPrint
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'package:medium_weather_app/models/city.dart';

/// Busca ciudades por nombre en la API Geocoding de Open-Meteo.
/// Devuelve una `List<City>`, vacía si no hay resultados.
Future<List<City>> searchCities(String name) async {
  //Construir la Uri. El mismo Uri ya codifica los parametros para http
  final uri = Uri.https('geocoding-api.open-meteo.com', 'v1/search', {
    'name': name,
    //'count': '4', // Si no lo especifico, la API tiene un count de 10 results por defecto
    'language': 'en',
  });
  //debugPrint(uri.toString());

  //Hacer la peticion
  final response = await http.get(uri).timeout(const Duration(seconds: 10));
  //debugPrint('${response.statusCode} ${response.body}'); // DEBBUG

  // Validamos si el codigo de respuesta es correcto, sino lanzamos una exception
  if (response.statusCode != 200) {
    throw Exception('HTTP ${response.statusCode}');
  }
  // Para acceder a los datos del json hay que convertirlo a Map (parecido al objeto de JS)
  final Map<String, dynamic> data = jsonDecode(response.body);

  // Acceso a 'results'
  // Si no hay resultados, porque la API no manda la clave 'results': data['results'] es null.
  // Con ?? lo cambio por una lista vacía (sin él: 'Null' is not a subtype of 'List<dynamic>').
  final List<dynamic> results = data['results'] ?? [];

  // Mapeo de results para tener en una List todas las ciudades de la response
  final List<City> cities = results.map((json) => City.fromJson(json)).toList();

  return cities;
}

/// Busca la ciudad que hay en unas coordenadas.
/// Devuelve null si no encuentra ninguna.
Future<City?> cityFromCoordinates(double latitude, double longitude) async {
  final geocoding = Geocoding(locale: const Locale('en'));
  final places = await geocoding.placemarkFromCoordinates(latitude, longitude).timeout(const Duration(seconds: 5));
  if (places.isEmpty) return null;

  final place = places.first;
  final name = place.locality ?? place.subAdministrativeArea;
  if (name == null) return null;

  return City(
    name: name,
    region: place.administrativeArea,
    country: place.country,
    latitude: latitude,
    longitude: longitude,
  );
}
