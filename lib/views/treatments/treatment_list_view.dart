import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hospital_management/controllers/treatment_controller.dart';
import 'package:hospital_management/models/treatment.dart';
import 'treatment_form_view.dart';

class TreatmentListView extends StatefulWidget {
  const TreatmentListView({super.key});

  @override
  State<TreatmentListView> createState() => _TreatmentListViewState();
}

class _TreatmentListViewState extends State<TreatmentListView> {
  final TreatmentController _controller = TreatmentController();
  List<Treatment> treatments = [];

  @override
  void initState() {
    super.initState();
    _loadTreatments();
  }

  Future<void> _loadTreatments() async {
    treatments = await _controller.getTreatments();
    setState(() {});
  }

  void _navigateToTreatmentForm({Treatment? treatment}) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TreatmentFormView(treatment: treatment)),
    );
    _loadTreatments();
  }

  void _deleteTreatment(int id) async {
    await _controller.deleteTreatment(id);
    _loadTreatments();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Treatments", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        centerTitle: true,
      ),
      body: treatments.isEmpty
          ? const Center(child: Text('No treatments found'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: treatments.length,
              itemBuilder: (context, index) {
                final treatment = treatments[index];
                return Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    title: Text(
                      treatment.description,
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      "${treatment.formattedDate} - ${treatment.medicines}",
                      style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[600]),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _navigateToTreatmentForm(treatment: treatment),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteTreatment(treatment.id!),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _navigateToTreatmentForm(),
        icon: const Icon(Icons.add),
        label: const Text("Add Treatment"),
      ),
    );
  }
}
