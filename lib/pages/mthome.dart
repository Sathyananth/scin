import 'package:flutter/material.dart';

import 'package:swdc_in/shared/app_drawer.dart';

class MyHomePage extends StatelessWidget {

  final String title;

  static const List<DrawerMenuItem> _menuItems = [
    DrawerMenuItem(title: 'Admin', route: '/admin'),
    DrawerMenuItem(title: 'Rest Room', route: '/restroom'),
    DrawerMenuItem(title: 'Car Parking', route: '/carparking'),
    DrawerMenuItem(title: 'About', route: '/about'),
  ];

  MyHomePage({Key key, this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title ?? 'SWDC-IN')),
      body: Center(child: Text('Welcome!')),
      drawer: AppDrawer(menuItems: _menuItems),
    );
  }
}
