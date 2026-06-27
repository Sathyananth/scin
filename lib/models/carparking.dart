import 'package:firebase_database/firebase_database.dart';

import 'package:swdc_in/models/base_item.dart';

class CarParking extends BaseItem {
  CarParking(String name, String status) : super(name, status);

  CarParking.fromSnapshot(DataSnapshot snapshot) : super.fromSnapshot(snapshot);
}
