import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/diet.dart';
import '../widgets/diet_card.dart';

class DietScreen extends StatefulWidget {
  final int petId;
  final String petName;

  const DietScreen({super.key, required this.petId, required this.petName});

  @override
  State<DietScreen> createState() => _DietScreenState();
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


class _DietScreenState extends State<DietScreen> {
  late Future<List<Diet>> diets;
  final _formKey = GlobalKey<FormState>();
  final Map<String, dynamic> dietData = {};

  @override
  void initState() {
    super.initState();
    diets = ApiService.getDiet(widget.petId);
  }

  void refresh() {
    setState(() {
      diets = ApiService.getDiet(widget.petId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Diet - ${widget.petName}")),
      body: FutureBuilder<List<Diet>>(
        future: diets,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          return ListView(
            children: snapshot.data!.map((d) => DietCard(diet: d)).toList(),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          showDialog(
              context: context,
              builder: (_) => AlertDialog(
                    title: const Text("Add Diet Info"),
                    content: Form(
                      key: _formKey,
                      child: TextFormField(
                        decoration: const InputDecoration(labelText: "Diet Info"),
                        onSaved: (val) => dietData['diet_info'] = val,
                        validator: (val) => val!.isEmpty ? "Enter diet info" : null,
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
                              dietData['pet_id'] = widget.petId;
                              await ApiService.addDiet(dietData);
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
