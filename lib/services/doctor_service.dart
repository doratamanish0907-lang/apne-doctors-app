import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/doctor_model.dart';

class DoctorService {

  Future<List<Doctor>> fetchDoctors() async {

    final data = await rootBundle.loadString('assets/data/doctors.json');

    final List jsonResult = json.decode(data);

    return jsonResult.map((e) => Doctor.fromJson(e)).toList();
  }
}