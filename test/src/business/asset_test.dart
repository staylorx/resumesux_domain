import 'package:resumesux_domain/src/business/asset.dart';
import 'package:resumesux_domain/src/value_objects/tags.dart' as domain_tags;
import 'package:test/test.dart' hide Tags;

void main() {
  group('Given an Asset', () {
    Asset base() => Asset(
      content: 'BSc Computer Science',
      tags: domain_tags.Tags.fromList(['education']),
    );

    group('When constructed with only content', () {
      test('Then tags default to an empty set', () {
        final asset = Asset(content: 'BSc Computer Science');

        expect(asset.content, equals('BSc Computer Science'));
        expect(asset.tags, equals(domain_tags.Tags.empty()));
      });
    });

    group('When two instances carry the same values', () {
      test('Then they are equal and share a hashCode', () {
        expect(base(), equals(base()));
        expect(base().hashCode, equals(base().hashCode));
      });
    });

    group('When instances differ in a field', () {
      final variants = <String, Asset Function(Asset)>{
        'content': (a) => a.copyWith(content: 'MSc Computer Science'),
        'tags': (a) =>
            a.copyWith(tags: domain_tags.Tags.fromList(['certification'])),
      };

      for (final entry in variants.entries) {
        test('Then they are not equal when only ${entry.key} differs', () {
          final original = base();
          final changed = entry.value(original);

          expect(changed, isNot(equals(original)));
        });
      }
    });

    group('When copyWith is called with no arguments', () {
      test('Then the copy equals the original', () {
        final original = base();

        expect(original.copyWith(), equals(original));
      });
    });

    group('When copyWith is passed a new value', () {
      test('Then that field changes and the rest are preserved', () {
        final original = base();
        final copy = original.copyWith(
          tags: domain_tags.Tags.fromList(['license']),
        );

        expect(copy.content, equals(original.content));
        expect(copy.tags, equals(domain_tags.Tags.fromList(['license'])));
      });
    });
  });
}
