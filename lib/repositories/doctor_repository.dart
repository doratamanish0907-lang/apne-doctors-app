import '../models/doctor_model.dart';
import '../services/doctor_service.dart';

class DoctorRepository {

  final DoctorService service = DoctorService();

  Future<List<Doctor>> getDoctors() {
    return service.fetchDoctors();
  }
}