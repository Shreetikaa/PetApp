import 'package:flutter/material.dart';
import '../models/appointment.dart';

class AppointmentCard extends StatelessWidget {
  final Appointment appointment;
  const AppointmentCard({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(appointment.description),
      subtitle: Text("Date: ${appointment.date}"),
    );
  }
}
