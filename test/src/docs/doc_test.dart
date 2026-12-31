import 'package:equatable/equatable.dart';
import 'package:resumesux_domain/src/docs/doc.dart';
import 'package:test/test.dart';

void main() {
  group('Given a Document', () {
    group('When constructed with explicit values', () {
      test('Then content, contentType and timestamps are stored', () {
        final created = DateTime.utc(2026, 1, 2);
        final updated = DateTime.utc(2026, 1, 3);
        final doc = _StubDocument(
          content: '# Hello',
          contentType: 'text/markdown',
          createdAt: created,
          updatedAt: updated,
        );

        expect(doc.content, equals('# Hello'));
        expect(doc.contentType, equals('text/markdown'));
        expect(doc.createdAt, equals(created));
        expect(doc.updatedAt, equals(updated));
      });
    });

    group('When constructed without timestamps', () {
      test('Then both timestamps default to non-null values', () {
        final doc = _StubDocument(content: 'body');

        expect(doc.createdAt, isNotNull);
        expect(doc.updatedAt, isNotNull);
      });
    });

    group('When comparing two concrete documents', () {
      test('Then equal content compares equal regardless of timestamps', () {
        final first = _StubDocument(
          content: 'same',
          createdAt: DateTime.utc(2020, 1, 1),
        );
        final second = _StubDocument(
          content: 'same',
          createdAt: DateTime.utc(2026, 1, 1),
        );

        expect(first, equals(second));
        expect(first.hashCode, equals(second.hashCode));
        expect(first, isNot(equals(_StubDocument(content: 'different'))));
      });
    });

    group('When copyWith is called on a subclass', () {
      test('Then it returns the subclass type with the replaced fields', () {
        final original = _StubDocument(
          content: 'old',
          contentType: 'text/plain',
          createdAt: DateTime.utc(2020, 1, 1),
        );
        final copy = original.copyWith(
          content: 'new',
          contentType: 'text/markdown',
        );

        expect(copy, isA<_StubDocument>());
        expect(copy.content, equals('new'));
        expect(copy.contentType, equals('text/markdown'));
        expect(copy.createdAt, equals(original.createdAt));
      });
    });
  });
}

class _StubDocument extends Document with Equatable {
  _StubDocument({
    required super.content,
    super.contentType = 'text/plain',
    super.createdAt,
    super.updatedAt,
  });

  @override
  _StubDocument copyWith({String? content, String? contentType}) {
    return _StubDocument(
      content: content ?? this.content,
      contentType: contentType ?? this.contentType,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  @override
  List<Object> get props => [content, contentType];
}
