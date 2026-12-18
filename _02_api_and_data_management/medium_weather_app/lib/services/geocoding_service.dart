//https://geocoding-api.open-meteo.com/v1/search?name=Barcelona&count=5&language=en

import 'dart:convert';

import 'package:flutter/foundation.dart'; // para debugPrint
import 'package:http/http.dart' as http;
import 'package:medium_weather_app/models/city.dart';

/// Busca ciudades por nombre en la API de Geocoding de Open-Meteo.
/// Devuelve una List<City>, vacía si no hay resultados.
/// Todavía no comprueba statusCode ni errores de red (lo haremos en el ex03).
Future<List<City>> searchCities(String name) async {
  //Construir la Uri. El mismo Uri ya codifica los parametros para http
  final uri = Uri.https('geocoding-api.open-meteo.com', 'v1/search', {
    'name': name,
    //'count': '4',  // Si no lo especifico, pone 10 results por defecto
    'language': 'en',
  });
  debugPrint(uri.toString());

  //Hacer la peticion
  final response = await http.get(uri);
  //debugPrint(response.body);
  //debugPrint(response.statusCode.toString());

  // Para acceder a los datos del json hay que convertirlo a Map (parecido al objeto de JS)
  final Map<String, dynamic> data = jsonDecode(response.body);

    // Si no hay resultados, porque la API no manda la clave 'results': data['results'] es null.
  // Con ?? lo cambio por una lista vacía (sin él: 'Null' is not a subtype of 'List<dynamic>').
  final List<dynamic> results = data['results'] ?? [];
  final List<City> cities = results.map((json) => City.fromJson(json)).toList();

  //debugPrint(cities.length.toString());
  //debugPrint(cities[1].country);
  return cities;
}
