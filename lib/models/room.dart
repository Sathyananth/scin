import 'package:firebase_database/firebase_database.dart';

class Room {
  String key;
  String name;
  String status;

  Room(this.name, this.status);

  Room.fromSnapshot(DataSnapshot snapshot) :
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