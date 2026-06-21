import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodel/weather_viewmodel.dart';

class WeatherScreen extends StatelessWidget {
  WeatherScreen({super.key});

  final TextEditingController cityController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Weather App")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Consumer<WeatherViewModel>(
          builder: (context, vm, child) {
            return Column(
              children: [
                TextField(
                  controller: cityController,
                  decoration: InputDecoration(
                    hintText: "Enter City Name",
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.search),
                      onPressed: () {
                        vm.getWeather(cityController.text);
                      },
                    ),
                  ),
                ),

                IconButton(
                  onPressed: () {
                    context
                        .read<WeatherViewModel>()
                        .fetchCurrentLocationWeather();
                  },

                  icon: const Icon(Icons.my_location, color: Colors.white),
                ),

                const SizedBox(height: 20),

                if (vm.isLoading) const CircularProgressIndicator(),

                if (vm.weather != null)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Text(
                            vm.weather!.cityName,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "${vm.weather!.temperature} °C",
                            style: const TextStyle(fontSize: 32),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            vm.weather!.description,
                            style: const TextStyle(fontSize: 18),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
