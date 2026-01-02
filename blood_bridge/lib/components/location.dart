import 'dart:async';

import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class LocationService {
  static Future<Position> getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        bool enabled = await Geolocator.openLocationSettings();
        if (!enabled) {
          throw Ex('Location services are disabled and could not be enabled');
        }
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        var status = await Permission.location.request();
        if (status.isDenied) {
          throw Exception('Location permissions are denied');
        }
        if (status.isPermanentlyDenied) {
          await openAppSettings();
          throw Ex(
              'Location permissions are permanently denied. Please enable them in app settings.');
        }

        permission = await Geolocator.checkPermission();
      }

      if (permission == LocationPermission.deniedForever) {
        await openAppSettings();
        throw Ex(
            'Location permissions are permanently denied. Please enable them in app settings.');
      }

      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 15),
      );
    } catch (e) {
      if (e is LocationServiceDisabledException) {
        throw Ex('Please enable location services and try again');
      } else if (e is PermissionDeniedException) {
        throw Ex('Location permissions are required for this feature');
      } else if (e is TimeoutException) {
        throw Ex('Location request timed out. Please try again');
      }
      rethrow;
    }
  }
}

class Ex implements Exception {
  final String message;

  Ex(this.message);

  @override
  String toString() => message;
}
