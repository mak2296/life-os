import 'package:flutter_test/flutter_test.dart';
import 'package:life_os/core/scoring/quest.dart';

void main() {
  test('default quests total exactly 100 XP', () {
    expect(defaultQuests.fold(0, (sum, quest) => sum + quest.xp), 100);
  });

  test('duplicate completion IDs cannot duplicate XP', () {
    expect(dailyXp(['focused_work', 'focused_work']), 30);
  });

  test('unknown completion IDs award no XP', () {
    expect(dailyXp(['not_a_quest']), 0);
  });
}

