import 'package:flutter_test/flutter_test.dart';
import 'package:swdc_in/models/room.dart';

void main() {
  group('Room', () {
    group('constructor', () {
      test('creates Room with name and status', () {
        final room = Room('Conference Room A', 'open');

        expect(room.name, 'Conference Room A');
        expect(room.status, 'open');
        expect(room.key, '');
      });

      test('creates Room with optional key', () {
        final room = Room('Conference Room B', 'closed', key: 'room-123');

        expect(room.name, 'Conference Room B');
        expect(room.status, 'closed');
        expect(room.key, 'room-123');
      });
    });

    group('toJson', () {
      test('returns map with name and status', () {
        final room = Room('Meeting Room', 'open');
        final json = room.toJson();

        expect(json, isA<Map<String, dynamic>>());
        expect(json['name'], 'Meeting Room');
        expect(json['status'], 'open');
      });

      test('does not include key in json', () {
        final room = Room('Room X', 'closed', key: 'key-abc');
        final json = room.toJson();

        expect(json.containsKey('key'), isFalse);
        expect(json.length, 2);
      });

      test('handles empty name and status', () {
        final room = Room('', '');
        final json = room.toJson();

        expect(json['name'], '');
        expect(json['status'], '');
      });

      test('serializes open status correctly', () {
        final room = Room('Lab', 'open');
        final json = room.toJson();

        expect(json, equals({'name': 'Lab', 'status': 'open'}));
      });

      test('serializes closed status correctly', () {
        final room = Room('Office', 'closed');
        final json = room.toJson();

        expect(json, equals({'name': 'Office', 'status': 'closed'}));
      });
    });

    group('properties', () {
      test('name is mutable', () {
        final room = Room('Old Name', 'open');
        room.name = 'New Name';

        expect(room.name, 'New Name');
      });

      test('status is mutable', () {
        final room = Room('Room', 'open');
        room.status = 'closed';

        expect(room.status, 'closed');
      });

      test('key is mutable', () {
        final room = Room('Room', 'open');
        room.key = 'new-key';

        expect(room.key, 'new-key');
      });
    });
  });
}
