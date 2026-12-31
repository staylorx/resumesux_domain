import 'package:resumesux_domain/src/business/applicant.dart';
import 'package:resumesux_domain/src/business/asset.dart';
import 'package:resumesux_domain/src/business/gig.dart';
import 'package:resumesux_domain/src/value_objects/address.dart';
import 'package:resumesux_domain/src/value_objects/tags.dart' as domain_tags;
import 'package:test/test.dart' hide Tags;

void main() {
  group('Given an Applicant', () {
    Applicant base() => Applicant(
      name: 'John Doe',
      preferredName: 'Johnny',
      email: 'john.doe@example.com',
      address: const Address(street1: '1 Main St', city: 'Denver'),
      phone: '+1-555-0123',
      linkedin: 'https://linkedin.com/in/johndoe',
      github: 'https://github.com/johndoe',
      portfolio: 'https://johndoe.dev',
      gigs: [Gig(title: 'Engineer', location: 'Denver')],
      assets: [
        Asset(
          content: 'BSc Computer Science',
          tags: domain_tags.Tags.fromList(['education']),
        ),
      ],
    );

    group('When constructed with only required fields', () {
      test('Then optional fields are null and lists are empty', () {
        const applicant = Applicant(name: 'Jane', email: 'jane@example.com');

        expect(applicant.preferredName, isNull);
        expect(applicant.address, isNull);
        expect(applicant.phone, isNull);
        expect(applicant.linkedin, isNull);
        expect(applicant.github, isNull);
        expect(applicant.portfolio, isNull);
        expect(applicant.gigs, isEmpty);
        expect(applicant.assets, isEmpty);
      });
    });

    group('When copyWith is called with no arguments', () {
      test('Then the copy equals the original', () {
        final original = base();

        expect(original.copyWith(), equals(original));
      });
    });

    group('When two instances carry the same values', () {
      test('Then they are equal and share a hashCode', () {
        expect(base(), equals(base()));
        expect(base().hashCode, equals(base().hashCode));
      });
    });

    group('When instances differ only in a field props used to ignore', () {
      final variants = <String, Applicant Function(Applicant)>{
        'preferredName': (a) => a.copyWith(preferredName: 'Jonathan'),
        'address': (a) =>
            a.copyWith(address: const Address(street1: '2 Oak Ave')),
        'phone': (a) => a.copyWith(phone: '+1-555-9999'),
        'linkedin': (a) => a.copyWith(linkedin: 'https://linkedin.com/in/jd'),
        'github': (a) => a.copyWith(github: 'https://github.com/jd'),
        'portfolio': (a) => a.copyWith(portfolio: 'https://jd.example'),
        'gigs': (a) => a.copyWith(gigs: [Gig(title: 'Manager')]),
        'assets': (a) => a.copyWith(assets: [Asset(content: 'MSc')]),
      };

      for (final entry in variants.entries) {
        test('Then they are not equal when only ${entry.key} differs', () {
          final original = base();
          final changed = entry.value(original);

          expect(changed, isNot(equals(original)));
        });
      }
    });

    group('When the gigs list holds equal but distinct instances', () {
      test('Then the Applicants are equal', () {
        final first = Applicant(
          name: 'Jane',
          email: 'jane@example.com',
          gigs: [Gig(title: 'Analyst', dates: '2020-2022')],
        );
        final second = Applicant(
          name: 'Jane',
          email: 'jane@example.com',
          gigs: [Gig(title: 'Analyst', dates: '2020-2022')],
        );

        expect(first, equals(second));
      });
    });
  });
}
