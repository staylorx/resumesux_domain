import 'package:resumesux_domain/src/aigen/ai_model.dart';
import 'package:resumesux_domain/src/aigen/ai_provider.dart';
import 'package:test/test.dart';

void main() {
  group('Given an AiProvider', () {
    AiProvider base() => AiProvider(
      name: 'ollama',
      url: 'http://localhost:11434',
      key: 'secret',
      models: [
        AiModel(name: 'llama3'),
        AiModel(name: 'mistral'),
      ],
      defaultModel: AiModel(name: 'llama3'),
      settings: {'timeout': 60},
      isDefault: true,
    );

    group('When constructed without optional fields', () {
      test('Then defaultModel is null and isDefault is false', () {
        const provider = AiProvider(
          name: 'ollama',
          url: 'http://localhost:11434',
          key: 'secret',
          models: [AiModel(name: 'llama3')],
          settings: {},
        );

        expect(provider.name, equals('ollama'));
        expect(provider.url, equals('http://localhost:11434'));
        expect(provider.key, equals('secret'));
        expect(provider.models, hasLength(1));
        expect(provider.settings, isEmpty);
        expect(provider.defaultModel, isNull);
        expect(provider.isDefault, isFalse);
      });
    });

    group('When two instances carry the same values', () {
      test('Then they are equal and share a hashCode', () {
        expect(base(), equals(base()));
        expect(base().hashCode, equals(base().hashCode));
      });
    });

    group('When instances differ in a field', () {
      final variants = <String, AiProvider Function(AiProvider)>{
        'name': (p) => p.copyWith(name: 'lmstudio'),
        'url': (p) => p.copyWith(url: 'http://localhost:1234'),
        'key': (p) => p.copyWith(key: 'other-secret'),
        'models': (p) => p.copyWith(models: [AiModel(name: 'phi')]),
        'defaultModel': (p) => p.copyWith(defaultModel: AiModel(name: 'phi')),
        'settings': (p) => p.copyWith(settings: {'timeout': 30}),
        'isDefault': (p) => p.copyWith(isDefault: false),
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

    group('When copyWith is passed a new name', () {
      test('Then the name changes and the rest are preserved', () {
        final original = base();
        final copy = original.copyWith(name: 'lmstudio');

        expect(copy.name, equals('lmstudio'));
        expect(copy.url, equals(original.url));
        expect(copy.key, equals(original.key));
        expect(copy.models, equals(original.models));
        expect(copy.defaultModel, equals(original.defaultModel));
        expect(copy.settings, equals(original.settings));
        expect(copy.isDefault, equals(original.isDefault));
      });
    });
  });
}
