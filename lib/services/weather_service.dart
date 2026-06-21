import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/weather_models.dart';
import '../utlis/constants.dart';

class WeatherService {
  Future<WeatherModel> getWeather(String city) async {
    final response = await http.get(
      Uri.parse(
        "${AppConstants.baseUrl}"
        "?key=${AppConstants.apiKey}"
        "&q=$city"
        "&days=5"
        "&aqi=yes"
        "&alerts=no",
      ),
    );

    final data = jsonDecode(response.body);

    if (data.containsKey("error")) {
      throw Exception(data["error"]["message"]);
    }

    return WeatherModel.fromJson(data);
  }
}
