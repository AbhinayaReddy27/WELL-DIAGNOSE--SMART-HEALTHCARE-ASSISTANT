import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class InteractionScreen extends StatefulWidget {
  const InteractionScreen({super.key});

  @override
  _InteractionScreenState createState() => _InteractionScreenState();
}

class _InteractionScreenState extends State<InteractionScreen> {
  List<Map<String, dynamic>> _doctorList = [];
  bool _isLoading = false;
  String _errorMessage = '';

  // Function to fetch doctors using the Google Places API
  Future<void> searchDoctorsByArea(String area) async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
      _doctorList.clear();
    });

    final url = Uri.parse(
        'https://maps.googleapis.com/maps/api/place/textsearch/json?query=doctors+in+$area&key=AIzaSyBPk2i5hxX6QognnJw8kmEFNUUTFXS-NEw');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['results'] != null) {
          setState(() {
            _doctorList = List<Map<String, dynamic>>.from(data['results']);
          });
        } else {
          setState(() {
            _errorMessage = 'No doctors found in this area.';
          });
        }
      } else {
        setState(() {
          _errorMessage = 'Failed to load data. Please try again.';
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'An error occurred: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Doctor Finder'),
        backgroundColor: Colors.pinkAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Search for doctors in your area:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            TextField(
              onSubmitted: searchDoctorsByArea,
              decoration: InputDecoration(
                hintText: "e.g., New York City",
                prefixIcon: const Icon(Icons.location_on),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                filled: true,
                fillColor: Colors.pink[50],
              ),
            ),
            const SizedBox(height: 20),
            if (_isLoading)
              const Center(child: CircularProgressIndicator())
            else if (_errorMessage.isNotEmpty)
              Center(child: Text(_errorMessage))
            else if (_doctorList.isEmpty)
              const Center(child: Text("No results found"))
            else
              Expanded(
                child: ListView.builder(
                  itemCount: _doctorList.length,
                  itemBuilder: (context, index) {
                    final doctor = _doctorList[index];
                    return Card(
                      color: Colors.pink[100],
                      child: ListTile(
                        title: Text(doctor['name'] ?? 'No Name'),
                        subtitle:
                            Text(doctor['formatted_address'] ?? 'No Address'),
                        trailing: Text(doctor['rating'] != null
                            ? 'Rating: ${doctor['rating']}'
                            : 'N/A'),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
