import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:swdc_in/main.dart';
import 'package:swdc_in/pages/mthome.dart';
import 'package:swdc_in/pages/appabout.dart';
import 'package:swdc_in/pages/carparking.dart';

void main() {
  group('MyApp', () {
    testWidgets('renders MaterialApp', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();

      expect(find.byType(MaterialApp), findsOneWidget);
    });

    testWidgets('has title SWDC-IN', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();

      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(materialApp.title, 'SWDC-IN');
    });

    testWidgets('debug banner is disabled', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();

      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(materialApp.debugShowCheckedModeBanner, isFalse);
    });

    testWidgets('has a theme configured', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();

      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(materialApp.theme, isNotNull);
    });

    testWidgets('initial route is /', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();

      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(materialApp.initialRoute, '/');
    });

    testWidgets('home page is shown at initial route',
        (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();

      expect(find.byType(MyHomePage), findsOneWidget);
      expect(find.text('SWDC-IN'), findsOneWidget);
    });

    testWidgets('navigates to /about route', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();

      // Open drawer
      final scaffoldState =
          tester.firstState<ScaffoldState>(find.byType(Scaffold));
      scaffoldState.openDrawer();
      await tester.pumpAndSettle();

      // Tap About
      await tester.tap(find.text('About'));
      await tester.pumpAndSettle();

      expect(find.byType(AppAboutRoute), findsOneWidget);
    });

    testWidgets('navigates to /carparking route',
        (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();

      // Open drawer
      final scaffoldState =
          tester.firstState<ScaffoldState>(find.byType(Scaffold));
      scaffoldState.openDrawer();
      await tester.pumpAndSettle();

      // Tap Car Parking
      await tester.tap(find.text('Car Parking'));
      await tester.pumpAndSettle();

      expect(find.byType(CarParkingRoute), findsOneWidget);
    });

    testWidgets('defines all expected routes', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      await tester.pumpAndSettle();

      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(materialApp.routes, isNotNull);
      expect(materialApp.routes!.containsKey('/'), isTrue);
      expect(materialApp.routes!.containsKey('/admin'), isTrue);
      expect(materialApp.routes!.containsKey('/restroom'), isTrue);
      expect(materialApp.routes!.containsKey('/carparking'), isTrue);
      expect(materialApp.routes!.containsKey('/about'), isTrue);
    });
  });
}
