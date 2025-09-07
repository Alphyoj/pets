import 'package:hospital_management/models/pet.dart';
import 'package:hospital_management/controllers/db_controller.dart';

class PetController {
  final DBController _dbController = DBController();

  Future<int> addPet(Pet pet) async {
    return await _dbController.insert('pets', pet.toMap());
  }

  Future<List<Pet>> getPets() async {
    final List<Map<String, dynamic>> maps = await _dbController.query('pets');
    return List.generate(maps.length, (i) {
      return Pet.fromMap(maps[i]);
    });
  }

  Future<List<Pet>> getPetsByOwner(int ownerId) async {
    final List<Map<String, dynamic>> maps = await _dbController.query(
      'pets',
      where: 'ownerId = ?',
      whereArgs: [ownerId],
    );
    return List.generate(maps.length, (i) {
      return Pet.fromMap(maps[i]);
    });
  }

  Future<Pet?> getPet(int id) async {
    final List<Map<String, dynamic>> maps = await _dbController.query(
      'pets',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Pet.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updatePet(Pet pet) async {
    return await _dbController.update(
      'pets',
      pet.toMap(),
      where: 'id = ?',
      whereArgs: [pet.id],
    );
  }

  Future<int> deletePet(int id) async {
    return await _dbController.delete(
      'pets',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}