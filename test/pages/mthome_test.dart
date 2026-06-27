import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:swdc_in/pages/mthome.dart';

void main() {
  group('MyHomePage', () {
    testWidgets('renders scaffold with correct title',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(home: MyHomePage(title: 'SWDC-IN')),
      );

      expect(find.byType(Scaffold), findsOneWidget);
      expect(find.text('SWDC-IN'), findsOneWidget);
    });

    testWidgets('uses default title when not provided',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(home: MyHomePage()),
      );

      expect(find.text('SWDC-IN'), findsOneWidget);
    });

    testWidgets('displays Welcome! text in body',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(home: MyHomePage(title: 'Test')),
      );

      expect(find.text('Welcome!'), findsOneWidget);
    });

    testWidgets('has a drawer', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(home: MyHomePage(title: 'Test')),
      );

      expect(find.byType(Drawer), findsNothing);

      final scaffoldState =
          tester.firstState<ScaffoldState>(find.byType(Scaffold));
      scaffoldState.openDrawer();
      await tester.pumpAndSettle();

      expect(find.byType(Drawer), findsOneWidget);
    });

    testWidgets('drawer has Menu header', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(home: MyHomePage(title: 'Test')),
      );

      final scaffoldState =
          tester.firstState<ScaffoldState>(find.byType(Scaffold));
      scaffoldState.openDrawer();
      await tester.pumpAndSettle();

      expect(find.text('Menu'), findsOneWidget);
      expect(find.byType(DrawerHeader), findsOneWidget);
    });

    testWidgets('drawer contains navigation items',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(home: MyHomePage(title: 'Test')),
      );

      final scaffoldState =
          tester.firstState<ScaffoldState>(find.byType(Scaffold));
      scaffoldState.openDrawer();
      await tester.pumpAndSettle();

      expect(find.text('Admin'), findsOneWidget);
      expect(find.text('Rest Room'), findsOneWidget);
      expect(find.text('Car Parking'), findsOneWidget);
      expect(find.text('About'), findsOneWidget);
    });

    testWidgets('drawer items navigate to correct routes',
        (WidgetTester tester) async {
      final routes = <String>[];

      await tester.pumpWidget(
        MaterialApp(
          home: MyHomePage(title: 'Test'),
          onGenerateRoute: (settings) {
            routes.add(settings.name ?? '');
            return MaterialPageRoute(
              builder: (_) => Scaffold(body: Text('Route: ${settings.name}')),
            );
          },
        ),
      );

      final scaffoldState =
          tester.firstState<ScaffoldState>(find.byType(Scaffold));
      scaffoldState.openDrawer();
      await tester.pumpAndSettle();

      await tester.tap(find.text('Admin'));
      await tester.pumpAndSettle();

      expect(routes.contains('/admin'), isTrue);
    });

    testWidgets('drawer header has green background',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(home: MyHomePage(title: 'Test')),
      );

      final scaffoldState =
          tester.firstState<ScaffoldState>(find.byType(Scaffold));
      scaffoldState.openDrawer();
      await tester.pumpAndSettle();

      final drawerHeader =
          tester.widget<DrawerHeader>(find.byType(DrawerHeader));
      final decoration = drawerHeader.decoration as BoxDecoration;
      expect(decoration.color, Colors.green);
    });
  });
}
