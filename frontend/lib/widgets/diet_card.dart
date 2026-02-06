import 'package:flutter/material.dart';
import '../models/diet.dart';

class DietCard extends StatelessWidget {
  final Diet diet;
  const DietCard({super.key, required this.diet});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(diet.dietInfo),
    );
  }
}
