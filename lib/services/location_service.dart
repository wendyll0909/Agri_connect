import 'package:geolocator/geolocator.dart';

class LocationService {
  static final LocationService _instance = LocationService._internal();
  factory LocationService() => _instance;
  LocationService._internal();

  // Check if location services are enabled
  Future<bool> isLocationServiceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  // Check location permissions
  Future<LocationPermission> checkPermission() async {
    return await Geolocator.checkPermission();
  }

  // Request location permissions
  Future<LocationPermission> requestPermission() async {
    return await Geolocator.requestPermission();
  }

  // Get current position
  Future<Position> getCurrentPosition() async {
    bool serviceEnabled = await isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    LocationPermission permission = await checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permissions are permanently denied, we cannot request permissions.');
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.best,
    );
  }

  // Get address from coordinates
  Future<String> getAddressFromCoordinates(double lat, double lng) async {
    try {
      // In a real app, you would use geocoding here
      // For now, return a mock address
      return 'Approximate Location: $lat, $lng';
    } catch (e) {
      return 'Location: $lat, $lng';
    }
  }

  // Calculate distance between two points in kilometers
  double calculateDistance(double startLat, double startLng, double endLat, double endLng) {
    return Geolocator.distanceBetween(startLat, startLng, endLat, endLng) / 1000;
  }

  // Get approximate city name from coordinates (mock implementation)
  Future<String> getCityName(double lat, double lng) async {
    // This is a mock implementation
    // In a real app, you would use reverse geocoding
    if (lat >= 14.0 && lat <= 14.8 && lng >= 120.0 && lng <= 121.5) {
      return 'Manila Area';
    } else if (lat >= 6.0 && lat <= 8.0 && lng >= 124.0 && lng <= 126.0) {
      return 'Davao Area';
    } else if (lat >= 10.0 && lat <= 11.0 && lng >= 123.0 && lng <= 124.0) {
      return 'Cebu Area';
    } else {
      return 'Philippines';
    }
  }
}