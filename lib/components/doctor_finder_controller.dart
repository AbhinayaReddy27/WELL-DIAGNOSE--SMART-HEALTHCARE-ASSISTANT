import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DoctorFinderController with ChangeNotifier {
  List<Map<String, String>> _doctorList = [];
  List<Map<String, String>> get doctorList => _doctorList;

  // Fetch doctors/hospitals based on user-entered area using Google Places API
  Future<void> fetchDoctors(String area) async {
    const String apiKey = 'YOUR_GOOGLE_PLACES_API_KEY';
    final String apiUrl =
        'https://maps.googleapis.com/maps/api/place/textsearch/json?query=doctor+in+$area&key=$apiKey';

    final response = await http.get(Uri.parse(apiUrl));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      // Process API response to store doctors' info
      _doctorList = [];
      for (var result in data['results']) {
        _doctorList.add({
          'name': result['name'],
          'address': result['formatted_address'],
          'rating': result['rating']?.toString() ?? "N/A",
        });
      }
      notifyListeners();
    } else {
      throw Exception('Failed to load doctor data');
    }
  }

  // Search for doctors in the given area
  void searchDoctorsByArea(String area) {
    fetchDoctors(area);
  }
}
