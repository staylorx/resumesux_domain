import 'package:resumesux_domain/src/business/job_req.dart';
import 'package:resumesux_domain/src/value_objects/handles/jobreq_handle.dart';
import 'package:test/test.dart';

void main() {
  group('Given a JobReqHandle', () {
    group('When constructed with a value', () {
      test('Then it exposes the value and stringifies to it', () {
        const handle = JobReqHandle('jobreq-1');

        expect(handle.value, equals('jobreq-1'));
        expect(handle.toString(), equals('jobreq-1'));
      });
    });

    group('When two handles carry the same value', () {
      test('Then they are equal and share a hashCode', () {
        const first = JobReqHandle('jobreq-1');
        const second = JobReqHandle('jobreq-1');

        expect(first, equals(second));
        expect(first.hashCode, equals(second.hashCode));
      });
    });

    group('When two handles carry different values', () {
      test('Then they are not equal', () {
        expect(
          const JobReqHandle('jobreq-1'),
          isNot(equals(const JobReqHandle('jobreq-2'))),
        );
      });
    });
  });

  group('Given a JobReqWithHandle', () {
    group('When constructed', () {
      test('Then it stores the handle and the job requirement', () {
        const handle = JobReqHandle('jobreq-1');
        final jobReq = JobReq(title: 'Engineer', content: 'Build things');
        final paired = JobReqWithHandle(handle: handle, jobReq: jobReq);

        expect(paired.handle, equals(handle));
        expect(paired.jobReq, equals(jobReq));
      });
    });
  });
}
