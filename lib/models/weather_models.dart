class WeatherModel {
  final String cityName;
  final String date;

  final double temperature;
  final double feelsLike;

  final String condition;
  final String icon;

  final int humidity;
  final double windSpeed;
  final double pressure;

  final double uvIndex;
  final int airQuality;

  final String sunrise;
  final String sunset;

  final List<HourlyForecast> hourlyForecast;
  final List<DailyForecast> dailyForecast;

  WeatherModel({
    required this.cityName,
    required this.date,
    required this.temperature,
    required this.feelsLike,
    required this.condition,
    required this.icon,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.uvIndex,
    required this.airQuality,
    required this.sunrise,
    required this.sunset,
    required this.hourlyForecast,
    required this.dailyForecast,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json["location"]["name"],
      date: json["location"]["localtime"],

      temperature: json["current"]["temp_c"].toDouble(),
      feelsLike: json["current"]["feelslike_c"].toDouble(),

      condition: json["current"]["condition"]["text"],
      icon: json["current"]["condition"]["icon"],

      humidity: json["current"]["humidity"],

      windSpeed:
          json["current"]["wind_kph"].toDouble(),

      pressure:
          json["current"]["pressure_mb"].toDouble(),

      uvIndex:
          json["current"]["uv"].toDouble(),

      airQuality: json["current"]["air_quality"]
              ["us-epa-index"] ??
          0,

      sunrise: json["forecast"]
          ["forecastday"][0]["astro"]["sunrise"],

      sunset: json["forecast"]
          ["forecastday"][0]["astro"]["sunset"],

      hourlyForecast:
          (json["forecast"]["forecastday"][0]
                  ["hour"] as List)
              .map(
                (e) =>
                    HourlyForecast.fromJson(e),
              )
              .toList(),

      dailyForecast:
          (json["forecast"]["forecastday"]
                  as List)
              .map(
                (e) =>
                    DailyForecast.fromJson(e),
              )
              .toList(),
    );
  }
}

class HourlyForecast {
  final String time;
  final double temp;
  final String icon;

  HourlyForecast({
    required this.time,
    required this.temp,
    required this.icon,
  });

  factory HourlyForecast.fromJson(
      Map<String, dynamic> json) {
    return HourlyForecast(
      time: json["time"],
      temp: json["temp_c"].toDouble(),
      icon: json["condition"]["icon"],
    );
  }
}

class DailyForecast {
  final String date;
  final double maxTemp;
  final double minTemp;
  final String icon;

  DailyForecast({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.icon,
  });

  factory DailyForecast.fromJson(
      Map<String, dynamic> json) {
    return DailyForecast(
      date: json["date"],

      maxTemp:
          json["day"]["maxtemp_c"]
              .toDouble(),

      minTemp:
          json["day"]["mintemp_c"]
              .toDouble(),

      icon:
          json["day"]["condition"]["icon"],
    );
  }
}