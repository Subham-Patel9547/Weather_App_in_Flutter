import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodel/weather_viewmodel.dart';
import '../widgets/hourly_forecast.dart';
import '../widgets/glass_container.dart';
import 'weather_detail_screen.dart';

import '../utlis/weather_background.dart';

class WeatherHomeScreen extends StatefulWidget {
  const WeatherHomeScreen({super.key});

  @override
  State<WeatherHomeScreen> createState() => _WeatherHomeScreenState();
}

class _WeatherHomeScreenState extends State<WeatherHomeScreen> {
  final TextEditingController cityController = TextEditingController();

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<WeatherViewModel>().fetchCurrentLocationWeather();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff071B2C),

      body: SafeArea(
        child: Consumer<WeatherViewModel>(
          builder: (context, vm, child) {
            if (vm.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (vm.weather == null) {
              return const Center(
                child: Text(
                  "No Weather Found",
                  style: TextStyle(color: Colors.white),
                ),
              );
            }

            final weather = vm.weather!;

            return Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(getBackground(weather.condition)),
                  fit: BoxFit.cover,
                ),
              ),

              child: RefreshIndicator(
                onRefresh: () async {
                  await vm.fetchWeather(weather.cityName);
                },

                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),

                  child: Padding(
                    padding: const EdgeInsets.all(20),

                    child: Column(
                      children: [
                        /// SEARCH BAR
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.25),

                                  borderRadius: BorderRadius.circular(30),
                                ),

                                child: TextField(
                                  controller: cityController,

                                  style: const TextStyle(color: Colors.white),

                                  decoration: const InputDecoration(
                                    hintText: "Search City",

                                    hintStyle: TextStyle(color: Colors.white54),

                                    prefixIcon: Icon(
                                      Icons.search,
                                      color: Colors.white,
                                    ),

                                    border: InputBorder.none,
                                  ),

                                  onSubmitted: (value) {
                                    if (value.trim().isEmpty) return;

                                    vm.fetchWeather("$value, India");
                                  },
                                ),
                              ),
                            ),

                            const SizedBox(width: 10),

                            Container(
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.25),

                                borderRadius: BorderRadius.circular(15),
                              ),

                              child: IconButton(
                                onPressed: () {
                                  vm.fetchCurrentLocationWeather();
                                },

                                icon: const Icon(
                                  Icons.my_location,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 30),

                        /// CITY
                        Text(
                          weather.cityName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          weather.date,
                          style: const TextStyle(color: Colors.white70),
                        ),

                        const SizedBox(height: 20),

                        Hero(
                          tag: "weather",
                          child: Image.network(
                            "https:${weather.icon}",
                            width: 180,
                          ),
                        ),

                        Text(
                          "${weather.temperature.round()}°",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 90,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Text(
                          weather.condition,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 20,
                          ),
                        ),

                        const SizedBox(height: 30),

                        HourlyForecastWidget(
                          hourlyData: weather.hourlyForecast,
                        ),

                        const SizedBox(height: 20),

                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    WeatherDetailScreen(weather: weather),
                              ),
                            );
                          },

                          child: GlassContainer(
                            child: Row(
                              children: const [
                                Icon(
                                  Icons.analytics_outlined,
                                  color: Colors.white,
                                ),

                                SizedBox(width: 10),

                                Expanded(
                                  child: Text(
                                    "View Complete Weather Details",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),

                                Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 50),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
