import 'package:flutter/material.dart';
import 'package:weatherviewer/src/models/weather_day.dart';

class WeatherList extends StatelessWidget {
  final List<WeatherDay> forecast;

  const WeatherList({required this.forecast, super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: forecast.length,
      itemBuilder: (context, index) {
        final day = forecast[index];
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(day.icon, style: const TextStyle(fontSize: 44)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${day.date}: ${day.description}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Text(
                          'Low: ${day.minTempC.toStringAsFixed(1)}°C',
                          style: const TextStyle(color: Colors.blue, fontSize: 15),
                        ),
                        const SizedBox(width: 24),
                        Text(
                          'High: ${day.maxTempC.toStringAsFixed(1)}°C',
                          style: const TextStyle(color: Colors.red, fontSize: 15),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Humidity: ${(day.humidity * 100).toStringAsFixed(0)}%',
                      style: TextStyle(color: Colors.grey[700], fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
