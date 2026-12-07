import 'package:flutter_test/flutter_test.dart';
import 'package:kover/utils/storage/storage_adapter.dart';

void main() {
  test('formats cover keys across all entity types', () {
    expect(CoverType.values.map((t) => StorageAdapter.coverKey(t, 5)), [
      'covers/series/5',
      'covers/volumes/5',
      'covers/chapters/5',
      'covers/collections/5',
      'covers/reading_lists/5',
    ]);
  });

  test('formats chapter and server font storage keys', () {
    expect(StorageAdapter.chapterDir(12), 'chapters/12');
    expect(StorageAdapter.chapterPageKey(12, 3), 'chapters/12/3');
    expect(
      StorageAdapter.chapterResourceKey(12, 'abc123'),
      'chapters/12/resources/abc123',
    );
    expect(StorageAdapter.serverFontKey(7), 'fonts/server/7');
  });
}
