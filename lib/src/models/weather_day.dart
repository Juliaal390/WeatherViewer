class WeatherDay {
  final String date;
  final double minTempC;
  final double maxTempC;
  final String description;
  final double humidity;
  final String icon;

  WeatherDay({
    required this.date,
    required this.minTempC,
    required this.maxTempC,
    required this.description,
    required this.humidity,
    required this.icon,
  });

  factory WeatherDay.fromJson(Map<String, dynamic> json) {
    return WeatherDay(
      date: json['date'] as String,
      minTempC: (json['minTempC'] as num).toDouble(),
      maxTempC: (json['maxTempC'] as num).toDouble(),
      description: json['description'] as String,
      humidity: (json['humidity'] as num).toDouble(),
      icon: json['icon'] as String,
    );
  }
}
