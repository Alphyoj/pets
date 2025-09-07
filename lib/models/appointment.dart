import 'package:intl/intl.dart';

class Appointment {
  int? id;
  int petId;
  DateTime dateTime;
  String reason;

  Appointment({
    this.id,
    required this.petId,
    required this.dateTime,
    required this.reason,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'petId': petId,
      'dateTime': dateTime.toIso8601String(),
      'reason': reason,
    };
  }

  factory Appointment.fromMap(Map<String, dynamic> map) {
    return Appointment(
      id: map['id'],
      petId: map['petId'],
      dateTime: DateTime.parse(map['dateTime']),
      reason: map['reason'],
    );
  }

  String get formattedDate {
    return DateFormat('MMM dd, yyyy - HH:mm').format(dateTime);
  }
}