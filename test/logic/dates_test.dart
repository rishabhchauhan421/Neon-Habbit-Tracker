import 'package:flutter_test/flutter_test.dart';
import 'package:neon_habit_tracker/logic/dates.dart';

void main() {
  group('dayKey / parseDayKey', () {
    test('pads month and day', () {
      expect(dayKey(DateTime(2026, 3, 7)), '2026-03-07');
      expect(dayKey(DateTime(2026, 12, 25, 23, 59)), '2026-12-25');
    });

    test('round trips', () {
      for (final d in [
        DateTime(2024, 2, 29),
        DateTime(2026, 1, 1),
        DateTime(2026, 12, 31),
      ]) {
        expect(parseDayKey(dayKey(d)), d);
      }
    });
  });

  group('day arithmetic', () {
    test('dateOnly drops the time', () {
      expect(
        dateOnly(DateTime(2026, 11, 28, 17, 45, 3)),
        DateTime(2026, 11, 28),
      );
    });

    test('addDays crosses months and years', () {
      expect(addDays(DateTime(2026, 11, 30), 1), DateTime(2026, 12, 1));
      expect(addDays(DateTime(2026, 12, 31), 1), DateTime(2027, 1, 1));
      expect(addDays(DateTime(2026, 3, 1), -1), DateTime(2026, 2, 28));
      expect(addDays(DateTime(2024, 3, 1), -1), DateTime(2024, 2, 29));
    });

    test('addDays stays at midnight across DST changes', () {
      var d = DateTime(2026, 3, 1);
      for (var i = 0; i < 60; i++) {
        d = addDays(d, 1);
        expect(d.hour, 0);
      }
      expect(d, DateTime(2026, 4, 30));
    });

    test('daysBetween', () {
      expect(daysBetween(DateTime(2026, 11, 1), DateTime(2026, 11, 28)), 27);
      expect(daysBetween(DateTime(2026, 11, 28), DateTime(2026, 11, 28)), 0);
      expect(daysBetween(DateTime(2026, 11, 28), DateTime(2026, 11, 1)), -27);
      expect(daysBetween(DateTime(2026, 1, 1), DateTime(2027, 1, 1)), 365);
    });

    test('sameDay ignores time', () {
      expect(
        sameDay(DateTime(2026, 11, 28, 1), DateTime(2026, 11, 28, 23)),
        isTrue,
      );
      expect(sameDay(DateTime(2026, 11, 28), DateTime(2026, 11, 29)), isFalse);
    });
  });

  group('weeks', () {
    test('Monday start', () {
      // 23 Nov 2026 is a Monday.
      for (var d = 23; d <= 29; d++) {
        expect(startOfWeek(DateTime(2026, 11, d)), DateTime(2026, 11, 23));
      }
      expect(startOfWeek(DateTime(2026, 11, 30)), DateTime(2026, 11, 30));
    });

    test('Sunday start', () {
      expect(
        startOfWeek(DateTime(2026, 11, 28), monday: false),
        DateTime(2026, 11, 22),
      );
      expect(
        startOfWeek(DateTime(2026, 11, 29), monday: false),
        DateTime(2026, 11, 29),
      );
    });

    test('weekdayIndex', () {
      expect(weekdayIndex(DateTime(2026, 11, 23)), 0); // Monday
      expect(weekdayIndex(DateTime(2026, 11, 29)), 6); // Sunday
      expect(weekdayIndex(DateTime(2026, 11, 29), monday: false), 0);
      expect(weekdayIndex(DateTime(2026, 11, 28), monday: false), 6);
    });
  });

  group('months', () {
    test('startOfMonth and addMonths', () {
      expect(startOfMonth(DateTime(2026, 11, 28)), DateTime(2026, 11, 1));
      expect(addMonths(DateTime(2026, 11, 1), 1), DateTime(2026, 12, 1));
      expect(addMonths(DateTime(2026, 12, 1), 1), DateTime(2027, 1, 1));
      expect(addMonths(DateTime(2026, 1, 1), -1), DateTime(2025, 12, 1));
    });

    test('daysInMonth', () {
      expect(daysInMonth(DateTime(2026, 2, 10)), 28);
      expect(daysInMonth(DateTime(2024, 2, 10)), 29);
      expect(daysInMonth(DateTime(2026, 11, 1)), 30);
      expect(daysInMonth(DateTime(2026, 12, 31)), 31);
    });
  });

  group('labels', () {
    test('shortDate and shortMonth', () {
      expect(shortMonth(1), 'Jan');
      expect(shortMonth(12), 'Dec');
      expect(shortDate(DateTime(2026, 11, 17)), '17 Nov');
    });

    test('rangeLabel within and across months', () {
      expect(
        rangeLabel(DateTime(2026, 11, 23), DateTime(2026, 11, 29)),
        '23 – 29 Nov',
      );
      expect(
        rangeLabel(DateTime(2026, 11, 30), DateTime(2026, 12, 6)),
        '30 Nov – 6 Dec',
      );
    });

    test('fmtNum trims zeros', () {
      expect(fmtNum(3.5), '3.5');
      expect(fmtNum(20), '20');
      expect(fmtNum(0.25), '0.25');
      expect(fmtNum(0), '0');
      expect(fmtNum(100), '100');
      expect(fmtNum(1.10), '1.1');
      expect(fmtNum(2.005), anyOf('2', '2.01'));
    });
  });
}
