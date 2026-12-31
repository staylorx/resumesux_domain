import 'package:resumesux_domain/src/value_objects/address.dart';
import 'package:test/test.dart';

void main() {
  group('Given an Address', () {
    const base = Address(
      street1: '1 Main St',
      street2: 'Apt 2',
      city: 'Denver',
      state: 'CO',
      zip: '80202',
    );

    group('When constructed without arguments', () {
      test('Then every component is null', () {
        const address = Address();

        expect(address.street1, isNull);
        expect(address.street2, isNull);
        expect(address.city, isNull);
        expect(address.state, isNull);
        expect(address.zip, isNull);
      });
    });

    group('When two instances carry the same values', () {
      test('Then they are equal and share a hashCode', () {
        const other = Address(
          street1: '1 Main St',
          street2: 'Apt 2',
          city: 'Denver',
          state: 'CO',
          zip: '80202',
        );

        expect(base, equals(other));
        expect(base.hashCode, equals(other.hashCode));
      });
    });

    group('When instances differ in a field', () {
      final variants = <String, Address Function(Address)>{
        'street1': (a) => a.copyWith(street1: '2 Oak Ave'),
        'street2': (a) => a.copyWith(street2: 'Suite 5'),
        'city': (a) => a.copyWith(city: 'Austin'),
        'state': (a) => a.copyWith(state: 'TX'),
        'zip': (a) => a.copyWith(zip: '78701'),
      };

      for (final entry in variants.entries) {
        test('Then they are not equal when only ${entry.key} differs', () {
          final changed = entry.value(base);

          expect(changed, isNot(equals(base)));
        });
      }
    });

    group('When copyWith is called with no arguments', () {
      test('Then the copy equals the original', () {
        expect(base.copyWith(), equals(base));
      });
    });

    group('When copyWith is passed a new city', () {
      test('Then the city changes and the rest are preserved', () {
        final copy = base.copyWith(city: 'Austin');

        expect(copy.city, equals('Austin'));
        expect(copy.street1, equals(base.street1));
        expect(copy.street2, equals(base.street2));
        expect(copy.state, equals(base.state));
        expect(copy.zip, equals(base.zip));
      });
    });
  });
}
