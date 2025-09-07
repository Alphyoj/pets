import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hospital_management/controllers/pet_controller.dart';
import 'package:hospital_management/models/pet.dart';
import 'pet_form_view.dart';

class PetListView extends StatefulWidget {
  const PetListView({super.key});

  @override
  State<PetListView> createState() => _PetListViewState();
}

class _PetListViewState extends State<PetListView> {
  final PetController _controller = PetController();
  List<Pet> pets = [];

  @override
  void initState() {
    super.initState();
    _loadPets();
  }

  Future<void> _loadPets() async {
    pets = await _controller.getPets();
    setState(() {});
  }

  void _navigateToPetForm({Pet? pet}) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PetFormView(pet: pet)),
    );
    _loadPets();
  }

  void _deletePet(int id) async {
    await _controller.deletePet(id);
    _loadPets();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pets", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        centerTitle: true,
      ),
      body: pets.isEmpty
          ? const Center(child: Text('No pets found'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: pets.length,
              itemBuilder: (context, index) {
                final pet = pets[index];
                return Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: pet.photoPath != null
                        ? CircleAvatar(
                            backgroundImage: FileImage(File(pet.photoPath!)),
                          )
                        : const CircleAvatar(
                            child: Icon(Icons.pets),
                          ),
                    title: Text(
                      pet.name,
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text("${pet.type} - ${pet.breed}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _navigateToPetForm(pet: pet),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deletePet(pet.id!),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _navigateToPetForm(),
        icon: const Icon(Icons.add),
        label: const Text("Add Pet"),
      ),
    );
  }
}
