import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/prescription_controller.dart'; // Import your PrescriptionController

class PrescriptionScreen extends StatefulWidget {
  const PrescriptionScreen({super.key});

  @override
  _PrescriptionScreenState createState() => _PrescriptionScreenState();
}

class _PrescriptionScreenState extends State<PrescriptionScreen> {
  @override
  void initState() {
    super.initState();
    // Load medication data when the screen is initialized
    Provider.of<PrescriptionController>(context, listen: false)
        .loadMedicationsData();
  }

  @override
  Widget build(BuildContext context) {
    // Watch for changes in PrescriptionController
    final controller = Provider.of<PrescriptionController>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Medication Search'),
        backgroundColor: Colors.lightBlueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Enter medication name:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            TextField(
              onSubmitted: (value) {
                final result = controller.searchMedication(value);
                if (result != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Found: ${result.medicationName}")),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Medication not found.")),
                  );
                }
              },
              decoration: InputDecoration(
                hintText: "e.g., Dolo 650",
                prefixIcon: const Icon(Icons.medication),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                filled: true,
                fillColor: Colors.blue[50],
              ),
            ),
            const SizedBox(height: 20),
            // Display the medications data
            if (controller.medications.isNotEmpty) ...[
              Text(
                'Available Medications:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: controller.medications.length,
                  itemBuilder: (context, index) {
                    final medication = controller.medications[index];
                    return ListTile(
                      title: Text(medication.medicationName),
                      subtitle: Text(
                          '${medication.genericName}\nUses: ${medication.uses}\nDosage: ${medication.dosage}'),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
