class Medication {
  final int id;
  final int petId;
  final String name;
  final String dosage;
  final String frequency;

  Medication({required this.id, required this.petId, required this.name, required this.dosage, required this.frequency});

  factory Medication.fromJson(Map<String, dynamic> json) {
    return Medication(
      id: json['id'],
      petId: json['pet_id'],
      name: json['name'],
      dosage: json['dosage'],
      frequency: json['frequency'],
    );
  }
}
