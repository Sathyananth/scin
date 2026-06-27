import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:swdc_in/pages/carparking.dart';

void main() {
  group('CarParkingRoute', () {
    testWidgets('renders scaffold with AppBar titled "Car Parking"',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(home: CarParkingRoute()),
      );

      expect(find.byType(Scaffold), findsOneWidget);
      expect(find.byType(AppBar), findsOneWidget);
      expect(find.text('Car Parking'), findsOneWidget);
    });

    testWidgets('renders "Go back!" button', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(home: CarParkingRoute()),
      );

      expect(find.text('Go back!'), findsOneWidget);
      expect(find.byType(ElevatedButton), findsOneWidget);
    });

    testWidgets('button is centered', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(home: CarParkingRoute()),
      );

      expect(find.byType(Center), findsOneWidget);
    });

    testWidgets('"Go back!" button triggers Navigator.pop',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CarParkingRoute()),
                );
              },
              child: Text('Go to Parking'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Go to Parking'));
      await tester.pumpAndSettle();

      expect(find.text('Car Parking'), findsOneWidget);
      expect(find.text('Go back!'), findsOneWidget);

      await tester.tap(find.text('Go back!'));
      await tester.pumpAndSettle();

      expect(find.text('Car Parking'), findsNothing);
      expect(find.text('Go to Parking'), findsOneWidget);
    });
  });
}
