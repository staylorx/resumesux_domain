import 'package:resumesux_domain/src/business/job_req.dart';
import 'package:resumesux_domain/src/value_objects/concern.dart';
import 'package:test/test.dart';

void main() {
  group('Given a JobReq', () {
    JobReq base() => JobReq(
      title: 'Engineer',
      content: 'Build things',
      location: 'Denver',
      salary: '\$120k',
      concern: Concern(name: 'Acme'),
      createdDate: DateTime.utc(2026, 1, 2),
      whereFound: 'Referral',
    );

    group('When constructed with only title and content', () {
      test('Then optional fields are null and contentType is markdown', () {
        final jobReq = JobReq(title: 'Engineer', content: 'Build things');

        expect(jobReq.title, equals('Engineer'));
        expect(jobReq.content, equals('Build things'));
        expect(jobReq.contentType, equals('text/markdown'));
        expect(jobReq.salary, isNull);
        expect(jobReq.location, isNull);
        expect(jobReq.concern, isNull);
        expect(jobReq.createdDate, isNull);
        expect(jobReq.whereFound, isNull);
        expect(jobReq.createdAt, isNotNull);
        expect(jobReq.updatedAt, isNotNull);
      });
    });

    group('When two instances carry the same values', () {
      test('Then they are equal and share a hashCode', () {
        expect(base(), equals(base()));
        expect(base().hashCode, equals(base().hashCode));
      });
    });

    group('When instances differ in a field', () {
      final variants = <String, JobReq Function(JobReq)>{
        'title': (j) => _with(j, title: 'Manager'),
        'content': (j) => j.copyWith(content: 'Ship things'),
        'contentType': (j) => j.copyWith(contentType: 'text/plain'),
        'salary': (j) => _with(j, salary: '\$150k'),
        'location': (j) => _with(j, location: 'Austin'),
        'concern': (j) => _with(j, concern: Concern(name: 'Globex')),
        'createdDate': (j) => _with(j, createdDate: DateTime.utc(2026, 2, 3)),
        'whereFound': (j) => _with(j, whereFound: 'Job board'),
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

    group('When copyWith is passed new content and contentType', () {
      test('Then those fields change and the rest are preserved', () {
        final original = base();
        final copy = original.copyWith(
          content: 'Build other things',
          contentType: 'text/plain',
        );

        expect(copy.title, equals(original.title));
        expect(copy.content, equals('Build other things'));
        expect(copy.contentType, equals('text/plain'));
        expect(copy.salary, equals(original.salary));
        expect(copy.location, equals(original.location));
        expect(copy.concern, equals(original.concern));
        expect(copy.createdDate, equals(original.createdDate));
        expect(copy.whereFound, equals(original.whereFound));
      });
    });
  });
}

JobReq _with(
  JobReq jobReq, {
  String? title,
  String? content,
  String? contentType,
  String? salary,
  String? location,
  Concern? concern,
  DateTime? createdDate,
  String? whereFound,
}) => JobReq(
  title: title ?? jobReq.title,
  content: content ?? jobReq.content,
  contentType: contentType ?? jobReq.contentType,
  salary: salary ?? jobReq.salary,
  location: location ?? jobReq.location,
  concern: concern ?? jobReq.concern,
  createdDate: createdDate ?? jobReq.createdDate,
  whereFound: whereFound ?? jobReq.whereFound,
);
