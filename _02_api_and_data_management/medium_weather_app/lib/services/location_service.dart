import 'package:geolocator/geolocator.dart';

Future<Position> myPosition() async {
  if (!await Geolocator.isLocationServiceEnabled()) {
    throw Exception('LOCATION SERVICES ARE DISABLED');
  }
  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      throw Exception('PERMISSION DENIED');
    }
  }
  if (permission == LocationPermission.deniedForever) {
    throw Exception('LOCATION PERMISSION PERMANENTLY DENIED');
  }
  return Geolocator.getCurrentPosition();
}
