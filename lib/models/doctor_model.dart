class Doctor {
  final int doctorId;
  final String doctorName;
  final String specialization;
  final int experienceYears;
  final String hospital;
  final int consultationFee;
  final double rating;

  Doctor({
    required this.doctorId,
    required this.doctorName,
    required this.specialization,
    required this.experienceYears,
    required this.hospital,
    required this.consultationFee,
    required this.rating,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      doctorId: json['doctor_id'],
      doctorName: json['doctor_name'],
      specialization: json['specialization'],
      experienceYears: json['experience_years'],
      hospital: json['hospital'],
      consultationFee: json['consultation_fee'],
      rating: (json['rating']).toDouble(),
    );
  }
}