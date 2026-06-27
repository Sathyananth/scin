import 'package:firebase_database/firebase_database.dart';

class Room {
  String key;
  String name;
  String status;

  Room(this.name, this.status);

  Room.fromSnapshot(DataSnapshot snapshot) :
        key = snapshot.key,
        name = (snapshot.value is Map) ? (snapshot.value["name"] ?? 'Unknown') : 'Unknown',
        status = (snapshot.value is Map) ? (snapshot.value["status"] ?? 'unknown') : 'unknown';

  toJson() {
    return {
      "name": name,
      "status": status,
    };
  }
}