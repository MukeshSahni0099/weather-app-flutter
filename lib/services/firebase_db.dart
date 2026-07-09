import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseDbService {
  final CollectionReference _favorites = FirebaseFirestore.instance.collection('favorites');

  Future<void> saveFavoriteCity(String cityName, double temp) async {
    await _favorites.add({
      'cityName': cityName,
      'temperature': temp,
      'savedAt': Timestamp.now(),
    });
  }
}