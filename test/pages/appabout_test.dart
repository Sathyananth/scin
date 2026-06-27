import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:swdc_in/pages/appabout.dart';

void main() {
  group('AppAboutRoute', () {
    testWidgets('renders scaffold with AppBar titled "About"',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(home: AppAboutRoute()),
      );

      expect(find.byType(Scaffold), findsOneWidget);
      expect(find.byType(AppBar), findsOneWidget);
      expect(find.text('About'), findsOneWidget);
    });

    testWidgets('renders "Go back!" button', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(home: AppAboutRoute()),
      );

      expect(find.text('Go back!'), findsOneWidget);
      expect(find.byType(ElevatedButton), findsOneWidget);
    });

    testWidgets('button is centered', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(home: AppAboutRoute()),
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
                  MaterialPageRoute(builder: (_) => AppAboutRoute()),
                );
              },
              child: Text('Go to About'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Go to About'));
      await tester.pumpAndSettle();

      expect(find.text('About'), findsOneWidget);
      expect(find.text('Go back!'), findsOneWidget);

      await tester.tap(find.text('Go back!'));
      await tester.pumpAndSettle();

      expect(find.text('About'), findsNothing);
      expect(find.text('Go to About'), findsOneWidget);
    });
  });
}
