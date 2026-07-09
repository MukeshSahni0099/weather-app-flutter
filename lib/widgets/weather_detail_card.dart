import 'package:flutter/material.dart';
import '../models/weather_model.dart';

class WeatherDetailsCard extends StatelessWidget {
  final Weather weather;

  const WeatherDetailsCard({
    super.key,
    required this.weather,
  });

  Widget detailItem(IconData icon, String title, String value) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.35),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: 32,
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      childAspectRatio: 1.5,
      children: [

        detailItem(
          Icons.water_drop,
          "Humidity",
          "${weather.humidity}%",
        ),

        detailItem(
          Icons.air,
          "Wind",
          "${weather.windSpeed} m/s",
        ),

        detailItem(
          Icons.speed,
          "Pressure",
          "${weather.pressure} hPa",
        ),

        detailItem(
          Icons.thermostat,
          "Feels Like",
          "${weather.feelsLike.toStringAsFixed(1)}°C",
        ),

        detailItem(
          Icons.remove_red_eye,
          "Visibility",
          "${(weather.visibility / 1000).toStringAsFixed(1)} km",
        ),

      ],
    );
  }
}