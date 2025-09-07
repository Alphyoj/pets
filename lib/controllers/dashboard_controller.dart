import 'package:hospital_management/controllers/pet_controller.dart';
import 'package:hospital_management/controllers/appointment_controller.dart';
import 'package:hospital_management/controllers/treatment_controller.dart';

class DashboardController {
  final PetController _petController = PetController();
  final AppointmentController _appointmentController = AppointmentController();
  final TreatmentController _treatmentController = TreatmentController();

  Future<int> getTotalPets() async {
    final pets = await _petController.getPets();
    return pets.length;
  }

  Future<int> getUpcomingAppointmentsCount() async {
    final appointments = await _appointmentController.getUpcomingAppointments();
    return appointments.length;
  }

  Future<List<Map<String, dynamic>>> getRecentTreatments() async {
    final treatments = await _treatmentController.getRecentTreatments();
    return treatments.map((treatment) {
      return {
        'id': treatment.id,
        'date': treatment.formattedDate,
        'description': treatment.description,
      };
    }).toList();
  }
}