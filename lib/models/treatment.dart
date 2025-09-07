import 'package:intl/intl.dart';

class Treatment {
  int? id;
  int petId;
  DateTime date;
  String description;
  String medicines;

  Treatment({
    this.id,
    required this.petId,
    required this.date,
    required this.description,
    required this.medicines,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'petId': petId,
      'date': date.toIso8601String(),
      'description': description,
      'medicines': medicines,
    };
  }

  factory Treatment.fromMap(Map<String, dynamic> map) {
    return Treatment(
      id: map['id'],
      petId: map['petId'],
      date: DateTime.parse(map['date']),
      description: map['description'],
      medicines: map['medicines'],
    );
  }

  String get formattedDate {
    return DateFormat('MMM dd, yyyy').format(date);
  }
}