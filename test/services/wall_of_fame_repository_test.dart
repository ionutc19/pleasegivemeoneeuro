import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:plsgiveme1euro/services/wall_of_fame_repository.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('starts empty', () async {
    final repo = LocalWallOfFameRepository();
    expect(await repo.fetchEntries(), isEmpty);
  });

  test('claim appends and persists across a fresh instance', () async {
    final repo = LocalWallOfFameRepository();
    await repo.claim(username: 'Ionut', productId: 'wall_of_fame_lifetime_2_euro');

    final freshRepo = LocalWallOfFameRepository();
    final entries = await freshRepo.fetchEntries();
    expect(entries, hasLength(1));
    expect(entries.first.username, 'Ionut');
  });

  test('nameExists is case-insensitive', () async {
    final repo = LocalWallOfFameRepository();
    await repo.claim(username: 'Ionut', productId: 'wall_of_fame_lifetime_2_euro');

    expect(await repo.nameExists('ionut'), isTrue);
    expect(await repo.nameExists('IONUT'), isTrue);
    expect(await repo.nameExists('someone-else'), isFalse);
  });
}
