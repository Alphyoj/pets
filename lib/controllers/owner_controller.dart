import 'package:hospital_management/models/owner.dart';
import 'package:hospital_management/controllers/db_controller.dart';

class OwnerController {
  final DBController _dbController = DBController();

  Future<int> addOwner(Owner owner) async {
    return await _dbController.insert('owners', owner.toMap());
  }

  Future<List<Owner>> getOwners() async {
    final List<Map<String, dynamic>> maps = await _dbController.query('owners');
    return List.generate(maps.length, (i) {
      return Owner.fromMap(maps[i]);
    });
  }

  Future<Owner?> getOwner(int id) async {
    final List<Map<String, dynamic>> maps = await _dbController.query(
      'owners',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Owner.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateOwner(Owner owner) async {
    return await _dbController.update(
      'owners',
      owner.toMap(),
      where: 'id = ?',
      whereArgs: [owner.id],
    );
  }

  Future<int> deleteOwner(int id) async {
    return await _dbController.delete(
      'owners',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}