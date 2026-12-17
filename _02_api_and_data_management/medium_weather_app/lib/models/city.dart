// Clase que solo guarda datos. No hace peticiones ni dibuja nada.
// La creo para que el autocompletado del VSC me ayude a evitar errores y porque si me equivoco en el nombre de un campo, no compila.

class City {
  final String name;
  final String? region; // puede ser null
  final String? country;
  final double latitude;
  final double longitude;

  // Constructor
  City({
    required this.name,
    required this.region,
    required this.country,
    required this.latitude,
    required this.longitude,
  });

  // Traduce el Map en una City
  // City.fromJson es un segundo constructor, con nombre propio. Recibe el Map de una ciudad y devuelve la City ya rellena. factory indica que es un constructor que hace return del objeto. fromJson es el nombre que se usa siempre en Dart para esto.
  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      name: json['name'],
      region: json['admin1'],
      country: json['country'],
      latitude: json['latitude'],
      longitude: json['longitude'],
    );
  }
}
