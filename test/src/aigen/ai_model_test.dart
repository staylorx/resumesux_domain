import 'package:resumesux_domain/src/aigen/ai_model.dart';
import 'package:test/test.dart';

void main() {
  group('Given an AiModel', () {
    AiModel base() => AiModel(
      name: 'gpt-4o',
      isDefault: true,
      settings: {'temperature': 0.2, 'maxTokens': 2048},
    );

    group('When two instances carry the same values', () {
      test('Then they are equal and share a hashCode', () {
        expect(base(), equals(base()));
        expect(base().hashCode, equals(base().hashCode));
      });
    });

    group('When instances differ only in a field props used to ignore', () {
      final variants = <String, AiModel Function(AiModel)>{
        'isDefault': (m) => m.copyWith(isDefault: false),
        'settings': (m) => m.copyWith(settings: {'temperature': 0.9}),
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

    group('When instances are constructed with default settings', () {
      test('Then equal models are equal and a differing name is not', () {
        expect(
          const AiModel(name: 'local'),
          equals(const AiModel(name: 'local')),
        );
        expect(
          const AiModel(name: 'local'),
          isNot(equals(const AiModel(name: 'remote'))),
        );
      });
    });
  });
}
