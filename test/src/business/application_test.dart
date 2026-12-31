import 'package:resumesux_domain/src/business/applicant.dart';
import 'package:resumesux_domain/src/business/application.dart';
import 'package:resumesux_domain/src/business/job_req.dart';
import 'package:resumesux_domain/src/docs/resume.dart';
import 'package:test/test.dart';

void main() {
  group('Given an Application', () {
    Application base() => Application(
      applicant: Applicant(name: 'John Doe', email: 'john.doe@example.com'),
      jobReq: JobReq(
        title: 'Engineer',
        content: 'Build things',
        location: 'Denver',
      ),
      resume: Resume(content: '# John Doe'),
    );

    group('When constructed without optional fields or timestamps', () {
      test('Then optional documents are null and timestamps are set', () {
        final application = base();

        expect(application.applicant.name, equals('John Doe'));
        expect(application.jobReq.title, equals('Engineer'));
        expect(application.resume.content, equals('# John Doe'));
        expect(application.coverLetter, isNull);
        expect(application.feedback, isNull);
        expect(application.createdAt, isNotNull);
        expect(application.updatedAt, isNotNull);
      });
    });

    group('When copyWith is called with no arguments', () {
      test('Then createdAt and updatedAt are preserved', () {
        final original = base();
        final copy = original.copyWith();

        expect(copy.createdAt, equals(original.createdAt));
        expect(copy.updatedAt, equals(original.updatedAt));
      });

      test('Then the copy equals the original', () {
        final original = base();

        expect(original.copyWith(), equals(original));
      });
    });

    group('When copyWith is passed a new updatedAt', () {
      test('Then the passed updatedAt is honoured', () {
        final original = base();
        final next = DateTime.utc(2027, 1, 2, 3, 4, 5);
        final copy = original.copyWith(updatedAt: next);

        expect(copy.updatedAt, equals(next));
        expect(copy.createdAt, equals(original.createdAt));
      });
    });

    group('When two Applications carry the same content', () {
      test('Then they are equal and share a hashCode despite timestamps', () {
        final first = base();
        final second = base();

        expect(first, equals(second));
        expect(first.hashCode, equals(second.hashCode));
      });
    });

    group('When Applications differ in a content field', () {
      test('Then they are not equal', () {
        final original = base();

        expect(
          original.copyWith(resume: Resume(content: '# Someone Else')),
          isNot(equals(original)),
        );
      });
    });
  });
}
