import 'package:flutter_test/flutter_test.dart';
import 'package:swdc_in/models/carparking.dart';

void main() {
  group('CarParking', () {
    group('constructor', () {
      test('creates CarParking with name and status', () {
        final parking = CarParking('Slot A1', 'open');

        expect(parking.name, 'Slot A1');
        expect(parking.status, 'open');
        expect(parking.key, '');
      });

      test('creates CarParking with optional key', () {
        final parking = CarParking('Slot B2', 'closed', key: 'parking-456');

        expect(parking.name, 'Slot B2');
        expect(parking.status, 'closed');
        expect(parking.key, 'parking-456');
      });
    });

    group('toJson', () {
      test('returns map with name and status', () {
        final parking = CarParking('Parking Lot 1', 'open');
        final json = parking.toJson();

        expect(json, isA<Map<String, dynamic>>());
        expect(json['name'], 'Parking Lot 1');
        expect(json['status'], 'open');
      });

      test('does not include key in json', () {
        final parking = CarParking('Slot C3', 'closed', key: 'key-xyz');
        final json = parking.toJson();

        expect(json.containsKey('key'), isFalse);
        expect(json.length, 2);
      });

      test('handles empty name and status', () {
        final parking = CarParking('', '');
        final json = parking.toJson();

        expect(json['name'], '');
        expect(json['status'], '');
      });

      test('serializes open status correctly', () {
        final parking = CarParking('Ground Floor', 'open');
        final json = parking.toJson();

        expect(json, equals({'name': 'Ground Floor', 'status': 'open'}));
      });

      test('serializes closed status correctly', () {
        final parking = CarParking('Basement', 'closed');
        final json = parking.toJson();

        expect(json, equals({'name': 'Basement', 'status': 'closed'}));
      });
    });

    group('properties', () {
      test('name is mutable', () {
        final parking = CarParking('Old Slot', 'open');
        parking.name = 'New Slot';

        expect(parking.name, 'New Slot');
      });

      test('status is mutable', () {
        final parking = CarParking('Slot', 'open');
        parking.status = 'closed';

        expect(parking.status, 'closed');
      });

      test('key is mutable', () {
        final parking = CarParking('Slot', 'open');
        parking.key = 'new-key';

        expect(parking.key, 'new-key');
      });
    });
  });
}
