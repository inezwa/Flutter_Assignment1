import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/firebase_service.dart';
import '../services/weather_service.dart';

class FavoritesScreen extends StatelessWidget {
  Future<Map<String, dynamic>?> _loadWeather(String city) async {
    return await WeatherService.fetchWeather(city);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFDAD7CD),
      appBar: AppBar(
        title: Text("Favorite Cities"),
        backgroundColor: Color(0xFF344E41),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirestoreService.getFavoriteCities(),
        builder: (context, snapshot) {
          if (!snapshot.hasData)
            return Center(child: CircularProgressIndicator());

          final docs = snapshot.data!.docs;

          return ListView.builder(
            padding: EdgeInsets.all(12),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final city = docs[index]['name'];
              return FutureBuilder<Map<String, dynamic>?>(
                future: _loadWeather(city),
                builder: (context, weatherSnapshot) {
                  if (!weatherSnapshot.hasData) {
                    return Card(child: ListTile(title: Text(city)));
                  }

                  final data = weatherSnapshot.data!;
                  return Card(
                    margin: EdgeInsets.only(bottom: 12),
                    color: Color(0xFFA3B18A),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      title: Text(
                        '${data['name']} - ${data['main']['temp']}°C',
                        style: TextStyle(
                          color: Color(0xFF344E41),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(data['weather'][0]['description']),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.delete,
                          color: const Color.fromARGB(255, 123, 30, 30),
                        ),
                        onPressed: () => FirestoreService.removeCity(city),
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
