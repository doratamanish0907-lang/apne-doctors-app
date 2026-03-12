import 'package:flutter/material.dart';
import '../features/doctor_discovery/doctor_list_screen.dart';
import '../features/doctor_discovery/symptom_checker_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  Widget buildCard(
      BuildContext context, String title, IconData icon, Widget screen) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => screen),
        );
      },
      child: Card(
        elevation: 4,
        margin: const EdgeInsets.all(12),
        child: SizedBox(
          height: 120,
          width: double.infinity,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40),
              const SizedBox(width: 20),
              Text(
                title,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ApneDoctors Dashboard"),
      ),
      body: ListView(
        children: [
          buildCard(
            context,
            "Find Doctor",
            Icons.local_hospital,
            const DoctorListScreen(),
          ),

          buildCard(
            context,
            "Symptom Checker",
            Icons.health_and_safety,
            const SymptomCheckerScreen(),
          ),
        ],
      ),
    );
  }
}