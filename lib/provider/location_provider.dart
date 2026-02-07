import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';

class LocationProvider extends ChangeNotifier {
  LatLng? selectedLocation;
  LatLng? userLocation;
  String? eventAddress;
String? userAddress;

  bool _permissionGranted = false;
  bool _loadingLocation = false;
  String? lastError;

  /// todo: Request permission ONCE
  Future<void> checkPermission() async {
    final status = await Permission.location.request();

    if (status.isGranted) {
      _permissionGranted = true;
      lastError = null;
      await getUserLocation();
      await getuserAddress();
    } else if (status.isPermanentlyDenied) {
      lastError = 'Location permission permanently denied';
      openAppSettings();
    } else {
      lastError = 'Location permission not granted';
    }
    notifyListeners();
  }

  /// todo Get user location
  Future<void> getUserLocation() async {
    if (!_permissionGranted || _loadingLocation) return;

    _loadingLocation = true;
    lastError = null;
    notifyListeners();

    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.low,
      );

      userLocation = LatLng(position.latitude, position.longitude);
      userAddress=await getuserAddress();


    } on LocationServiceDisabledException {
      lastError = 'Location services are disabled';
    } on PermissionDeniedException {
      lastError = 'Location permission denied';
    } catch (e) {
      lastError = e.toString();
    } finally {
      _loadingLocation = false;
      notifyListeners();
    }
  }

  /// todo Update marker location
  Future<void> updateLocation(LatLng latLng) async {
    selectedLocation = latLng;
    notifyListeners();

    // Address resolution AFTER UI update (safe – no crash on timeout)
    try {
      eventAddress = await _getAddressFromLatLng(latLng);
    } catch (e) {
      // If reverse‑geocoding fails or times out, keep existing / null address
      lastError = e.toString();
    }
    notifyListeners();
  }

  //todo getAddress
  Future<String> _getAddressFromLatLng(LatLng latLng) async {
    try {
      // Add a timeout so we don't wait forever on emulator / flaky network
      final placemarks = await placemarkFromCoordinates(
        latLng.latitude,
        latLng.longitude,
      ).timeout(const Duration(seconds: 5));

      if (placemarks.isEmpty) {
        return '';
      }

      final place = placemarks.first;
      return '${place.locality ?? ''}, '
          '${place.administrativeArea ?? ''}, '
          '${place.country ?? ''}';
    } catch (e) {
      // Propagate to caller as a regular error string, but do NOT crash app
      throw Exception('Failed to get address: $e');
    }
  }

  getuserAddress() async {
    try {
      // Add a timeout so we don't wait forever on emulator / flaky network
      final placemarks = await placemarkFromCoordinates(
        userLocation!.latitude,
        userLocation!.longitude,
      ).timeout(const Duration(seconds: 5));

      if (placemarks.isEmpty) {
        return '';
      }

      final place = placemarks.first;
      return
          '${place.administrativeArea ?? ''}, '
          '${place.country ?? ''}';
    } catch (e) {
      // Propagate to caller as a regular error string, but do NOT crash app
      throw Exception('Failed to get address: $e');
    }
      }

}
