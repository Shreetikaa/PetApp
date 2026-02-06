class Appointment {
  final int id;
  final int petId;
  final String date;
  final String description;

  Appointment({required this.id, required this.petId, required this.date, required this.description});

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      id: json['id'],
      petId: json['pet_id'],
      date: json['date'],
      description: json['description'],
    );
  }
}
