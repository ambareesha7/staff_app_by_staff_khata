import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class GeofenceConfig {
  final double latitude;
  final double longitude;
  final double radiusMeters;

  const GeofenceConfig({
    required this.latitude,
    required this.longitude,
    this.radiusMeters = 200.0,
  });
}

class StaffLocationData {
  final double latitude;
  final double longitude;
  final String? locationName;
  final double? accuracyMeters;
  final double? distanceFromOfficeMeters;
  final bool? isWithinGeofence;

  const StaffLocationData({
    required this.latitude,
    required this.longitude,
    this.locationName,
    this.accuracyMeters,
    this.distanceFromOfficeMeters,
    this.isWithinGeofence,
  });

  String get formattedCoordinates =>
      '${latitude.toStringAsFixed(5)}, ${longitude.toStringAsFixed(5)}';

  String get displayLocation =>
      (locationName != null && locationName!.trim().isNotEmpty)
          ? locationName!.trim()
          : formattedCoordinates;
}

class LocationService {
  static bool get isLocationSupported => Platform.isAndroid || Platform.isIOS;

  Future<StaffLocationData?> getCurrentLocation({
    GeofenceConfig? geofence,
  }) async {
    if (!isLocationSupported) {
      return null;
    }

    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return null;
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return null;
    }

    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        timeLimit: Duration(seconds: 10),
      ),
    );

    final name = await _resolveLocationName(
      position.latitude,
      position.longitude,
    );

    return buildLocationData(
      latitude: position.latitude,
      longitude: position.longitude,
      locationName: name,
      accuracyMeters: position.accuracy,
      geofence: geofence,
    );
  }

  Future<String?> _resolveLocationName(double lat, double lng) async {
    try {
      final placemarks = await Geocoding().placemarkFromCoordinates(lat, lng);
      if (placemarks.isEmpty) return null;
      final p = placemarks.first;
      final parts = <String>[
        if ((p.subLocality ?? '').trim().isNotEmpty) p.subLocality!.trim(),
        if ((p.locality ?? '').trim().isNotEmpty) p.locality!.trim(),
        if ((p.administrativeArea ?? '').trim().isNotEmpty)
          p.administrativeArea!.trim(),
      ];
      if (parts.isEmpty) {
        final fallback = (p.street ?? p.name ?? '').trim();
        return fallback.isEmpty ? null : fallback;
      }
      return parts.toSet().join(', ');
    } catch (_) {
      return null;
    }
  }

  StaffLocationData simulateDemoLocation({GeofenceConfig? geofence}) {
    final lat = geofence?.latitude ?? 12.9716;
    final lng = geofence?.longitude ?? 77.5946;
    return buildLocationData(
      latitude: lat,
      longitude: lng,
      locationName: 'MG Road, Bengaluru',
      accuracyMeters: 12.0,
      geofence: geofence,
    );
  }

  static StaffLocationData buildLocationData({
    required double latitude,
    required double longitude,
    String? locationName,
    double? accuracyMeters,
    GeofenceConfig? geofence,
  }) {
    double? dist;
    bool? within;
    if (geofence != null) {
      dist = distanceMeters(
        latitude,
        longitude,
        geofence.latitude,
        geofence.longitude,
      );
      within = dist <= geofence.radiusMeters;
    }
    return StaffLocationData(
      latitude: latitude,
      longitude: longitude,
      locationName: locationName,
      accuracyMeters: accuracyMeters,
      distanceFromOfficeMeters: dist,
      isWithinGeofence: within,
    );
  }

  /// Haversine great-circle distance in meters between two WGS84 coordinates.
  static double distanceMeters(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadiusMeters = 6371000.0;
    final dLat = _toRadians(lat2 - lat1);
    final dLon = _toRadians(lon2 - lon1);
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_toRadians(lat1)) *
            math.cos(_toRadians(lat2)) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadiusMeters * c;
  }

  static double _toRadians(double deg) => deg * (math.pi / 180.0);
}

final locationServiceProvider = Provider<LocationService>((ref) {
  return LocationService();
});
