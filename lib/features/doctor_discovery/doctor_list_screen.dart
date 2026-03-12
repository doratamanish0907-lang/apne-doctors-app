import 'package:flutter/material.dart';
import '../../repositories/doctor_repository.dart';
import '../../models/doctor_model.dart';
import 'doctor_profile_screen.dart';

class DoctorListScreen extends StatefulWidget {
  const DoctorListScreen({super.key});

  @override
  State<DoctorListScreen> createState() => _DoctorListScreenState();
}

class _DoctorListScreenState extends State<DoctorListScreen> {

  List<Doctor> allDoctors = [];
  List<Doctor> filteredDoctors = [];

  @override
  void initState() {
    super.initState();
    loadDoctors();
  }

  Future<void> loadDoctors() async {

    final doctors = await DoctorRepository().getDoctors();

    setState(() {
      allDoctors = doctors;
      filteredDoctors = doctors;
    });
  }

  void searchDoctors(String query) {

    final results = allDoctors.where((doctor) {
      return doctor.specialization
          .toLowerCase()
          .contains(query.toLowerCase());
    }).toList();

    setState(() {
      filteredDoctors = results;
    });
  }

  void sortDoctors(String type) {

    setState(() {

      if (type == "rating") {
        filteredDoctors.sort((a, b) => b.rating.compareTo(a.rating));
      }

      if (type == "fee") {
        filteredDoctors.sort(
          (a, b) => a.consultationFee.compareTo(b.consultationFee),
        );
      }

    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Find Doctors"),
      ),

      body: Column(
        children: [

          const SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Search by specialization",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: searchDoctors,
            ),
          ),

          const SizedBox(height: 10),

          DropdownButton<String>(
            hint: const Text("Sort Doctors"),
            items: const [
              DropdownMenuItem(
                value: "rating",
                child: Text("Sort by Rating"),
              ),
              DropdownMenuItem(
                value: "fee",
                child: Text("Sort by Consultation Fee"),
              ),
            ],
            onChanged: (value) {
              if (value != null) {
                sortDoctors(value);
              }
            },
          ),

          const SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              itemCount: filteredDoctors.length,
              itemBuilder: (context, index) {

                final doctor = filteredDoctors[index];

                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),

                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: ListTile(

                      leading: const CircleAvatar(
                        backgroundColor: Colors.blue,
                        child: Icon(
                          Icons.local_hospital,
                          color: Colors.white,
                        ),
                      ),

                      title: Text(
                        doctor.doctorName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text("Specialization: ${doctor.specialization}"),
                          Text("Hospital: ${doctor.hospital}"),
                          Text("Experience: ${doctor.experienceYears} years"),
                          Text("Fee: ₹${doctor.consultationFee}"),
                          Text("Rating: ⭐ ${doctor.rating}"),

                        ],
                      ),

                      onTap: () {

                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            transitionDuration: const Duration(milliseconds: 300),

                            pageBuilder: (_, __, ___) =>
                                DoctorProfileScreen(doctor: doctor),

                            transitionsBuilder: (_, animation, __, child) {
                              return FadeTransition(
                                opacity: animation,
                                child: child,
                              );
                            },
                          ),
                        );

                      },

                    ),
                  ),
                );

              },
            ),
          ),

        ],
      ),
    );
  }
}