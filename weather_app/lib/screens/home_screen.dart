import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/weather_service.dart';
import '../services/firebase_service.dart';
import 'favorites_screen.dart';
import '../auth/auth_service.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String city = '';
  Map<String, dynamic>? weatherData;
  bool isLoading = false;

  Future<void> searchWeather() async {
    if (city.trim().isEmpty) return;
    setState(() => isLoading = true);
    final data = await WeatherService.fetchWeather(city.trim());
    setState(() {
      weatherData = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser!;

    // Colors from your palette
    final bgColor = const Color(0xFF344E41);
    final cardColor = const Color(0xFF3A5A40);
    final accentColor = const Color(0xFF588157);
    final textColor = const Color(0xFFDAD7CD);
    final textLight = const Color(0xFFA3B18A);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: cardColor,
        title: Text('Weather App', style: TextStyle(color: textColor)),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite, color: textColor),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => FavoritesScreen()),
            ),
            tooltip: 'Favorites',
          ),
          IconButton(
            icon: Icon(Icons.logout, color: textColor),
            onPressed: () => AuthService.signOut(),
            tooltip: 'Logout',
          ),
        ],
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome, Rabina Dangol',
                style: TextStyle(
                  color: textColor,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                style: TextStyle(color: textColor),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: cardColor,
                  hintText: 'Enter city',
                  hintStyle: TextStyle(color: textLight),
                  labelText: 'City',
                  labelStyle: TextStyle(color: textLight),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: Icon(Icons.search, color: textLight),
                ),
                onChanged: (val) => city = val,
                onSubmitted: (_) => searchWeather(),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: searchWeather,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentColor,
                    foregroundColor: textColor, // Set text color here
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: const Text('Search'),
                ),
              ),
              const SizedBox(height: 32),
              if (isLoading)
                Center(child: CircularProgressIndicator(color: accentColor)),
              if (!isLoading && weatherData != null)
                _WeatherInfoCard(
                  weatherData: weatherData!,
                  accentColor: accentColor,
                  cardColor: cardColor,
                  textColor: textColor,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WeatherInfoCard extends StatelessWidget {
  final Map<String, dynamic> weatherData;
  final Color accentColor;
  final Color cardColor;
  final Color textColor;

  const _WeatherInfoCard({
    required this.weatherData,
    required this.accentColor,
    required this.cardColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final cityName = weatherData['name'] ?? '';
    final temp = weatherData['main']?['temp']?.toString() ?? '--';
    final description = weatherData['weather']?[0]?['description'] ?? '';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            cityName,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '$temp°C',
            style: TextStyle(
              fontSize: 54,
              fontWeight: FontWeight.bold,
              color: accentColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description[0].toUpperCase() + description.substring(1),
            style: TextStyle(fontSize: 20, color: textColor.withOpacity(0.8)),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () => FirestoreService.addCity(cityName),
            icon: Icon(Icons.favorite, color: Colors.white),
            label: Text("Add to Favorites"),
            style: ElevatedButton.styleFrom(
              backgroundColor: accentColor,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
