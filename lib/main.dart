import 'package:flutter/material.dart';
import 'src/pages/weather_home_page.dart';

void main() => runApp(const WeatherViewerApp());

class WeatherViewerApp extends StatelessWidget {
  const WeatherViewerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WeatherViewer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: false,
        fontFamily: 'Roboto',
      ),
      home: const WeatherHomePage(),
    );
  }
}