class Pet {
  final int id;
  final String name;
  final String breed;
  final int age;
  final int weight;
  final String allergies;

  Pet({required this.id, required this.name, required this.breed, required this.age, required this.weight, required this.allergies});

  factory Pet.fromJson(Map<String, dynamic> json) {
    return Pet(
      id: json['id'],
      name: json['name'],
      breed: json['breed'],
      age: json['age'],
      weight: json['weight'],
      allergies: json['allergies'],
    );
  }
}
