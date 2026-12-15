class Appointment {
  final int id;
  final String patientId;
  final String? patientName;
  final int? patientAge;
  final String doctor;
  final String time;
  String status;

  Appointment({
    this.patientName,
    this.patientAge,
    required this.id,
    required this.patientId,
    required this.doctor,
    required this.time,
    this.status = 'Confirmed',
  });
}
