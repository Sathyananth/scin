import 'package:firebase_database/firebase_database.dart';

class Room {
  String key;
  String name;
  String status;

  Room(this.name, this.status, {this.key = ''});

  Room.fromSnapshot(DataSnapshot snapshot)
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
