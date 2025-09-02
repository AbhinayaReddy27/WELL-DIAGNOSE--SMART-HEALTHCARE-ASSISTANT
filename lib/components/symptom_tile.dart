import 'package:flutter/material.dart';

class SymptomTile extends StatelessWidget {
  final String symptomName;
  final VoidCallback onTap;

  const SymptomTile({
    super.key,
    required this.symptomName,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Search Box
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search for symptoms...",
              prefixIcon: const Icon(Icons.search),
              contentPadding: const EdgeInsets.symmetric(vertical: 12.0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide(color: Colors.grey[400]!),
              ),
              filled: true,
              fillColor: Colors.grey[200],
            ),
          ),
        ),
        // Symptom Tile
        GestureDetector(
          onTap: onTap,
          child: ListTile(
            leading: const Icon(Icons.local_hospital, color: Colors.redAccent),
            title: Text(
              symptomName,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: const Icon(Icons.arrow_forward_ios),
          ),
        ),
      ],
    );
  }
}
