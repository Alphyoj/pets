import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hospital_management/controllers/owner_controller.dart';
import 'package:hospital_management/models/owner.dart';
import 'owner_form_view.dart';

class OwnerListView extends StatefulWidget {
  const OwnerListView({super.key});

  @override
  State<OwnerListView> createState() => _OwnerListViewState();
}

class _OwnerListViewState extends State<OwnerListView> {
  final OwnerController _controller = OwnerController();
  List<Owner> owners = [];

  @override
  void initState() {
    super.initState();
    _loadOwners();
  }

  Future<void> _loadOwners() async {
    owners = await _controller.getOwners();
    setState(() {});
  }

  void _navigateToOwnerForm({Owner? owner}) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OwnerFormView(owner: owner),
      ),
    );
    _loadOwners();
  }

  void _deleteOwner(int id) async {
    await _controller.deleteOwner(id);
    _loadOwners();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Owners',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
      ),
      body: owners.isEmpty
          ? Center(
              child: Text(
                'No owners found',
                style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: owners.length,
              itemBuilder: (context, index) {
                final owner = owners[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.shade100,
                      child: const Icon(Icons.person, color: Colors.blue),
                    ),
                    title: Text(
                      owner.name,
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      owner.phone,
                      style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[700]),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _navigateToOwnerForm(owner: owner),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteOwner(owner.id!),
                        ),
                      ],
                    ),
                    onTap: () {
                     
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToOwnerForm(),
        tooltip: 'Add Owner',
        child: const Icon(Icons.add),
      ),
    );
  }
}
