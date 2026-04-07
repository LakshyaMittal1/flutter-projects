import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocationService {
  static const String _latKey = 'mess_latitude';
  static const String _lngKey = 'mess_longitude';
  static const double geofenceRadius = 40.0; // 40 meters - very close

  /// Request location permissions
  static Future<bool> requestPermissions() async {
    LocationPermission permission = await Geolocator.checkPermission();
    
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    
    if (permission == LocationPermission.deniedForever) {
      return false;
    }
    
    return permission == LocationPermission.whileInUse || 
           permission == LocationPermission.always;
  }

  /// Get current location
  static Future<Position?> getCurrentLocation() async {
    try {
      final hasPermission = await requestPermissions();
      if (!hasPermission) return null;

      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    } catch (e) {
      print('Error getting location: $e');
      return null;
    }
  }

  /// Save mess location
  static Future<bool> saveMessLocation(double lat, double lng) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble(_latKey, lat);
      await prefs.setDouble(_lngKey, lng);
      return true;
    } catch (e) {
      print('Error saving location: $e');
      return false;
    }
  }

  /// Get saved mess location
  static Future<Position?> getMessLocation() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lat = prefs.getDouble(_latKey);
      final lng = prefs.getDouble(_lngKey);
      
      if (lat == null || lng == null) return null;
      
      return Position(
        latitude: lat,
        longitude: lng,
        timestamp: DateTime.now(),
        accuracy: 0,
        altitude: 0,
        altitudeAccuracy: 0,
        heading: 0,
        headingAccuracy: 0,
        speed: 0,
        speedAccuracy: 0,
      );
    } catch (e) {
      print('Error getting mess location: $e');
      return null;
    }
  }

  /// Check if current location is within geofence
  static Future<bool> isAtMess() async {
    try {
      final currentPos = await getCurrentLocation();
      final messPos = await getMessLocation();
      
      if (currentPos == null || messPos == null) return false;
      
      final distance = Geolocator.distanceBetween(
        currentPos.latitude,
        currentPos.longitude,
        messPos.latitude,
        messPos.longitude,
      );
      
      print('Distance from mess: ${distance.toStringAsFixed(2)} meters');
      return distance <= geofenceRadius;
    } catch (e) {
      print('Error checking geofence: $e');
      return false;
    }
  }

  /// Check if mess location is set
  static Future<bool> isMessLocationSet() async {
    final messPos = await getMessLocation();
    return messPos != null;
  }

  /// Clear saved mess location
  static Future<void> clearMessLocation() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_latKey);
    await prefs.remove(_lngKey);
  }
}