import 'package:geolocator/geolocator.dart';

// En el enum recogemos los posibles reasons para poder despues asignarle un msg a cada uno
enum LocationError {
  serviceDisabled,
  permissionDenied,
  permissionDeniedForever,
}

class LocationException implements Exception {
  final LocationError reason;
  LocationException(this.reason);
}

// Retorna un Future en un primer momento, aunque después terminará con su valor o con su error
Future<Position> myPosition() async {
  if (!await Geolocator.isLocationServiceEnabled()) {
    throw LocationException(LocationError.serviceDisabled);
  }
  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    // requestPermission muestra el dialogo y la funcion queda suspendida (no bloqueando)
    // hasta que se responde y se reanuda
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      throw LocationException(LocationError.permissionDenied);
    }
  }
  if (permission == LocationPermission.deniedForever) {
    throw LocationException(LocationError.permissionDeniedForever);
  }
  return Geolocator.getCurrentPosition();
}
