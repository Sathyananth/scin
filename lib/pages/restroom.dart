import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

import 'package:swdc_in/models/room.dart';
import 'package:swdc_in/shared/firebase_list_page.dart';

class RestRoomRoute extends StatefulWidget {

  RestRoomRoute({Key key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => new _RestRoomPageState();
}

class _RestRoomPageState extends FirebaseListPageState<Room, RestRoomRoute> {

  @override
  String get databaseChild => "rr";

  @override
  String get pageTitle => "Rest Room";

  @override
  Room createItemFromSnapshot(DataSnapshot snapshot) {
    return Room.fromSnapshot(snapshot);
  }

  @override
  Widget buildItemWidget(BuildContext context, Room item, int index) {
    return Card(
      key: Key(item.key),
      child: ListTile(
        title: Text(
          item.name,
          style: TextStyle(fontSize: 20.0),
        ),
        trailing: Text(
          item.status,
          style: TextStyle(fontSize: 20.0),
        ),
      ),
    );
  }
}
