import 'package:resumesux_domain/src/business/applicant.dart';
import 'package:resumesux_domain/src/business/application.dart';
import 'package:resumesux_domain/src/business/job_req.dart';
import 'package:resumesux_domain/src/docs/resume.dart';
import 'package:resumesux_domain/src/value_objects/handles/application_handle.dart';
import 'package:test/test.dart';

void main() {
  group('Given an ApplicationHandle', () {
    group('When constructed with a value', () {
      test('Then it exposes the value and stringifies to it', () {
        const handle = ApplicationHandle('application-1');

        expect(handle.value, equals('application-1'));
        expect(handle.toString(), equals('application-1'));
      });
    });

    group('When two handles carry the same value', () {
      test('Then they are equal and share a hashCode', () {
        const first = ApplicationHandle('application-1');
        const second = ApplicationHandle('application-1');

        expect(first, equals(second));
        expect(first.hashCode, equals(second.hashCode));
      });
    });

    group('When two handles carry different values', () {
      test('Then they are not equal', () {
        expect(
          const ApplicationHandle('application-1'),
          isNot(equals(const ApplicationHandle('application-2'))),
        );
      });
    });
  });

  group('Given an ApplicationWithHandle', () {
    group('When constructed', () {
      test('Then it stores the handle and the application', () {
        const handle = ApplicationHandle('application-1');
        final application = Application(
          applicant: const Applicant(
            name: 'John Doe',
            email: 'john@example.com',
          ),
          jobReq: JobReq(title: 'Engineer', content: 'Build things'),
          resume: Resume(content: '# John Doe'),
        );
        final paired = ApplicationWithHandle(
          handle: handle,
          application: application,
        );

        expect(paired.handle, equals(handle));
        expect(paired.application, equals(application));
      });
    });
  });
}
