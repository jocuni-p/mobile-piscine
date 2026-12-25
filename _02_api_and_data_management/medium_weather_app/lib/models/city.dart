/// Una ciudad de la API de Geocoding. Solo guarda datos: no hace peticiones ni dibuja nada.
/// Con una clase, VS Code autocompleta los campos y un nombre mal escrito no compila.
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

  /// Nombre, región y país separados por comas, sin los que falten.
  String get fullName => [name, region, country].nonNulls.join(', ');

  /// Segundo constructor, con nombre: traduce el Map de UNA ciudad del JSON en una City.
  /// Es `factory` porque no crea el objeto él solo: lo devuelve con return
  /// (aquí, llamando al constructor normal).
  /// `fromJson` no viene de Dart: es el nombre que se usa por convención.
  /// Es el único sitio que conoce los nombres de la API (admin1 → region).
  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      name: json['name'],
      region: json['admin1'],
      country: json['country'],
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }
}
