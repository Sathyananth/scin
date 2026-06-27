import 'package:flutter/material.dart';

/// A menu item configuration for the app drawer.
class DrawerMenuItem {
  final String title;
  final String route;

  const DrawerMenuItem({@required this.title, @required this.route});
}

/// The app's navigation drawer, built from a list of [DrawerMenuItem]s.
///
/// Eliminates repetitive [ListTile] creation in the home page.
class AppDrawer extends StatelessWidget {
  final List<DrawerMenuItem> menuItems;

  const AppDrawer({Key key, @required this.menuItems}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            child: Text('Menu'),
            decoration: BoxDecoration(
              color: Colors.green,
            ),
          ),
          ...menuItems.map((item) => ListTile(
                title: Text(item.title),
                onTap: () {
                  Navigator.pushNamed(context, item.route);
                },
              )),
        ],
      ),
    );
  }
}
