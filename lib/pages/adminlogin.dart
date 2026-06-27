import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

import 'package:swdc_in/models/room.dart';
import 'package:swdc_in/shared/firebase_list_page.dart';

class AdminLoginRoute extends StatefulWidget {

  AdminLoginRoute({Key key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => new _AdminLoginPageState();
}

class _AdminLoginPageState
    extends FirebaseListPageState<Room, AdminLoginRoute> {

  @override
  String get databaseChild => "rr";

  @override
  String get pageTitle => "Admin";

  @override
  Room createItemFromSnapshot(DataSnapshot snapshot) {
    return Room.fromSnapshot(snapshot);
  }

  @override
  Widget buildItemWidget(BuildContext context, Room item, int index) {
    bool status = ("open" == item.status);

    return Card(
      key: Key(item.key),
      child: ListTile(
        title: Text(
          item.name,
          style: TextStyle(fontSize: 20.0),
        ),
        trailing: Switch(
          value: status,
          onChanged: (value) {
            toggleItemStatus(item);
          },
          activeColor: Colors.blue,
          activeTrackColor: Colors.green,
        ),
      ),
    );
  }
}
