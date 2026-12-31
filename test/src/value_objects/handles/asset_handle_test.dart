import 'package:resumesux_domain/src/business/asset.dart';
import 'package:resumesux_domain/src/value_objects/handles/asset_handle.dart';
import 'package:test/test.dart';

void main() {
  group('Given an AssetHandle', () {
    group('When constructed with a value', () {
      test('Then it exposes the value and stringifies to it', () {
        const handle = AssetHandle('asset-1');

        expect(handle.value, equals('asset-1'));
        expect(handle.toString(), equals('asset-1'));
      });
    });

    group('When two handles carry the same value', () {
      test('Then they are equal and share a hashCode', () {
        const first = AssetHandle('asset-1');
        const second = AssetHandle('asset-1');

        expect(first, equals(second));
        expect(first.hashCode, equals(second.hashCode));
      });
    });

    group('When two handles carry different values', () {
      test('Then they are not equal', () {
        expect(
          const AssetHandle('asset-1'),
          isNot(equals(const AssetHandle('asset-2'))),
        );
      });
    });
  });

  group('Given an AssetWithHandle', () {
    group('When constructed', () {
      test('Then it stores the handle and the asset', () {
        const handle = AssetHandle('asset-1');
        final asset = Asset(content: 'BSc Computer Science');
        final paired = AssetWithHandle(handle: handle, asset: asset);

        expect(paired.handle, equals(handle));
        expect(paired.asset, equals(asset));
      });
    });
  });
}
