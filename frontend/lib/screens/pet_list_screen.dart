import 'package:flutter/material.dart';
import '../models/pet.dart';
import '../services/api_service.dart';
import 'add_pet_screen.dart';
import '../widgets/pet_card.dart';
import 'appointment_screen.dart';
import 'diet_screen.dart';
import 'medication_screen.dart';

class PetListScreen extends StatefulWidget {
  const PetListScreen({super.key});

  @override
  State<PetListScreen> createState() => _PetListScreenState();
}

class _PetListScreenState extends State<PetListScreen> {
  late Future<List<Pet>> pets;

  @override
  void initState() {
    super.initState();
    pets = ApiService.getPets();
  }

  void refresh() {
    setState(() {
      pets = ApiService.getPets();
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


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Pets")),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => const AddPetScreen()));
          refresh();
        },
      ),
      body: FutureBuilder<List<Pet>>(
        future: pets,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          if (snapshot.data!.isEmpty) return const Center(child: Text("No pets added yet"));
          return ListView(
            children: snapshot.data!.map((pet) => Column(
              children: [
                PetCard(pet: pet),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    TextButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => AppointmentScreen(petId: pet.id, petName: pet.name)));
                        },
                        child: const Text("Appointments")),
                    TextButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => DietScreen(petId: pet.id, petName: pet.name)));
                        },
                        child: const Text("Diet")),
                    TextButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => MedicationScreen(petId: pet.id, petName: pet.name)));
                        },
                        child: const Text("Medication")),
                  ],
                ),
                const Divider()
              ],
            )).toList(),
          );
        },
      ),
    );
  }
}
