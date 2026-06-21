import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../models/weather_models.dart';
import '../services/location_service.dart';
import '../services/weather_service.dart';

class WeatherViewModel extends ChangeNotifier {
  final WeatherService _service = WeatherService();
  final LocationService _locationService = LocationService();

  WeatherModel? weather;

  bool isLoading = false;

  String? errorMessage;

  /// Search Weather
  Future<void> fetchWeather(String city) async {
    try {
      isLoading = true;
      errorMessage = null;

      notifyListeners();

      weather = await _service.getWeather(city);

      isLoading = false;

      notifyListeners();
    } catch (e) {
      weather = null;

      errorMessage = "City not found";

      isLoading = false;

      notifyListeners();
    }
  }

  /// Current Location Weather
  Future<void> fetchCurrentLocationWeather() async {
    try {
      isLoading = true;
      errorMessage = null;

      notifyListeners();

      Position position = await _locationService.getCurrentLocation();

      weather = await _service.getWeather(
        "${position.latitude},${position.longitude}",
      );

      isLoading = false;

      notifyListeners();
    } catch (e) {
      weather = null;

      errorMessage = e.toString();

      isLoading = false;

      notifyListeners();

      debugPrint(e.toString());
    }
  }
}
