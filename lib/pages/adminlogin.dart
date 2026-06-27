import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'dart:async';

import 'package:swdc_in/models/room.dart';

class AdminLoginRoute extends StatefulWidget {

  const AdminLoginRoute({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _HomePageState();
}


class _HomePageState extends State<AdminLoginRoute> {

  List<Room> _todoList = [];

  final FirebaseDatabase _database = FirebaseDatabase.instance;

  late StreamSubscription<DatabaseEvent> _onTodoAddedSubscription;

  late StreamSubscription<DatabaseEvent> _onTodoChangedSubscription;

  late Query _todoQuery;

  @override
  void initState() {
    super.initState();

    _database.ref("rr").once().then((DatabaseEvent event) {
      print('Data : ${event.snapshot.value}');
    });

    _todoQuery = _database.ref("rr");
    _onTodoAddedSubscription = _todoQuery.onChildAdded.listen(onEntryAdded);
    _onTodoChangedSubscription =
        _todoQuery.onChildChanged.listen(onEntryChanged);
  }


  @override
  void dispose() {
    _onTodoAddedSubscription.cancel();
    _onTodoChangedSubscription.cancel();
    super.dispose();
  }

  onEntryChanged(DatabaseEvent event) {
    var oldEntry = _todoList.singleWhere((entry) {
      return entry.key == event.snapshot.key;
    });

    setState(() {
      _todoList[_todoList.indexOf(oldEntry)] =
          Room.fromSnapshot(event.snapshot);
    });
  }

  onEntryAdded(DatabaseEvent event) {
    setState(() {
      _todoList.add(Room.fromSnapshot(event.snapshot));
    });
  }

  _updateTodo(Room room) {
    if ("open" == room.status) {
      room.status = "closed";
    } else {
      room.status = "open";
    }

    _database.ref("rr").child(room.key).set(room.toJson());
  }

  Widget showTodoList() {
    if (_todoList.isNotEmpty) {
      return ListView.builder(
          shrinkWrap: true,
          itemCount: _todoList.length,
          itemBuilder: (BuildContext context, int index) {
            String todoId = _todoList[index].key;
            String room = _todoList[index].name;
            String statusString = _todoList[index].status;

            bool status = ("open" == statusString);

            return Card(
                key: Key(todoId),
                child: ListTile(
                    title: Text(
                      room,
                      style: TextStyle(fontSize: 20.0),
                    ),
                    trailing: Switch(
                        value: status,
                        onChanged: (value) {
                          _updateTodo(_todoList[index]);
                        },
                        activeThumbColor: Colors.blue,
                        activeTrackColor: Colors.green)));
          });
    } else {
      return Center(
          child: Text(
        "Welcome. Your list is empty",
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 30.0),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Admin'),
        ),
        body: showTodoList(),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          tooltip: 'Increment',
          child: Icon(Icons.add),
        ));
  }
}
