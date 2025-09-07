import 'package:hospital_management/models/treatment.dart';
import 'package:hospital_management/controllers/db_controller.dart';

class TreatmentController {
  final DBController _dbController = DBController();

  Future<int> addTreatment(Treatment treatment) async {
    return await _dbController.insert('treatments', treatment.toMap());
  }

  Future<List<Treatment>> getTreatments() async {
    final List<Map<String, dynamic>> maps = await _dbController.query('treatments');
    return List.generate(maps.length, (i) {
      return Treatment.fromMap(maps[i]);
    });
  }

  Future<List<Treatment>> getTreatmentsByPet(int petId) async {
    final List<Map<String, dynamic>> maps = await _dbController.query(
      'treatments',
      where: 'petId = ?',
      whereArgs: [petId],
    );
    return List.generate(maps.length, (i) {
      return Treatment.fromMap(maps[i]);
    });
  }

  Future<List<Treatment>> getRecentTreatments() async {
    final List<Map<String, dynamic>> maps = await _dbController.query(
      'treatments',
      orderBy: 'date DESC',
      limit: 5,
    );
    return List.generate(maps.length, (i) {
      return Treatment.fromMap(maps[i]);
    });
  }

  Future<Treatment?> getTreatment(int id) async {
    final List<Map<String, dynamic>> maps = await _dbController.query(
      'treatments',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Treatment.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateTreatment(Treatment treatment) async {
    return await _dbController.update(
      'treatments',
      treatment.toMap(),
      where: 'id = ?',
      whereArgs: [treatment.id],
    );
  }

  Future<int> deleteTreatment(int id) async {
    return await _dbController.delete(
      'treatments',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}