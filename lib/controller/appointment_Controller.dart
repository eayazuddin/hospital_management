import 'package:collection/collection.dart';
import '../models/patient.dart';
import '../models/slot.dart';
import '../models/appointment.dart'; //

class DataRepository {
  final Map<String, Patient> _patients = {};
  final List<Appointment> _appointments = [];

  final List<Slot> _slots = [
    Slot(doctor: 'Dr. Aziz', time: '10:00'),
    Slot(doctor: 'Dr. Karim', time: '02:00'),
    Slot(doctor: 'Dr. Rakib', time: '04:00'),
    Slot(doctor: 'Dr. Hafiz', time: '08:00'),
    Slot(doctor: 'Dr. Sakib', time: '09:00'),
  ];

  int _nextAppointmentId = 1;

  // Patients
  void savePatient(Patient p) {
    _patients[p.id] = p;
  }

  Patient? getPatient(String id) => _patients[id];

  // Slots
  List<Slot> getAvailableSlots() => _slots.where((s) => s.available).toList();

  // Appointments
  List<Appointment> getAllAppointments() => _appointments;

  Appointment? bookAppointment(String patientId, String doctor, String time) {
    final slot = _slots.firstWhere(
          (s) => s.doctor == doctor && s.time == time && s.available,
      orElse: () => throw Exception('No slot available'),
    );

    slot.available = false;

    final patient = getPatient(patientId);

    final appointment = Appointment(
      id: _nextAppointmentId++,
      patientId: patientId,
      patientName: patient?.name,
      patientAge: patient?.age,
      doctor: doctor,
      time: time,
    );

    _appointments.add(appointment);
    return appointment;
  }

  void cancelAppointment(int id) {
    final appt = _appointments.firstWhere((a) => a.id == id);
    appt.status = 'Cancelled';

    final slot = _slots.firstWhereOrNull(
          (s) => s.doctor == appt.doctor && s.time == appt.time,
    );

    if (slot != null) slot.available = true;
  }
}
