import 'package:firebase_database/firebase_database.dart';

class CarParking {
  String key;
  String name;
  String status;

  CarParking(this.name, this.status);

  CarParking.fromSnapshot(DataSnapshot snapshot) :
        key = snapshot.key,
        name = (snapshot.value is Map && snapshot.value["name"] is String)
            ? snapshot.value["name"]
            : '',
        status = (snapshot.value is Map && snapshot.value["status"] is String)
            ? snapshot.value["status"]
            : '';

  toJson() {
    return {
      "name": name,
      "status": status,
    };
  }
}