import 'package:flutter/material.dart';

import '../models/weather_models.dart';
import '../widgets/glass_container.dart';
import '../widgets/weather_info_card.dart';

class WeatherDetailScreen extends StatelessWidget {
  final WeatherModel weather;

  const WeatherDetailScreen({
    super.key,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff071B2C),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xff0D314D),
              Color(0xff06131E),
            ],
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [

                /// HEADER

                Row(
                  children: [

                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                      ),
                    ),

                    const Spacer(),

                    const Text(
                      "Weather Details",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Spacer(),
                  ],
                ),

                const SizedBox(height: 25),

                /// CITY

                Text(
                  weather.cityName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                Hero(
                  tag: "weather",
                  child: Image.network(
                    "https:${weather.icon}",
                    width: 120,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "${weather.temperature.round()}°C",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 55,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  weather.condition,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 25),

                /// SUNRISE SUNSET

                GlassContainer(
                  child: Column(
                    children: [

                      const Row(
                        children: [
                          Icon(
                            Icons.wb_sunny_outlined,
                            color: Colors.orange,
                          ),

                          SizedBox(width: 10),

                          Text(
                            "Sun Information",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceAround,

                        children: [

                          Column(
                            children: [
                              const Icon(
                                Icons.sunny,
                                color: Colors.amber,
                                size: 35,
                              ),

                              const SizedBox(height: 8),

                              const Text(
                                "Sunrise",
                                style: TextStyle(
                                  color: Colors.white70,
                                ),
                              ),

                              Text(
                                weather.sunrise,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          Column(
                            children: [
                              const Icon(
                                Icons.nights_stay,
                                color: Colors.blueGrey,
                                size: 35,
                              ),

                              const SizedBox(height: 8),

                              const Text(
                                "Sunset",
                                style: TextStyle(
                                  color: Colors.white70,
                                ),
                              ),

                              Text(
                                weather.sunset,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// GRID CARDS

                GridView.count(
                  shrinkWrap: true,

                  physics:
                      const NeverScrollableScrollPhysics(),

                  crossAxisCount: 2,

                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,

                  childAspectRatio: 1.2,

                  children: [

                    WeatherInfoCard(
                      icon: Icons.thermostat,
                      title: "Feels Like",
                      value:
                          "${weather.feelsLike.round()}°C",
                    ),

                    WeatherInfoCard(
                      icon: Icons.water_drop,
                      title: "Humidity",
                      value:
                          "${weather.humidity}%",
                    ),

                    WeatherInfoCard(
                      icon: Icons.air,
                      title: "Wind Speed",
                      value:
                          "${weather.windSpeed} km/h",
                    ),

                    WeatherInfoCard(
                      icon: Icons.speed,
                      title: "Pressure",
                      value:
                          "${weather.pressure} mb",
                    ),

                    WeatherInfoCard(
                      icon: Icons.sunny,
                      title: "UV Index",
                      value:
                          "${weather.uvIndex}",
                    ),

                    WeatherInfoCard(
                      icon:
                          Icons.health_and_safety,
                      title: "Air Quality",
                      value:
                          "${weather.airQuality}",
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                /// 5 DAY FORECAST

                GlassContainer(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      const Text(
                        "5 Day Forecast",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      ListView.builder(
                        shrinkWrap: true,

                        physics:
                            const NeverScrollableScrollPhysics(),

                        itemCount:
                            weather.dailyForecast.length,

                        itemBuilder:
                            (context, index) {

                          final day =
                              weather.dailyForecast[index];

                          return Padding(
                            padding:
                                const EdgeInsets.symmetric(
                              vertical: 8,
                            ),

                            child: Row(
                              children: [

                                Expanded(
                                  child: Text(
                                    day.date,
                                    style:
                                        const TextStyle(
                                      color:
                                          Colors.white,
                                    ),
                                  ),
                                ),

                                Image.network(
                                  "https:${day.icon}",
                                  width: 40,
                                ),

                                const SizedBox(width: 15),

                                Text(
                                  "${day.maxTemp.round()}°",
                                  style:
                                      const TextStyle(
                                    color:
                                        Colors.white,
                                  ),
                                ),

                                const SizedBox(width: 10),

                                Text(
                                  "${day.minTemp.round()}°",
                                  style:
                                      const TextStyle(
                                    color:
                                        Colors.white54,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}