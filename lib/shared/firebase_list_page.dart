import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'dart:async';

import 'package:swdc_in/models/base_item.dart';

/// A reusable base State class for pages that display a list of Firebase items.
///
/// Subclasses only need to specify:
/// - [databaseChild]: the Firebase path to listen to
/// - [pageTitle]: the AppBar title
/// - [buildItemWidget]: how to render each item in the list
/// - [createItemFromSnapshot]: how to create a model instance from a snapshot
abstract class FirebaseListPageState<T extends BaseItem, W extends StatefulWidget>
    extends State<W> {
  List<T> itemList;

  final FirebaseDatabase database = FirebaseDatabase.instance;

  StreamSubscription<Event> _onAddedSubscription;
  StreamSubscription<Event> _onChangedSubscription;

  Query _query;

  /// The Firebase database child path to listen to.
  String get databaseChild;

  /// The title displayed in the AppBar.
  String get pageTitle;

  /// Create a model instance from a [DataSnapshot].
  T createItemFromSnapshot(DataSnapshot snapshot);

  /// Build the widget for a single item in the list.
  Widget buildItemWidget(BuildContext context, T item, int index);

  @override
  void initState() {
    super.initState();

    database.reference().child(databaseChild).once().then((DataSnapshot snapshot) {
      print('Data : ${snapshot.value}');
    });

    itemList = new List();
    _query = database.reference().child(databaseChild);
    _onAddedSubscription = _query.onChildAdded.listen(_onEntryAdded);
    _onChangedSubscription = _query.onChildChanged.listen(_onEntryChanged);
  }

  @override
  void dispose() {
    _onAddedSubscription.cancel();
    _onChangedSubscription.cancel();
    super.dispose();
  }

  void _onEntryChanged(Event event) {
    var oldEntry = itemList.singleWhere((entry) {
      return entry.key == event.snapshot.key;
    });

    setState(() {
      itemList[itemList.indexOf(oldEntry)] =
          createItemFromSnapshot(event.snapshot);
    });
  }

  void _onEntryAdded(Event event) {
    setState(() {
      itemList.add(createItemFromSnapshot(event.snapshot));
    });
  }

  /// Toggles the status of an item between "open" and "closed" and persists it.
  void toggleItemStatus(T item) {
    if ("open" == item.status) {
      item.status = "closed";
    } else {
      item.status = "open";
    }

    if (item != null) {
      database.reference().child(databaseChild).child(item.key).set(item.toJson());
    }
  }

  Widget buildList() {
    if (itemList.length > 0) {
      return ListView.builder(
        shrinkWrap: true,
        itemCount: itemList.length,
        itemBuilder: (BuildContext context, int index) {
          return buildItemWidget(context, itemList[index], index);
        },
      );
    } else {
      return Center(
        child: Text(
          "Welcome. Your list is empty",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 30.0),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pageTitle),
      ),
      body: buildList(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        tooltip: 'Increment',
        child: Icon(Icons.add),
      ),
    );
  }
}
