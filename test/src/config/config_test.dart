import 'package:resumesux_domain/src/aigen/ai_model.dart';
import 'package:resumesux_domain/src/aigen/ai_provider.dart';
import 'package:resumesux_domain/src/business/applicant.dart';
import 'package:resumesux_domain/src/config/config.dart';
import 'package:resumesux_domain/src/enums/folder_field.dart';
import 'package:test/test.dart';

void main() {
  group('Given a Config', () {
    Config base() => Config(
      outputDir: '/tmp/out',
      includeCover: true,
      includeFeedback: false,
      providers: [
        AiProvider(
          name: 'local',
          url: 'http://localhost:11434',
          key: 'none',
          models: [AiModel(name: 'llama3')],
          settings: {'temperature': 0.2},
        ),
      ],
      customPrompt: 'Write clearly',
      appendPrompt: true,
      applicant: Applicant(name: 'John Doe', email: 'john@example.com'),
      digestPath: '/tmp/digest',
      folderOrder: [FolderField.applicant_name, FolderField.concern],
    );

    group('When constructed with only required fields', () {
      test('Then optional fields default to null', () {
        const applicant = Applicant(name: 'Jane', email: 'jane@example.com');
        final config = Config(
          outputDir: '/tmp/out',
          includeCover: false,
          includeFeedback: false,
          providers: const [],
          appendPrompt: false,
          applicant: applicant,
          digestPath: '/tmp/digest',
        );

        expect(config.outputDir, equals('/tmp/out'));
        expect(config.includeCover, isFalse);
        expect(config.includeFeedback, isFalse);
        expect(config.providers, isEmpty);
        expect(config.appendPrompt, isFalse);
        expect(config.applicant, equals(applicant));
        expect(config.digestPath, equals('/tmp/digest'));
        expect(config.customPrompt, isNull);
        expect(config.folderOrder, isNull);
      });
    });

    group('When two instances carry the same values', () {
      test('Then they are equal and share a hashCode', () {
        expect(base(), equals(base()));
        expect(base().hashCode, equals(base().hashCode));
      });
    });

    group('When instances differ in a field', () {
      final variants = <String, Config Function(Config)>{
        'outputDir': (c) => c.copyWith(outputDir: '/tmp/other'),
        'includeCover': (c) => c.copyWith(includeCover: false),
        'includeFeedback': (c) => c.copyWith(includeFeedback: true),
        'providers': (c) => c.copyWith(
          providers: [
            AiProvider(
              name: 'remote',
              url: 'https://example.invalid',
              key: 'secret',
              models: [AiModel(name: 'remote-model')],
              settings: const {},
            ),
          ],
        ),
        'customPrompt': (c) => c.copyWith(customPrompt: 'Be brief'),
        'appendPrompt': (c) => c.copyWith(appendPrompt: false),
        'applicant': (c) => c.copyWith(
          applicant: Applicant(name: 'Jane', email: 'jane@example.com'),
        ),
        'digestPath': (c) => c.copyWith(digestPath: '/tmp/other-digest'),
        'folderOrder': (c) => c.copyWith(folderOrder: [FolderField.concern]),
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
        final copy = original.copyWith(outputDir: '/tmp/other');

        expect(copy.outputDir, equals('/tmp/other'));
        expect(copy.includeCover, equals(original.includeCover));
        expect(copy.includeFeedback, equals(original.includeFeedback));
        expect(copy.providers, equals(original.providers));
        expect(copy.customPrompt, equals(original.customPrompt));
        expect(copy.appendPrompt, equals(original.appendPrompt));
        expect(copy.applicant, equals(original.applicant));
        expect(copy.digestPath, equals(original.digestPath));
        expect(copy.folderOrder, equals(original.folderOrder));
      });
    });
  });
}
