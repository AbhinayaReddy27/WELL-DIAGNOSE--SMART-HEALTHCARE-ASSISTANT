import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/prescription_controller.dart'; // Import PrescriptionController
import 'controllers/diagnosis_controller.dart'; // Import DiagnosisController
import 'home_screen.dart'; // Your home screen widget
import 'diagnosis_screen.dart'; // Your Diagnosis screen widget
import 'prescription_screen.dart'; // Your Prescription screen widget
import 'interaction_screen.dart'; // Your Interaction screen widget

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
            create: (_) =>
                PrescriptionController()), // Provide PrescriptionController
        ChangeNotifierProvider(
            create: (_) =>
                DiagnosisController()), // Provide DiagnosisController
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Well Diagnose App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: HomeScreen(), // Home screen is the initial screen
      routes: {
        '/diagnosis': (context) => DiagnosisScreen(), // Diagnosis route
        '/prescription': (context) =>
            PrescriptionScreen(), // Prescription route
        '/interaction': (context) => InteractionScreen(), // Interaction route
      },
    );
  }
}
