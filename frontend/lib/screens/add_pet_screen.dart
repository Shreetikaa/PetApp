import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AddPetScreen extends StatefulWidget {
  const AddPetScreen({super.key});

  @override
  State<AddPetScreen> createState() => _AddPetScreenState();
}

class _AddPetScreenState extends State<AddPetScreen> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, dynamic> petData = {};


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


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Pet")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: "Name"),
                onSaved: (val) => petData['name'] = val,
                validator: (val) => val!.isEmpty ? "Enter name" : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "Breed"),
                onSaved: (val) => petData['breed'] = val,
                validator: (val) => val!.isEmpty ? "Enter breed" : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "Age"),
                keyboardType: TextInputType.number,
                onSaved: (val) => petData['age'] = int.parse(val!),
                validator: (val) => val!.isEmpty ? "Enter age" : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "Weight"),
                keyboardType: TextInputType.number,
                onSaved: (val) => petData['weight'] = int.parse(val!),
                validator: (val) => val!.isEmpty ? "Enter weight" : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "Allergies"),
                onSaved: (val) => petData['allergies'] = val ?? "",
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                child: const Text("Add Pet"),
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    await ApiService.addPet(petData);
                    Navigator.pop(context);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
