import 'package:resumesux_domain/src/aigen/ai_response.dart';
import 'package:test/test.dart';

void main() {
  group('Given an AiResponse', () {
    group('When constructed with only content', () {
      test('Then contentType defaults to JSON and timestamps exist', () {
        final response = AiResponse(content: '{}');

        expect(response.content, equals('{}'));
        expect(response.contentType, equals('application/json'));
        expect(response.createdAt, isNotNull);
        expect(response.updatedAt, isNotNull);
      });
    });

    group('When two instances carry the same content', () {
      test('Then they are equal despite different timestamps', () {
        final first = AiResponse(
          content: '{}',
          createdAt: DateTime.utc(2020, 1, 1),
        );
        final second = AiResponse(
          content: '{}',
          createdAt: DateTime.utc(2026, 1, 1),
        );

        expect(first, equals(second));
        expect(first.hashCode, equals(second.hashCode));
      });
    });

    group('When instances differ in content or contentType', () {
      test('Then they are not equal', () {
        final original = AiResponse(content: '{}');

        expect(
          original.copyWith(content: '{"ok":true}'),
          isNot(equals(original)),
        );
        expect(
          original.copyWith(contentType: 'text/markdown'),
          isNot(equals(original)),
        );
      });
    });

    group('When copyWith is called', () {
      test('Then a no-op copy equals the original and keeps createdAt', () {
        final original = AiResponse(
          content: '{}',
          createdAt: DateTime.utc(2020, 1, 1),
          updatedAt: DateTime.utc(2020, 1, 1),
        );
        final copy = original.copyWith();

        expect(copy, equals(original));
        expect(copy.createdAt, equals(original.createdAt));
        expect(copy.updatedAt.isAfter(original.updatedAt), isTrue);
      });
    });
  });
}
