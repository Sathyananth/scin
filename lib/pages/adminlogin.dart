import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'dart:async';

import 'package:swdc_in/models/room.dart';

class AdminLoginRoute extends StatefulWidget {

  AdminLoginRoute({Key key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => new _HomePageState();
}


class _HomePageState extends State<AdminLoginRoute> {

  List<Room> _todoList;

  final FirebaseDatabase _database = FirebaseDatabase.instance;

  StreamSubscription<Event> _onTodoAddedSubscription;

  StreamSubscription<Event> _onTodoChangedSubscription;

  Query _todoQuery;

  @override
  void initState() {
    super.initState();

    //_checkEmailVerification();


    _database.reference().child("rr").once().then((DataSnapshot snapshot) {
      print('Data : ${snapshot.value}');
    }).catchError((error) {
      print('Failed to load initial data: $error');
      _showErrorSnackBar('Failed to load data. Please check your connection.');
    });

    _todoList = new List();
    _todoQuery = _database
        .reference().child("rr");
    _onTodoAddedSubscription = _todoQuery.onChildAdded.listen(
      onEntryAdded,
      onError: (error) {
        print('Error listening for added entries: $error');
        _showErrorSnackBar('Failed to receive new entries.');
      },
    );
    _onTodoChangedSubscription = _todoQuery.onChildChanged.listen(
      onEntryChanged,
      onError: (error) {
        print('Error listening for changed entries: $error');
        _showErrorSnackBar('Failed to receive entry updates.');
      },
    );
  }


  @override
  void dispose() {
    _onTodoAddedSubscription.cancel();
    _onTodoChangedSubscription.cancel();
    super.dispose();
  }

  onEntryChanged(Event event) {
    try {
      var oldEntry = _todoList.singleWhere(
        (entry) => entry.key == event.snapshot.key,
        orElse: () => null,
      );

      if (oldEntry == null) {
        print('No matching entry found for key: ${event.snapshot.key}');
        return;
      }

      setState(() {
        _todoList[_todoList.indexOf(oldEntry)] =
            Room.fromSnapshot(event.snapshot);
      });
    } catch (e) {
      print('Error updating entry: $e');
    }
  }

  onEntryAdded(Event event) {
    setState(() {
      _todoList.add(Room.fromSnapshot(event.snapshot));
    });
  }

  _updateTodo(Room room) {
    //Toggle completed

    if("open" == room.status)
      {
        room.status="closed";
      }
    else
      {
        room.status="open";
      }

    if (room != null) {
      _database.reference().child("rr").child(room.key).set(room.toJson()).catchError((error) {
        print('Failed to update room status: $error');
        _showErrorSnackBar('Failed to update room status. Please try again.');
      });
    }
  }

  Widget showTodoList() {
    if (_todoList.length > 0) {
      return ListView.builder(
          shrinkWrap: true,
          itemCount: _todoList.length,
          itemBuilder: (BuildContext context, int index) {
            String todoId = _todoList[index].key;
            String room = _todoList[index].name;
            String statusString = _todoList[index].status;

            bool status = false;

            if ("open" == statusString) {
              status = true;
            }
            else
              {
                status = false;
              }

            return Card(
                key: Key(todoId),
//              background: Container(color: Colors.red),

                child: ListTile(
                    title: Text(
                      room,
                      style: TextStyle(fontSize: 20.0),
                    ),
                    trailing: Switch(
                        value: status,
                        onChanged: (value)
                        {
                          status  = value;
                          _updateTodo(_todoList[index]);
                        },
                        activeColor: Colors.blue,
                        activeTrackColor: Colors.green
                    )
                )
            );
          }
            );
    } else {
      return Center(
          child: Text(
            "Welcome. Your list is empty",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 30.0),
          ));
    }
  }

  void _showErrorSnackBar(String message) {
    if (mounted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return new Scaffold(
        appBar: new AppBar(
          title: new Text('Admin'),
        ),
        body: showTodoList(),
        floatingActionButton: FloatingActionButton(
          onPressed: () {

          },
          tooltip: 'Increment',
          child: Icon(Icons.add),
        ));
  }
}