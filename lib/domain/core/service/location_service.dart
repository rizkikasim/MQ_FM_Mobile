import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationService {
  /// Ambil lat lon + nama kota saat ini
  static Future<({double lat, double lon, String city})> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // cek GPS aktif
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception("Location service is disabled. Please enable GPS.");
    }

    // cek permission
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception("Location permission denied.");
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception("Location permission permanently denied. Please enable it in settings.");
    }

    // ambil posisi
    final pos = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);

    // ambil nama kota via reverse geocoding
    final placemarks = await placemarkFromCoordinates(pos.latitude, pos.longitude);
    final city = placemarks.isNotEmpty
        ? (placemarks.first.locality ?? placemarks.first.subAdministrativeArea ?? "Unknown Location")
        : "Unknown Location";

    return (lat: pos.latitude, lon: pos.longitude, city: city);
  }
}
