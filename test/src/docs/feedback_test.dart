import 'package:resumesux_domain/src/docs/feedback.dart';
import 'package:test/test.dart';

void main() {
  group('Given a Feedback', () {
    group('When constructed with only content', () {
      test('Then contentType defaults to markdown and timestamps exist', () {
        final feedback = Feedback(content: 'Strong fit');

        expect(feedback.content, equals('Strong fit'));
        expect(feedback.contentType, equals('text/markdown'));
        expect(feedback.createdAt, isNotNull);
        expect(feedback.updatedAt, isNotNull);
      });
    });

    group('When two instances carry the same content', () {
      test('Then they are equal despite different timestamps', () {
        final first = Feedback(
          content: 'same',
          createdAt: DateTime.utc(2020, 1, 1),
        );
        final second = Feedback(
          content: 'same',
          createdAt: DateTime.utc(2026, 1, 1),
        );

        expect(first, equals(second));
        expect(first.hashCode, equals(second.hashCode));
      });
    });

    group('When instances differ in content or contentType', () {
      test('Then they are not equal', () {
        final original = Feedback(content: 'Good');

        expect(original.copyWith(content: 'Bad'), isNot(equals(original)));
        expect(
          original.copyWith(contentType: 'text/plain'),
          isNot(equals(original)),
        );
      });
    });

    group('When copyWith is called', () {
      test('Then a no-op copy equals the original and keeps createdAt', () {
        final original = Feedback(
          content: 'Good',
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
