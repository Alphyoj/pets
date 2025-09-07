import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hospital_management/controllers/pet_controller.dart';
import 'package:hospital_management/controllers/treatment_controller.dart';
import 'package:hospital_management/models/pet.dart';
import 'package:hospital_management/models/treatment.dart';

class TreatmentFormView extends StatefulWidget {
  final Treatment? treatment;

  const TreatmentFormView({super.key, this.treatment});

  @override
  State<TreatmentFormView> createState() => _TreatmentFormViewState();
}

class _TreatmentFormViewState extends State<TreatmentFormView> {
  final _formKey = GlobalKey<FormState>();
  final _descriptionController = TextEditingController();
  final _medicinesController = TextEditingController();
  final TreatmentController _treatmentController = TreatmentController();
  final PetController _petController = PetController();

  DateTime _selectedDate = DateTime.now();
  int? _selectedPetId;
  List<Pet> pets = [];

  @override
  void initState() {
    super.initState();
    _loadPets();
    if (widget.treatment != null) {
      _descriptionController.text = widget.treatment!.description;
      _medicinesController.text = widget.treatment!.medicines;
      _selectedDate = widget.treatment!.date;
      _selectedPetId = widget.treatment!.petId;
    }
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _medicinesController.dispose();
    super.dispose();
  }

  Future<void> _loadPets() async {
    pets = await _petController.getPets();
    setState(() {});
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _saveTreatment() async {
    if (_formKey.currentState!.validate()) {
      final treatment = Treatment(
        id: widget.treatment?.id,
        petId: _selectedPetId!,
        date: _selectedDate,
        description: _descriptionController.text,
        medicines: _medicinesController.text,
      );

      if (widget.treatment == null) {
        await _treatmentController.addTreatment(treatment);
      } else {
        await _treatmentController.updateTreatment(treatment);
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
          widget.treatment == null ? 'Add Treatment' : 'Edit Treatment',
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
              // Pet Dropdown
              DropdownButtonFormField<int>(
                value: _selectedPetId,
                decoration: InputDecoration(
                  labelText: 'Pet',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                items: pets
                    .map((pet) => DropdownMenuItem(
                          value: pet.id,
                          child: Text(pet.name),
                        ))
                    .toList(),
                onChanged: (value) => setState(() => _selectedPetId = value),
                validator: (value) => value == null ? 'Please select a pet' : null,
              ),
              const SizedBox(height: 16),

             
              TextFormField(
                readOnly: true,
                controller: TextEditingController(
                  text:
                      "${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}",
                ),
                decoration: InputDecoration(
                  labelText: "Date",
                  suffixIcon: const Icon(Icons.calendar_today),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onTap: _selectDate,
              ),
              const SizedBox(height: 16),

             
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: "Description",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Please enter a description' : null,
              ),
              const SizedBox(height: 16),

              
              TextFormField(
                controller: _medicinesController,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: "Medicines",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Please enter medicines' : null,
              ),
              const SizedBox(height: 20),

              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _saveTreatment,
                  icon: const Icon(Icons.save),
                  label: const Text("Save"),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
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
