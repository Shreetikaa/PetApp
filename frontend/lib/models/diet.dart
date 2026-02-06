class Diet {
  final int id;
  final int petId;
  final String dietInfo;

  Diet({required this.id, required this.petId, required this.dietInfo});

  factory Diet.fromJson(Map<String, dynamic> json) {
    return Diet(
      id: json['id'],
      petId: json['pet_id'],
      dietInfo: json['diet_info'],
    );
  }
}
