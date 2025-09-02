import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DiagnosisController with ChangeNotifier {
  final List<String> _symptoms = [];
  List<String> _availableSymptoms = [];

  List<String> get symptoms => _symptoms;
  List<String> get availableSymptoms => _availableSymptoms;

  // Load symptoms data from a local file
  Future<void> loadSymptomsData() async {
    try {
      final String response =
          await rootBundle.loadString('assets/symptoms_data.txt');
      final List<dynamic> data = jsonDecode(response);
      _availableSymptoms = List<String>.from(data);
      notifyListeners();
    } catch (e) {
      print("Error loading symptoms data: $e");
    }
  }

  // Add a symptom if it's available in the list
  void addSymptom(String symptom) {
    if (_availableSymptoms.contains(symptom) && !_symptoms.contains(symptom)) {
      _symptoms.add(symptom);
      notifyListeners();
    }
  }

  // Clear the symptoms list
  void clearSymptoms() {
    _symptoms.clear();
    notifyListeners();
  }

  // Get a simulated diagnosis based on the entered symptoms
  String getDiagnosis() {
    if (_symptoms.isEmpty) {
      return "Please enter symptoms to get a diagnosis.";
    }
    if (_symptoms.contains('fever') && _symptoms.contains('cough')) {
      return "You might have the flu.";
    }
    return "Diagnosis not available. Please consult a doctor.";
  }
}
