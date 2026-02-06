import 'package:flutter/material.dart';
import '../models/pet.dart';

class PetCard extends StatelessWidget {
  final Pet pet;
  const PetCard({super.key, required this.pet});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(pet.name),
      subtitle: Text("${pet.breed}, Age: ${pet.age}, Weight: ${pet.weight}kg"),
    );
  }
}
