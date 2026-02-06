import 'package:flutter/material.dart';
import '../models/medication.dart';

class MedicationCard extends StatelessWidget {
  final Medication medication;
  const MedicationCard({super.key, required this.medication});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(medication.name),
      subtitle: Text("${medication.dosage}, ${medication.frequency}"),
    );
  }
}
