import 'package:resumesux_domain/src/docs/resume.dart';
import 'package:test/test.dart';

void main() {
  group('Given a Resume', () {
    group('When constructed with only content', () {
      test('Then contentType defaults to markdown and timestamps exist', () {
        final resume = Resume(content: '# John Doe');

        expect(resume.content, equals('# John Doe'));
        expect(resume.contentType, equals('text/markdown'));
        expect(resume.createdAt, isNotNull);
        expect(resume.updatedAt, isNotNull);
      });
    });

    group('When two instances carry the same content', () {
      test('Then they are equal despite different timestamps', () {
        final first = Resume(
          content: 'same',
          createdAt: DateTime.utc(2020, 1, 1),
        );
        final second = Resume(
          content: 'same',
          createdAt: DateTime.utc(2026, 1, 1),
        );

        expect(first, equals(second));
        expect(first.hashCode, equals(second.hashCode));
      });
    });

    group('When instances differ in content or contentType', () {
      test('Then they are not equal', () {
        final original = Resume(content: '# One');

        expect(original.copyWith(content: '# Two'), isNot(equals(original)));
        expect(
          original.copyWith(contentType: 'text/plain'),
          isNot(equals(original)),
        );
      });
    });

    group('When copyWith is called', () {
      test('Then a no-op copy equals the original and keeps createdAt', () {
        final original = Resume(
          content: '# One',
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
