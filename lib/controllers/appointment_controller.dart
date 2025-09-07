import 'package:hospital_management/models/appointment.dart';
import 'package:hospital_management/controllers/db_controller.dart';

class AppointmentController {
  final DBController _dbController = DBController();

  Future<int> addAppointment(Appointment appointment) async {
    return await _dbController.insert('appointments', appointment.toMap());
  }

  Future<List<Appointment>> getAppointments() async {
    final List<Map<String, dynamic>> maps = await _dbController.query('appointments');
    return List.generate(maps.length, (i) {
      return Appointment.fromMap(maps[i]);
    });
  }

  Future<List<Appointment>> getUpcomingAppointments() async {
    final now = DateTime.now();
    final List<Map<String, dynamic>> maps = await _dbController.query(
      'appointments',
      where: 'dateTime >= ?',
      whereArgs: [now.toIso8601String()],
    );
    return List.generate(maps.length, (i) {
      return Appointment.fromMap(maps[i]);
    });
  }

  Future<List<Appointment>> getAppointmentsByPet(int petId) async {
    final List<Map<String, dynamic>> maps = await _dbController.query(
      'appointments',
      where: 'petId = ?',
      whereArgs: [petId],
    );
    return List.generate(maps.length, (i) {
      return Appointment.fromMap(maps[i]);
    });
  }

  Future<Appointment?> getAppointment(int id) async {
    final List<Map<String, dynamic>> maps = await _dbController.query(
      'appointments',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Appointment.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateAppointment(Appointment appointment) async {
    return await _dbController.update(
      'appointments',
      appointment.toMap(),
      where: 'id = ?',
      whereArgs: [appointment.id],
    );
  }

  Future<int> deleteAppointment(int id) async {
    return await _dbController.delete(
      'appointments',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}