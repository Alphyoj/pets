class Pet {
  int? id;
  String name;
  String type;
  String breed;
  int age;
  String gender;
  String? photoPath;
  int ownerId;

  Pet({
    this.id,
    required this.name,
    required this.type,
    required this.breed,
    required this.age,
    required this.gender,
    this.photoPath,
    required this.ownerId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'breed': breed,
      'age': age,
      'gender': gender,
      'photoPath': photoPath,
      'ownerId': ownerId,
    };
  }

  factory Pet.fromMap(Map<String, dynamic> map) {
    return Pet(
      id: map['id'],
      name: map['name'],
      type: map['type'],
      breed: map['breed'],
      age: map['age'],
      gender: map['gender'],
      photoPath: map['photoPath'],
      ownerId: map['ownerId'],
    );
  }
}