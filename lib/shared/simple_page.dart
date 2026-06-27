import 'package:flutter/material.dart';

/// A reusable simple page with an AppBar and a centered "Go back!" button.
///
/// Used by placeholder pages like [AppAboutRoute] and [CarParkingRoute].
class SimplePage extends StatelessWidget {
  final String title;

  const SimplePage({Key key, @required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Center(
        child: RaisedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('Go back!'),
        ),
      ),
    );
  }
}
