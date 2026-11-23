import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_mini_golf/oyun_mini_golf.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(minigolfConfig.title.length, 33);
    expect(minigolfConfig.tagline.length, 33);
    for (final s in minigolfConfig.tutorial) {
      expect(s.text.length, 33);
    }
  });

  test('bölümler üretilir ve bot tarafından geçilir', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(minigolfRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: minigolfId, optionalMechanics: minigolfRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(minigolfRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
