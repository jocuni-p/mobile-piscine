//https://geocoding-api.open-meteo.com/v1/search?name=Barcelona&count=5&language=en

import 'dart:convert';

import 'package:flutter/foundation.dart'; // para debugPrint
import 'package:http/http.dart' as http;
import 'package:medium_weather_app/models/city.dart';

Future<List<City>> searchCities(String name) async {
  //Construir la Uri. El mismo Uri ya codifica los parametros para http
  final uri = Uri.https('geocoding-api.open-meteo.com', 'v1/search', {
    'name': name,
    //'count': '4',
    'language': 'en',
  });
  debugPrint(uri.toString());

  //Hacer la peticion
  final response = await http.get(uri);
  //debugPrint(response.body);
  //debugPrint(response.statusCode.toString());

  // Para acceder a los datos del json hay que convertirlo a Map (parecido al objeto de JS)
  final Map<String, dynamic> data = jsonDecode(response.body);

  /* 
  final results = data['results'];
  // Forma clasica de acceder a los elementos y campos del json
  /* final secondCity = results[1];
  debugPrint(secondCity['country']); */
  // Por comodidad y seguridad, recuperamos los datos del json a traves de una clase con el metodo fromJson()
  final city = City.fromJson(results[0]);
  debugPrint(city.name);
  debugPrint(city.region); */

  // Si la lista viene con 0 resultados, con ?? la pongo a lista vacía [] (esquivando el posible error).
  final List<dynamic> results = data['results'] ?? [];
  final List<City> cities = results.map((json) => City.fromJson(json)).toList();

  //debugPrint(cities.length.toString());
  //debugPrint(cities[1].country);
  return cities;
}
