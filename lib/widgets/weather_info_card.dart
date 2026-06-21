import 'package:flutter/material.dart';

class WeatherInfoCard
    extends StatelessWidget {

  final IconData icon;
  final String title;
  final String value;

  const WeatherInfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color:
            Colors.white.withOpacity(
                0.08),

        borderRadius:
            BorderRadius.circular(
                20),
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Icon(
            icon,
            color: Colors.white,
          ),

          const SizedBox(
              height: 10),

          Text(
            title,
            style:
                const TextStyle(
              color:
                  Colors.white70,
            ),
          ),

          const SizedBox(
              height: 5),

          Text(
            value,
            style:
                const TextStyle(
              fontSize: 22,
              color:
                  Colors.white,
              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}