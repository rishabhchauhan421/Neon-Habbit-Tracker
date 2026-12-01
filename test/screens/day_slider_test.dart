import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/logic/dates.dart';
import 'package:neon_habit_tracker/screens/day_slider.dart';
import 'package:neon_habit_tracker/state/habits_cubit.dart';

import '../helpers.dart';

void main() {
  group('daySliderFirstDay', () {
    test('is a year back with no habits', () {
      expect(
        daySliderFirstDay(HabitsState(const []), today),
        addDays(today, -daySliderHistoryDays),
      );
    });

    test('ignores habits younger than a year', () {
      final state = HabitsState([tickHabit(createdAgo: 30)]);
      expect(daySliderFirstDay(state, today), ago(365));
    });

    test('reaches the oldest habit when it is older', () {
      final state = HabitsState([
        tickHabit(id: 'a', createdAgo: 500),
        tickHabit(id: 'b', createdAgo: 400),
      ]);
      expect(daySliderFirstDay(state, today), ago(500));
    });
  });
}
