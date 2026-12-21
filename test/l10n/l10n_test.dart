import 'dart:convert';
import 'dart:io';
import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:neon_habit_tracker/l10n/l10n.dart';
import 'package:neon_habit_tracker/models/habit.dart';
import 'package:neon_habit_tracker/screens/quick_log_sheet.dart';
import 'package:neon_habit_tracker/theme.dart';

import '../helpers.dart';

AppLocalizations of(String code) => lookupAppLocalizations(Locale(code));

void main() {
  setUpAll(initializeDateFormatting);

  final codes = languageNames.keys.toList();

  group('languages', () {
    test('twenty, each with a translation and a name in Settings', () {
      expect(codes, hasLength(20));
      expect(
        AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet(),
        codes.toSet(),
      );
      expect(AppLocalizations.supportedLocales.first.languageCode, 'en');
    });

    test('every language has every message', () {
      Set<String> keys(String code) => {
        for (final k in (jsonDecode(
          File('lib/l10n/app_$code.arb').readAsStringSync(),
        ) as Map).keys.cast<String>())
          if (!k.startsWith('@')) k,
      };
      final wanted = keys('en');
      for (final c in codes) {
        expect(keys(c), wanted, reason: c);
      }
    });

    test('Android and iOS offer the same languages', () {
      final android = File('android/app/src/main/res/xml/locales_config.xml')
          .readAsStringSync();
      final ios = File('ios/Runner/Info.plist').readAsStringSync();
      for (final c in codes) {
        final tag = c == 'zh' ? 'zh-Hans' : c;
        expect(android, contains('android:name="$tag"'));
        expect(ios, contains('<string>$tag</string>'));
      }
    });

    test('saved names are all translated', () {
      for (final c in codes) {
        final l = of(c);
        for (final u in unitSteps.keys) {
          expect(l.unit(u), isNotEmpty, reason: '$c $u');
        }
        for (final i in habitIcons) {
          expect(l.icon(i), isNotEmpty, reason: '$c ${i.label}');
        }
      }
      for (final u in unitSteps.keys) {
        expect(en.unit(u), u);
      }
      for (final i in habitIcons) {
        expect(en.icon(i), i.label);
      }
      for (final cat in defaultCategories) {
        expect(en.category(cat), cat);
      }
      for (final g in habitIconGroups) {
        expect(en.iconGroup(group: g), g);
      }
      for (final n in Neon.paletteNames) {
        expect(en.colorName(color: n), n);
      }
    });

    test('custom units and categories stay as typed', () {
      expect(of('de').unit('laps'), 'laps');
      expect(of('de').category('Mindfulness'), 'Mindfulness');
    });
  });

  group('dates in English', () {
    final d = DateTime(2026, 11, 17);
    test('keep the short day-first style', () {
      expect(en.shortDate(d), '17 Nov');
      expect(en.shortDateYear(d), '17 Nov 2026');
      expect(en.longDate(d), '17 November');
      expect(en.fullDate(d), 'Tuesday 17 November');
      expect(en.monthYear(d), 'November 2026');
      expect(en.eventDate(d), 'Nov 17');
      expect(en.dayTitle(d), 'Tuesday, 17 Nov 2026');
      expect(en.month(d), 'November');
      expect(en.monthShort(DateTime(2026, 12)), 'Dec');
      expect(
        [for (var i = 1; i <= 7; i++) en.weekdayLetter(i)].join(),
        'MTWTFSS',
      );
      expect(en.weekday(DateTime.sunday), 'Sunday');
    });

    test('week ranges', () {
      expect(
        en.dateRange(DateTime(2026, 11, 23), DateTime(2026, 11, 29)),
        '23 – 29 Nov',
      );
      expect(
        en.dateRange(DateTime(2026, 11, 30), DateTime(2026, 12, 6)),
        '30 Nov – 6 Dec',
      );
    });

    test('backup times', () {
      final now = DateTime(2026, 11, 28, 14);
      String at(DateTime d) => en.backupTime(d, now);
      expect(at(DateTime(2026, 11, 28, 9, 5)), 'Today, 9:05 AM');
      expect(at(DateTime(2026, 11, 27, 18, 30)), 'Yesterday, 6:30 PM');
      expect(at(DateTime(2026, 11, 28, 12)), 'Today, 12:00 PM');
      expect(at(DateTime(2026, 11, 28)), 'Today, 12:00 AM');
      expect(at(DateTime(2026, 11, 21, 8)), '21 Nov, 8:00 AM');
      expect(at(DateTime(2025, 12, 31, 23, 59)), '31 Dec 2025, 11:59 PM');
    });
  });

  group('other languages', () {
    test('dates use their own words and order, in Western digits', () {
      final d = DateTime(2026, 11, 17);
      expect(of('de').longDate(d), '17. November');
      expect(of('ja').longDate(d), '11月17日');
      expect(of('es').month(d), 'noviembre');
      expect(of('ru').month(d), 'ноябрь');
      expect(of('ru').longDate(d), '17 ноября');
      for (final c in codes) {
        expect(of(c).shortDateYear(d), contains('2026'), reason: c);
      }
    });

    test('streak lengths follow the plural rules', () {
      expect(en.streakLength(1, GoalKind.daily), '1 day');
      expect(en.streakLength(0, GoalKind.weekly), '0 weeks');
      expect(en.streakLength(3, GoalKind.monthly), '3 months');
      final ru = of('ru');
      final forms = {
        for (final n in [1, 2, 5])
          ru.streakLength(n, GoalKind.daily).replaceAll('$n', ''),
      };
      expect(forms, hasLength(3));
    });

    test('decimal comma', () {
      expect(of('de').number(2.5), '2,5');
      expect(en.number(2.5), '2.5');
      expect(of('hi').number(2.5), '2.5');
      expect(of('de').decimalComma, isTrue);
      expect(parseAmount('1.500', decimalComma: true), 1500);
      expect(parseAmount('1.500,5', decimalComma: true), 1500.5);
      expect(parseAmount('2,5', decimalComma: true), 2.5);
      expect(parseAmount('2.5', decimalComma: true), 2.5);
      expect(parseAmount('1,500'), 1500);
    });

    test('Turkish upper case keeps its dots', () {
      expect(of('tr').upper('ilk ışık'), 'İLK IŞIK');
      expect(en.upper('in'), 'IN');
    });
  });
}
