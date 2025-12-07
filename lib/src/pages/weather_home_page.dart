import 'package:flutter/material.dart';

import 'package:weatherviewer/src/models/weather_day.dart';
import 'package:weatherviewer/src/services/weather_service.dart';
import 'package:weatherviewer/src/widgets/weather_list.dart';

class WeatherHomePage extends StatefulWidget {
  const WeatherHomePage({super.key});

  @override
  State<WeatherHomePage> createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage> {
  final TextEditingController _cityController = TextEditingController();
  final WeatherService _service = WeatherService();

  List<WeatherDay> forecast = [];
  bool isLoading = false;
  String error = '';

  @override
  void initState() {
    super.initState();
    _cityController.text = 'New York,NY,US';
  }

  Future<void> _fetchWeather() async {
    final city = _cityController.text.trim();
    if (city.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, digite uma cidade')),
      );
      return;
    }

    setState(() {
      isLoading = true;
      error = '';
      forecast.clear();
    });

    try {
      final list = await _service.fetchWeather(city);
      setState(() => forecast = list);
    } catch (e) {
      setState(() => error = e.toString().contains('Cidade') ? 'Cidade não encontrada' : 'Erro de conexão');
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WeatherViewer'),
        backgroundColor: const Color(0xFF3F51B5),
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
            child: TextField(
              controller: _cityController,
              style: const TextStyle(fontSize: 16),
              decoration: InputDecoration(
                labelText: 'Enter city (e.g. Boston, MA, US)',
                labelStyle: const TextStyle(
                  color: Color(0xFF3F51B5),
                  fontWeight: FontWeight.w500,
                ),
                floatingLabelBehavior: FloatingLabelBehavior.always,
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: const BorderSide(color: Color(0xFF3F51B5), width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
              ),
            ),
          ),

          if (isLoading)
            const Padding(
              padding: EdgeInsets.all(16),
              child: CircularProgressIndicator(),
            ),

          if (error.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(error, style: const TextStyle(color: Colors.red)),
            ),

          Expanded(
            child: WeatherList(forecast: forecast),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF3F51B5),
        foregroundColor: Colors.white,
        onPressed: isLoading ? null : _fetchWeather,
        child: const Icon(Icons.check, size: 32),
      ),
    );
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }
}
