import 'package:firebase_database/firebase_database.dart';

/// Base model for Firebase items that have a key, name, and status.
/// Both [Room] and [CarParking] share this identical structure.
class BaseItem {
  String key;
  String name;
  String status;

  BaseItem(this.name, this.status);

  BaseItem.fromSnapshot(DataSnapshot snapshot)
      : key = snapshot.key,
        name = snapshot.value["name"],
        status = snapshot.value["status"];

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "status": status,
    };
  }
}
