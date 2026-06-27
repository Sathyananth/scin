import 'package:firebase_database/firebase_database.dart';

import 'package:swdc_in/models/base_item.dart';

class Room extends BaseItem {
  Room(String name, String status) : super(name, status);

  Room.fromSnapshot(DataSnapshot snapshot) : super.fromSnapshot(snapshot);
}
