class Weather {
  final String city;
  final double temperature;
  final String description;

  final int humidity;
  final double windSpeed;
  final int pressure;
  final double feelsLike;
  final int visibility;
  final String icon;

  Weather({
    required this.city,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.feelsLike,
    required this.visibility,
    required this.icon,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      city: json['name'],
      temperature: (json['main']['temp'] as num).toDouble(),
      description: json['weather'][0]['description'],

      humidity: json['main']['humidity'],
      windSpeed: (json['wind']['speed'] as num).toDouble(),
      pressure: json['main']['pressure'],
      feelsLike: (json['main']['feels_like'] as num).toDouble(),
      visibility: json['visibility'] ?? 0,
      icon: json['weather'][0]['icon'],
    );
  }
}