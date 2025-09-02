import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'medication_model.dart'; // Import your Medication model

class PrescriptionController with ChangeNotifier {
  List<Medication> _medications = [];

  List<Medication> get medications => _medications;

  // Load medications data from a local file
  Future<void> loadMedicationsData() async {
    try {
      final String response =
          await rootBundle.loadString('assets/medications_data.txt');
      final List<dynamic> data = jsonDecode(response);
      // Convert the loaded data into Medication objects
      _medications = data.map((item) {
        return Medication.fromMap(item);
      }).toList();
      notifyListeners();
    } catch (e) {
      print("Error loading medications data: $e");
    }
  }

  // Search for medication details and return a Medication object or null
  Medication? searchMedication(String medicationName) {
    return _medications.firstWhere(
      (medication) =>
          medication.medicationName.toLowerCase() ==
          medicationName.toLowerCase(),
      // return null if not found
    );
  }

  // Clear medication list
  void clearMedications() {
    _medications.clear();
    notifyListeners();
  }
}
