import 'package:firebase_database/firebase_database.dart';

class CarParking {
  String key;
  String name;
  String status;

  CarParking(this.name, this.status, {this.key = ''});

  CarParking.fromSnapshot(DataSnapshot snapshot)
      : key = snapshot.key ?? '',
        name = (snapshot.value as Map?)?["name"] ?? '',
        status = (snapshot.value as Map?)?["status"] ?? '';

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "status": status,
    };
  }
}
