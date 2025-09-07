import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hospital_management/controllers/owner_controller.dart';
import 'package:hospital_management/controllers/pet_controller.dart';
import 'package:hospital_management/models/owner.dart';
import 'package:hospital_management/models/pet.dart';
import 'package:hospital_management/utils/image_utils.dart';

class PetFormView extends StatefulWidget {
  final Pet? pet;

  const PetFormView({super.key, this.pet});

  @override
  State<PetFormView> createState() => _PetFormViewState();
}

class _PetFormViewState extends State<PetFormView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _breedController = TextEditingController();
  final _ageController = TextEditingController();
  final PetController _petController = PetController();
  final OwnerController _ownerController = OwnerController();

  String? _selectedType;
  String? _selectedGender;
  int? _selectedOwnerId;
  String? _photoPath;
  List<Owner> owners = [];
  bool isLoadingOwners = true;

  final List<String> petTypes = ['Dog', 'Cat', 'Bird', 'Rabbit', 'Other'];
  final List<String> genders = ['Male', 'Female'];

  @override
  void initState() {
    super.initState();
    _loadOwners();
    if (widget.pet != null) {
      _nameController.text = widget.pet!.name;
      _selectedType = widget.pet!.type;
      _breedController.text = widget.pet!.breed;
      _ageController.text = widget.pet!.age.toString();
      _selectedGender = widget.pet!.gender;
      _selectedOwnerId = widget.pet!.ownerId;
      _photoPath = widget.pet!.photoPath;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _breedController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  Future<void> _loadOwners() async {
    owners = await _ownerController.getOwners();
    setState(() {
      isLoadingOwners = false;
    });
  }

  Future<void> _pickImage() async {
    final image = await ImageUtils.pickImage();
    if (image != null) {
      setState(() {
        _photoPath = image.path;
      });
    }
  }

  Future<void> _savePet() async {
    if (_formKey.currentState!.validate()) {
      final pet = Pet(
        id: widget.pet?.id,
        name: _nameController.text,
        type: _selectedType!,
        breed: _breedController.text,
        age: int.parse(_ageController.text),
        gender: _selectedGender!,
        photoPath: _photoPath,
        ownerId: _selectedOwnerId!,
      );

      if (widget.pet == null) {
        await _petController.addPet(pet);
      } else {
        await _petController.updatePet(pet);
      }

      if (mounted) {
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.pet == null ? 'Add Pet' : 'Edit Pet',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Center(
                child: GestureDetector(
                  onTap: _pickImage,
                  child: CircleAvatar(
                    radius: 55,
                    backgroundImage:
                        _photoPath != null ? FileImage(File(_photoPath!)) : null,
                    child: _photoPath == null
                        ? const Icon(Icons.camera_alt, size: 40)
                        : null,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Please enter a name' : null,
              ),
              const SizedBox(height: 16),

             
              DropdownButtonFormField<String>(
                value: _selectedType,
                decoration: InputDecoration(
                  labelText: 'Type',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                items: petTypes
                    .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                    .toList(),
                onChanged: (value) => setState(() => _selectedType = value),
                validator: (value) =>
                    value == null ? 'Please select a type' : null,
              ),
              const SizedBox(height: 16),

             
              TextFormField(
                controller: _breedController,
                decoration: InputDecoration(
                  labelText: 'Breed',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Please enter a breed' : null,
              ),
              const SizedBox(height: 16),

           
              TextFormField(
                controller: _ageController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Age',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Please enter an age';
                  if (int.tryParse(value) == null) return 'Enter a valid number';
                  return null;
                },
              ),
              const SizedBox(height: 16),

           
              DropdownButtonFormField<String>(
                value: _selectedGender,
                decoration: InputDecoration(
                  labelText: 'Gender',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                items: genders
                    .map((gender) => DropdownMenuItem(value: gender, child: Text(gender)))
                    .toList(),
                onChanged: (value) => setState(() => _selectedGender = value),
                validator: (value) =>
                    value == null ? 'Please select a gender' : null,
              ),
              const SizedBox(height: 16),

             
              isLoadingOwners
                  ? const Center(child: CircularProgressIndicator())
                  : DropdownButtonFormField<int>(
                      value: _selectedOwnerId,
                      decoration: InputDecoration(
                        labelText: 'Owner',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      items: owners
                          .map((owner) => DropdownMenuItem(
                                value: owner.id,
                                child: Text(owner.name),
                              ))
                          .toList(),
                      onChanged: (value) => setState(() => _selectedOwnerId = value),
                      validator: (value) =>
                          value == null ? 'Please select an owner' : null,
                    ),
              const SizedBox(height: 20),

         
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _savePet,
                  icon: const Icon(Icons.save),
                  label: const Text("Save"),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
