import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'dart:async';

import 'package:swdc_in/models/room.dart';

class RestRoomRoute extends StatefulWidget {

  RestRoomRoute({Key key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => new _HomePageState();
}


class _HomePageState extends State<RestRoomRoute> {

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


  Widget showTodoList() {
    if (_todoList.length > 0) {
      return ListView.builder(
          shrinkWrap: true,
          itemCount: _todoList.length,
          itemBuilder: (BuildContext context, int index) {
            String todoId = _todoList[index].key;
            String room = _todoList[index].name;
            String status = _todoList[index].status;

            return Card(
              key: Key(todoId),
//              background: Container(color: Colors.red),

              child: ListTile(
                title: Text(
                  room,
                  style: TextStyle(fontSize: 20.0),
                ),
                trailing: Text(
                  status,
                  style: TextStyle(fontSize: 20.0),
                    )
                        ,
              ),
            );
          });
    } else {
      return Center(
          child: Text(
            "Welcome. Your list is empty",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.0),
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
          title: new Text('Rest Room'),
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