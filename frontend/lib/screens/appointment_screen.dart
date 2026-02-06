import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/appointment.dart';
import '../widgets/appointment_card.dart';

class AppointmentScreen extends StatefulWidget {
  final int petId;
  final String petName;

  const AppointmentScreen({super.key, required this.petId, required this.petName});

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  late Future<List<Appointment>> appointments;
  final _formKey = GlobalKey<FormState>();
  final Map<String, dynamic> appointmentData = {};

  @override
  void initState() {
    super.initState();
    appointments = ApiService.getAppointments(widget.petId);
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


  void refresh() {
    setState(() {
      appointments = ApiService.getAppointments(widget.petId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Appointments - ${widget.petName}")),
      body: FutureBuilder<List<Appointment>>(
        future: appointments,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          return ListView(
            children: snapshot.data!.map((a) => AppointmentCard(appointment: a)).toList(),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          showDialog(
              context: context,
              builder: (_) => AlertDialog(
                    title: const Text("Add Appointment"),
                    content: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextFormField(
                            decoration: const InputDecoration(labelText: "Date"),
                            onSaved: (val) => appointmentData['date'] = val,
                            validator: (val) => val!.isEmpty ? "Enter date" : null,
                          ),
                          TextFormField(
                            decoration: const InputDecoration(labelText: "Description"),
                            onSaved: (val) => appointmentData['description'] = val,
                            validator: (val) => val!.isEmpty ? "Enter description" : null,
                          ),
                        ],
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Cancel"),
                      ),
                      ElevatedButton(
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            _formKey.currentState!.save();
                            appointmentData['pet_id'] = widget.petId;
                            await ApiService.addAppointment(appointmentData);
                            Navigator.pop(context);
                            refresh();
                          }
                        },
                        child: const Text("Add"),
                      ),
                    ],
                  ));
        },
      ),
    );
  }
}
