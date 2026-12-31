import 'package:resumesux_domain/src/business/gig.dart';
import 'package:resumesux_domain/src/value_objects/concern.dart';
import 'package:test/test.dart';

void main() {
  group('Given a Gig', () {
    Gig base() => Gig(
      concern: Concern(name: 'Acme'),
      location: 'Denver',
      title: 'Engineer',
      dates: '2020-2023',
      achievements: ['Shipped the thing'],
    );

    group('When constructed with only title', () {
      test('Then optional fields are null', () {
        const gig = Gig(title: 'Engineer');

        expect(gig.title, equals('Engineer'));
        expect(gig.concern, isNull);
        expect(gig.location, isNull);
        expect(gig.dates, isNull);
        expect(gig.achievements, isNull);
      });
    });

    group('When copyWith is called with no arguments', () {
      test('Then the copy equals the original', () {
        final original = base();

        expect(original.copyWith(), equals(original));
      });
    });

    group('When two instances carry the same values', () {
      test('Then they are equal and share a hashCode', () {
        expect(base(), equals(base()));
        expect(base().hashCode, equals(base().hashCode));
      });
    });

    group('When instances differ only in a field props used to ignore', () {
      final variants = <String, Gig Function(Gig)>{
        'concern': (g) => g.copyWith(concern: Concern(name: 'Globex')),
        'location': (g) => g.copyWith(location: 'Austin'),
        'dates': (g) => g.copyWith(dates: '2019-2021'),
        'achievements': (g) => g.copyWith(achievements: ['Did something else']),
      };

      for (final entry in variants.entries) {
        test('Then they are not equal when only ${entry.key} differs', () {
          final original = base();
          final changed = entry.value(original);

          expect(changed, isNot(equals(original)));
        });
      }
    });

    group('When instances have different titles', () {
      test('Then they are not equal', () {
        final first = Gig(title: 'Engineer');
        final second = Gig(title: 'Manager');

        expect(first, isNot(equals(second)));
      });
    });

    group('When the achievements list holds equal but distinct lists', () {
      test('Then the Gigs are equal', () {
        final first = Gig(title: 'Engineer', achievements: ['A', 'B']);
        final second = Gig(title: 'Engineer', achievements: ['A', 'B']);

        expect(first, equals(second));
      });
    });
  });
}
