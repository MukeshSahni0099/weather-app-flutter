import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../services/weather_api.dart';
import '../services/firebase_db.dart';
import '../widgets/weather_card.dart';
import '../widgets/weather_detail_card.dart';

class WeatherHome extends StatefulWidget {
  const WeatherHome({super.key});

  @override
  State<WeatherHome> createState() => _WeatherHomeState();
}

class _WeatherHomeState extends State<WeatherHome> {
  final WeatherApiService _apiService = WeatherApiService();
  final FirebaseDbService _dbService = FirebaseDbService();
  final TextEditingController _controller = TextEditingController();

  Weather? _weatherData;
  bool _isLoading = false;

  void _searchWeather() async {
    if (_controller.text.isEmpty) return;
    setState(() => _isLoading = true);

    try {
      Weather data = await _apiService.fetchWeather(_controller.text.trim());
      setState(() => _weatherData = data);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Error fetching city weather! Check your API key.")),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _saveToFirebase() async {
    if (_weatherData == null) return;
    await _dbService.saveFavoriteCity(_weatherData!.city, _weatherData!.temperature);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("⭐ ${_weatherData!.city} saved to cloud favorites!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Smooth gradient background that feels like a sky environment
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF2980B9), // Deep blue sky
              Color(0xFF6DD5FA), // Lighter blue sky
              Color(0xFFFFFFFF), // Horizon white
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Column(
              children: [
                const SizedBox(height: 10),
                const Text(
                  "Cloud Weather",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 24),

                // Modern Search Bar
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: TextField(
                    controller: _controller,
                    style: const TextStyle(color: Colors.black87),
                    decoration: InputDecoration(
                      hintText: "Enter City Name (e.g., Hisar)",
                      hintStyle: const TextStyle(color: Colors.black38),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.search, color: Color(0xFF2980B9)),
                        onPressed: _searchWeather,
                      ),
                    ),
                    onSubmitted: (_) => _searchWeather(),
                  ),
                ),

                const SizedBox(height: 40),

                // Main Weather Display Panel
                Expanded(
                  child: _isLoading
                      ? const Center(child: CircularProgressIndicator(color: Colors.white))
                      : _weatherData == null
                      ? Center(
                    child: Text(
                      "Search a city to explore the weather.",
                      style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 16),
                    ),
                  )
                      : SingleChildScrollView(
                    child: Column(
                      children: [

                        // Weather Card
                        WeatherCard(
                          weather: _weatherData!,
                        ),

                        const SizedBox(height: 20),

                        // Weather Details Card
                        WeatherDetailsCard(
                          weather: _weatherData!,
                        ),

                        const SizedBox(height: 25),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _saveToFirebase,
                            icon: const Icon(
                              Icons.favorite,
                              color: Colors.red,
                            ),
                            label: const Text(
                              "Save to Cloud Favorites",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: const Color(0xFF2980B9),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}