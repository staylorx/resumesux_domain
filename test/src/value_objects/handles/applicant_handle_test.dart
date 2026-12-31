import 'package:resumesux_domain/src/business/applicant.dart';
import 'package:resumesux_domain/src/value_objects/handles/applicant_handle.dart';
import 'package:test/test.dart';

void main() {
  group('Given an ApplicantHandle', () {
    group('When constructed with a value', () {
      test('Then it exposes the value and stringifies to it', () {
        const handle = ApplicantHandle('applicant-1');

        expect(handle.value, equals('applicant-1'));
        expect(handle.toString(), equals('applicant-1'));
      });
    });

    group('When two handles carry the same value', () {
      test('Then they are equal and share a hashCode', () {
        const first = ApplicantHandle('applicant-1');
        const second = ApplicantHandle('applicant-1');

        expect(first, equals(second));
        expect(first.hashCode, equals(second.hashCode));
      });
    });

    group('When two handles carry different values', () {
      test('Then they are not equal', () {
        expect(
          const ApplicantHandle('applicant-1'),
          isNot(equals(const ApplicantHandle('applicant-2'))),
        );
      });
    });
  });

  group('Given an ApplicantWithHandle', () {
    group('When constructed', () {
      test('Then it stores the handle and the applicant', () {
        const handle = ApplicantHandle('applicant-1');
        const applicant = Applicant(
          name: 'John Doe',
          email: 'john@example.com',
        );
        final paired = ApplicantWithHandle(
          handle: handle,
          applicant: applicant,
        );

        expect(paired.handle, equals(handle));
        expect(paired.applicant, equals(applicant));
      });
    });
  });
}
