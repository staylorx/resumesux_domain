import 'package:resumesux_domain/src/business/gig.dart';
import 'package:resumesux_domain/src/value_objects/handles/gig_handle.dart';
import 'package:test/test.dart';

void main() {
  group('Given a GigHandle', () {
    group('When constructed with a value', () {
      test('Then it exposes the value and stringifies to it', () {
        const handle = GigHandle('gig-1');

        expect(handle.value, equals('gig-1'));
        expect(handle.toString(), equals('gig-1'));
      });
    });

    group('When two handles carry the same value', () {
      test('Then they are equal and share a hashCode', () {
        const first = GigHandle('gig-1');
        const second = GigHandle('gig-1');

        expect(first, equals(second));
        expect(first.hashCode, equals(second.hashCode));
      });
    });

    group('When two handles carry different values', () {
      test('Then they are not equal', () {
        expect(
          const GigHandle('gig-1'),
          isNot(equals(const GigHandle('gig-2'))),
        );
      });
    });
  });

  group('Given a GigWithHandle', () {
    group('When constructed', () {
      test('Then it stores the handle and the gig', () {
        const handle = GigHandle('gig-1');
        const gig = Gig(title: 'Engineer');
        final paired = GigWithHandle(handle: handle, gig: gig);

        expect(paired.handle, equals(handle));
        expect(paired.gig, equals(gig));
      });
    });
  });
}
