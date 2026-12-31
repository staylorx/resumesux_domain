import 'package:resumesux_domain/src/value_objects/tags.dart' as domain_tags;
import 'package:test/test.dart' hide Tags;

void main() {
  group('Given a Tags collection', () {
    group('When constructed', () {
      test('Then it wraps the given set', () {
        const tags = domain_tags.Tags({'tech', 'search'});

        expect(tags.values, equals({'tech', 'search'}));
        expect(tags.length, equals(2));
        expect(tags.contains('tech'), isTrue);
        expect(tags.isNotEmpty, isTrue);
        expect(tags.isEmpty, isFalse);
      });

      test('Then Tags.empty is an empty collection', () {
        const tags = domain_tags.Tags.empty();

        expect(tags.values, isEmpty);
        expect(tags.isEmpty, isTrue);
        expect(tags.isNotEmpty, isFalse);
        expect(tags.length, equals(0));
      });

      test('Then Tags.fromList removes duplicates', () {
        final tags = domain_tags.Tags.fromList(['a', 'b', 'a']);

        expect(tags.values, equals({'a', 'b'}));
        expect(tags.length, equals(2));
      });
    });

    group('When tags are added or removed', () {
      test('Then a new Tags is returned and the original is unchanged', () {
        final original = domain_tags.Tags.fromList(['a']);

        final added = original.add('b');
        final removed = original.remove('a');

        expect(added.values, equals({'a', 'b'}));
        expect(removed.values, equals(<String>{}));
        expect(original.values, equals({'a'}));
      });
    });

    group('When two instances carry the same values', () {
      test('Then they are equal and share a hashCode', () {
        final first = domain_tags.Tags.fromList(['a', 'b']);
        final second = domain_tags.Tags({'a', 'b'});

        expect(first, equals(second));
        expect(first.hashCode, equals(second.hashCode));
      });
    });

    group('When instances differ in a value', () {
      test('Then they are not equal', () {
        final first = domain_tags.Tags.fromList(['a']);
        final second = domain_tags.Tags.fromList(['b']);

        expect(first, isNot(equals(second)));
      });
    });

    group('When copyWith is called', () {
      test('Then a no-op copy equals the original', () {
        final original = domain_tags.Tags.fromList(['a', 'b']);

        expect(original.copyWith(), equals(original));
      });

      test('Then provided values replace the existing set', () {
        final original = domain_tags.Tags.fromList(['a']);
        final copy = original.copyWith(values: {'c', 'd'});

        expect(copy.values, equals({'c', 'd'}));
        expect(original.values, equals({'a'}));
      });
    });
  });
}
