import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/medication.dart';
import '../widgets/medication_card.dart';

class MedicationScreen extends StatefulWidget {
  final int petId;
  final String petName;

  const MedicationScreen({super.key, required this.petId, required this.petName});

  @override
  State<MedicationScreen> createState() => _MedicationScreenState();
}

class _MedicationScreenState extends State<MedicationScreen> {
  late Future<List<Medication>> medications;
  final _formKey = GlobalKey<FormState>();
  final Map<String, dynamic> medData = {};

  @override
  void initState() {
    super.initState();
    medications = ApiService.getMedications(widget.petId);
  }

  void refresh() {
    setState(() {
      medications = ApiService.getMedications(widget.petId);
    });
  }
  TextButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VetConsultationScreen(petName: pet.name),
      ),
    );
  },
  child: const Text("Consult Vet"),
),

await NotificationService.showReminder(
  "Medication Reminder",
  "${medData['name']} for ${widget.petName} added!",
);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Medications - ${widget.petName}")),
      body: FutureBuilder<List<Medication>>(
        future: medications,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          return ListView(
            children: snapshot.data!.map((m) => MedicationCard(medication: m)).toList(),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          showDialog(
              context: context,
              builder: (_) => AlertDialog(
                    title: const Text("Add Medication"),
                    content: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextFormField(
                            decoration: const InputDecoration(labelText: "Name"),
                            onSaved: (val) => medData['name'] = val,
                            validator: (val) => val!.isEmpty ? "Enter name" : null,
                          ),
                          TextFormField(
                            decoration: const InputDecoration(labelText: "Dosage"),
                            onSaved: (val) => medData['dosage'] = val,
                            validator: (val) => val!.isEmpty ? "Enter dosage" : null,
                          ),
                          TextFormField(
                            decoration: const InputDecoration(labelText: "Frequency"),
                            onSaved: (val) => medData['frequency'] = val,
                            validator: (val) => val!.isEmpty ? "Enter frequency" : null,
                          ),
                        ],
                      ),
                    ),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Cancel")),
                      ElevatedButton(
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              _formKey.currentState!.save();
                              medData['pet_id'] = widget.petId;
                              await ApiService.addMedication(medData);
                              Navigator.pop(context);
                              refresh();
                            }
                          },
                          child: const Text("Add")),
                    ],
                  ));
        },
      ),
    );
  }
}
