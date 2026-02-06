import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pet.dart';
import '../models/appointment.dart';
import '../models/diet.dart';
import '../models/medication.dart';

class ApiService {
  static const String baseUrl = "http://127.0.0.1:8000"; // change if using emulator

  // Pets
  static Future<List<Pet>> getPets() async {
    final response = await http.get(Uri.parse('$baseUrl/pets/'));
    final List data = jsonDecode(response.body);
    return data.map((e) => Pet.fromJson(e)).toList();
  }

  static Future<void> addPet(Map<String, dynamic> petData) async {
    await http.post(Uri.parse('$baseUrl/pets/'),
        headers: {"Content-Type": "application/json"}, body: jsonEncode(petData));
  }

  // Appointments
  static Future<List<Appointment>> getAppointments(int petId) async {
    final response = await http.get(Uri.parse('$baseUrl/appointments/$petId/'));
    final List data = jsonDecode(response.body);
    return data.map((e) => Appointment.fromJson(e)).toList();
  }

  static Future<void> addAppointment(Map<String, dynamic> appointmentData) async {
    await http.post(Uri.parse('$baseUrl/appointments/'),
        headers: {"Content-Type": "application/json"}, body: jsonEncode(appointmentData));
  }

  // Diet
  static Future<List<Diet>> getDiet(int petId) async {
    final response = await http.get(Uri.parse('$baseUrl/diet/$petId/'));
    final List data = jsonDecode(response.body);
    return data.map((e) => Diet.fromJson(e)).toList();
  }

  static Future<void> addDiet(Map<String, dynamic> dietData) async {
    await http.post(Uri.parse('$baseUrl/diet/'),
        headers: {"Content-Type": "application/json"}, body: jsonEncode(dietData));
  }

  // Medication
  static Future<List<Medication>> getMedications(int petId) async {
    final response = await http.get(Uri.parse('$baseUrl/medications/$petId/'));
    final List data = jsonDecode(response.body);
    return data.map((e) => Medication.fromJson(e)).toList();
  }

  static Future<void> addMedication(Map<String, dynamic> medData) async {
    await http.post(Uri.parse('$baseUrl/medications/'),
        headers: {"Content-Type": "application/json"}, body: jsonEncode(medData));
  }
}
