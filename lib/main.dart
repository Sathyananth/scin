import 'package:flutter/material.dart';

import 'package:swdc_in/pages/mthome.dart';
import 'package:swdc_in/pages/adminlogin.dart';
import 'package:swdc_in/pages/restroom.dart';
import 'package:swdc_in/pages/carparking.dart';
import 'package:swdc_in/pages/appabout.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {

  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SWDC-IN',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
      ),

      initialRoute: '/',
      routes: {
        '/': (context) => MyHomePage(title: 'SWDC-IN'),
        '/admin': (context) => AdminLoginRoute(),
        '/restroom': (context) => RestRoomRoute(),
        '/carparking': (context) => CarParkingRoute(),
        '/about': (context) => AppAboutRoute(),
      },
    );
  }
}
