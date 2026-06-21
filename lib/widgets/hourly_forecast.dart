import 'package:flutter/material.dart';

class HourlyForecastWidget
    extends StatelessWidget {

  final List hourlyData;

  const HourlyForecastWidget({
    super.key,
    required this.hourlyData,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,

      child: ListView.builder(
        scrollDirection:
            Axis.horizontal,

        itemCount:
            hourlyData.length,

        itemBuilder:
            (context, index) {

          final item =
              hourlyData[index];

          return Container(
            width: 80,

            margin:
                const EdgeInsets.all(8),

            decoration:
                BoxDecoration(
              color: Colors.white
                  .withOpacity(0.1),

              borderRadius:
                  BorderRadius.circular(
                      20),
            ),

            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment
                      .center,

              children: [

                Text(
                  item.time
                      .substring(
                          11),
                  style:
                      const TextStyle(
                    color:
                        Colors.white,
                  ),
                ),

                const SizedBox(
                    height: 8),

                Image.network(
                  "https:${item.icon}",
                  width: 40,
                ),

                const SizedBox(
                    height: 8),

                Text(
                  "${item.temp.round()}°",
                  style:
                      const TextStyle(
                    color:
                        Colors.white,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}