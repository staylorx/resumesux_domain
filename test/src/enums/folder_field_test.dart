import 'package:resumesux_domain/src/enums/folder_field.dart';
import 'package:test/test.dart';

void main() {
  group('Given a FolderField', () {
    group('When listing all values', () {
      test('Then the six folder name fields are declared in order', () {
        expect(
          FolderField.values,
          equals([
            FolderField.applicant_name,
            FolderField.jobreq_title,
            FolderField.concern,
            FolderField.applicant_location,
            FolderField.jobreq_location,
            FolderField.concern_location,
          ]),
        );
      });
    });

    group('When comparing enum constants', () {
      test('Then equal values compare equal and distinct values differ', () {
        expect(FolderField.values.first, equals(FolderField.applicant_name));
        expect(FolderField.values.first, isNot(equals(FolderField.concern)));
      });
    });
  });
}
