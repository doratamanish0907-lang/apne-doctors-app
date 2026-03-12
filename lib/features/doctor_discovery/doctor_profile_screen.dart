import 'package:flutter/material.dart';
import '../../models/doctor_model.dart';
import '../appointments/appointment_booking_screen.dart';
import '../prescriptions/prescription_screen.dart';

class DoctorProfileScreen extends StatelessWidget {

  final Doctor doctor;

  const DoctorProfileScreen({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(doctor.doctorName),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                doctor.doctorName,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "Specialization: ${doctor.specialization}",
                style: const TextStyle(fontSize: 16),
              ),

              Text(
                "Hospital: ${doctor.hospital}",
                style: const TextStyle(fontSize: 16),
              ),

              Text(
                "Experience: ${doctor.experienceYears} years",
                style: const TextStyle(fontSize: 16),
              ),

              Text(
                "Consultation Fee: ₹${doctor.consultationFee}",
                style: const TextStyle(fontSize: 16),
              ),

              Text(
                "Rating: ⭐ ${doctor.rating}",
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 40),

              Center(
                child: ElevatedButton(
                  onPressed: () {

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AppointmentBookingScreen(
                          doctor: doctor,
                        ),
                      ),
                    );

                  },
                  child: const Text("Book Appointment"),
                ),
              ),

              const SizedBox(height: 20),

              Center(
                child: ElevatedButton(
                  onPressed: () {

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PrescriptionScreen(),
                      ),
                    );

                  },
                  child: const Text("View Prescription"),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}