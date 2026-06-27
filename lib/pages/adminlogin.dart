import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'dart:async';

import 'package:swdc_in/models/room.dart';

class AdminLoginRoute extends StatefulWidget {

  AdminLoginRoute({Key key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => new _AdminLoginState();
}


class _AdminLoginState extends State<AdminLoginRoute> {

  bool _authenticated = false;
  final TextEditingController _passwordController = TextEditingController();

  List<Room> _todoList;

  final FirebaseDatabase _database = FirebaseDatabase.instance;

  StreamSubscription<Event> _onTodoAddedSubscription;

  StreamSubscription<Event> _onTodoChangedSubscription;

  Query _todoQuery;

  @override
  void initState() {
    super.initState();
    _todoList = new List();
  }

  void _initFirebaseListeners() {
    _todoQuery = _database
        .reference().child("rr");
    _onTodoAddedSubscription = _todoQuery.onChildAdded.listen(onEntryAdded);
    _onTodoChangedSubscription =
        _todoQuery.onChildChanged.listen(onEntryChanged);
  }

  @override
  void dispose() {
    _passwordController.dispose();
    if (_onTodoAddedSubscription != null) {
      _onTodoAddedSubscription.cancel();
    }
    if (_onTodoChangedSubscription != null) {
      _onTodoChangedSubscription.cancel();
    }
    super.dispose();
  }

  void _attemptLogin() {
    final password = _passwordController.text;
    // Validate against Firebase-stored admin credential instead of hardcoding.
    // For now, check a server-side admin node.
    _database.reference().child("admin_password").once().then((DataSnapshot snapshot) {
      if (snapshot.value != null && snapshot.value == password) {
        setState(() {
          _authenticated = true;
        });
        _initFirebaseListeners();
      } else {
        _showLoginError();
      }
    });
  }

  void _showLoginError() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Login Failed'),
        content: Text('Invalid admin password.'),
        actions: [
          FlatButton(
            child: Text('OK'),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  onEntryChanged(Event event) {
    var oldEntry = _todoList.singleWhere((entry) {
      return entry.key == event.snapshot.key;
    });

    setState(() {
      _todoList[_todoList.indexOf(oldEntry)] =
          Room.fromSnapshot(event.snapshot);
    });
  }

  onEntryAdded(Event event) {
    setState(() {
      _todoList.add(Room.fromSnapshot(event.snapshot));
    });
  }

  _updateTodo(Room room) {
    if("open" == room.status)
      {
        room.status="closed";
      }
    else
      {
        room.status="open";
      }

    if (room != null) {
      _database.reference().child("rr").child(room.key).set(room.toJson());
    }
  }

  Widget _buildLoginForm() {
    return Padding(
      padding: EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Admin Login',
            style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 24.0),
          TextField(
            controller: _passwordController,
            obscureText: true,
            decoration: InputDecoration(
              labelText: 'Password',
              border: OutlineInputBorder(),
            ),
            onSubmitted: (_) => _attemptLogin(),
          ),
          SizedBox(height: 16.0),
          RaisedButton(
            onPressed: _attemptLogin,
            child: Text('Login'),
          ),
        ],
      ),
    );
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

  @override
  Widget build(BuildContext context) {
    return new Scaffold(
        appBar: new AppBar(
          title: new Text('Admin'),
        ),
        body: _authenticated ? showTodoList() : _buildLoginForm(),
        floatingActionButton: _authenticated ? FloatingActionButton(
          onPressed: () {

          },
          tooltip: 'Increment',
          child: Icon(Icons.add),
        ) : null);
  }
}
