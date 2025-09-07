import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hospital_management/controllers/owner_controller.dart';
import 'package:hospital_management/models/owner.dart';

class OwnerFormView extends StatefulWidget {
  final Owner? owner;

  const OwnerFormView({super.key, this.owner});

  @override
  State<OwnerFormView> createState() => _OwnerFormViewState();
}

class _OwnerFormViewState extends State<OwnerFormView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final OwnerController _controller = OwnerController();

  @override
  void initState() {
    super.initState();
    if (widget.owner != null) {
      _nameController.text = widget.owner!.name;
      _phoneController.text = widget.owner!.phone;
      _addressController.text = widget.owner!.address;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _saveOwner() async {
    if (_formKey.currentState!.validate()) {
      final owner = Owner(
        id: widget.owner?.id,
        name: _nameController.text,
        phone: _phoneController.text,
        address: _addressController.text,
      );

      if (widget.owner == null) {
        await _controller.addOwner(owner);
      } else {
        await _controller.updateOwner(owner);
      }

      if (mounted) {
        Navigator.pop(context);
      }
    }
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      filled: true,
      fillColor: Colors.grey.shade100,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.owner == null ? 'Add Owner' : 'Edit Owner',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: _inputDecoration('Name', Icons.person),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Please enter a name' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _phoneController,
                decoration: _inputDecoration('Phone', Icons.phone),
                keyboardType: TextInputType.phone,
                validator: (value) => value == null || value.isEmpty
                    ? 'Please enter a phone number'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _addressController,
                decoration: _inputDecoration('Address', Icons.home),
                validator: (value) => value == null || value.isEmpty
                    ? 'Please enter an address'
                    : null,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _saveOwner,
                  icon: const Icon(Icons.save),
                  label: Text(
                    'Save',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                  ),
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
