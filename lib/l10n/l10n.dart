/// The app's text in the user's language: the messages generated from the
/// .arb files in this folder, plus dates, numbers and the names of things
/// that are saved in English (units, categories, icons).
library;

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:intl/number_symbols_data.dart' show numberFormatSymbols;

import '../logic/dates.dart';
import '../logic/timeline.dart';
import '../models/habit.dart';
import 'gen/app_localizations.dart';

export 'gen/app_localizations.dart';

/// The languages on offer, by code, named in their own language.
const languageNames = <String, String>{
  'en': 'English',
  'ar': 'العربية',
  'bn': 'বাংলা',
  'de': 'Deutsch',
  'es': 'Español',
  'fil': 'Filipino',
  'fr': 'Français',
  'hi': 'हिन्दी',
  'id': 'Bahasa Indonesia',
  'ja': '日本語',
  'mr': 'मराठी',
  'pt': 'Português',
  'ru': 'Русский',
  'sw': 'Kiswahili',
  'ta': 'தமிழ்',
  'te': 'తెలుగు',
  'tr': 'Türkçe',
  'ur': 'اردو',
  'vi': 'Tiếng Việt',
  'zh': '简体中文',
};

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// The text for [language] (the Settings choice), or for the phone's
/// language when null. For code with no [BuildContext], such as reminders.
AppLocalizations resolveL10n(String? language) => lookupAppLocalizations(
  language != null
      ? Locale(language)
      : basicLocaleListResolution(
          WidgetsBinding.instance.platformDispatcher.locales,
          AppLocalizations.supportedLocales,
        ),
);

final _formats = <String, DateFormat>{};

extension L10nFormat on AppLocalizations {
  bool get _en => localeName == 'en';

  /// Formats with the English pattern [en], or the language's own order for
  /// the [skeleton].
  String _date(DateTime d, String skeleton, [String? en]) {
    final pattern = _en ? en ?? skeleton : skeleton;
    final format = _formats['$localeName $pattern'] ??=
        // Western digits, like every other number in the app.
        DateFormat(pattern, localeName)..useNativeDigits = false;
    return format.format(d);
  }

  /// 1 January 2024 was a Monday.
  static DateTime _onWeekday(int weekday) => DateTime(2024, 1, weekday);

  /// "Monday", for [DateTime.monday]..[DateTime.sunday].
  String weekday(int weekday) => _date(_onWeekday(weekday), 'EEEE');

  /// "Mon"
  String weekdayShort(int weekday) => _date(_onWeekday(weekday), 'EEE');

  /// "M"
  String weekdayLetter(int weekday) => _date(_onWeekday(weekday), 'EEEEE');

  /// "November", on its own.
  String month(DateTime d) => _date(d, 'LLLL');

  /// "Nov", on its own.
  String monthShort(DateTime d) => _date(d, 'LLL');

  /// "November 2026"
  String monthYear(DateTime d) => _date(d, 'yMMMM', 'MMMM y');

  /// "17 Nov"
  String shortDate(DateTime d) => _date(d, 'MMMd', 'd MMM');

  /// "17 Nov 2026"
  String shortDateYear(DateTime d) => _date(d, 'yMMMd', 'd MMM y');

  /// "17 November"
  String longDate(DateTime d) => _date(d, 'MMMMd', 'd MMMM');

  /// "17 November 2026"
  String longDateYear(DateTime d) => _date(d, 'yMMMMd', 'd MMMM y');

  /// "Tuesday 17 November"
  String fullDate(DateTime d) => _date(d, 'MMMMEEEEd', 'EEEE d MMMM');

  /// "Tuesday 17 November 2026"
  String fullDateYear(DateTime d) => _date(d, 'yMMMMEEEEd', 'EEEE d MMMM y');

  /// "Tuesday, 17 Nov 2026"
  String dayTitle(DateTime d) =>
      _en ? '${weekday(d.weekday)}, ${shortDateYear(d)}' : fullDateYear(d);

  /// "Nov 17", on the timeline.
  String eventDate(DateTime d) => _date(d, 'MMMd', 'MMM d');

  /// "23 – 29 Nov" or "30 Nov – 6 Dec"
  String dateRange(DateTime a, DateTime b) => _en && a.month == b.month
      ? '${a.day} – ${shortDate(b)}'
      : '${shortDate(a)} – ${shortDate(b)}';

  /// "Today, 9:05 AM", "Yesterday, 6:30 PM" or "21 Nov, 8:00 AM".
  String backupTime(DateTime at, DateTime now) => dateAndTime(
    date: switch (daysBetween(at, now)) {
      0 => today,
      1 => yesterday,
      _ => at.year == now.year ? shortDate(at) : shortDateYear(at),
    },
    time: _date(at, 'jm', 'h:mm a'),
  );

  /// Upper case that respects the Turkish dotted and dotless i.
  String upper(String s) =>
      (localeName == 'tr' ? s.replaceAll('i', 'İ').replaceAll('ı', 'I') : s)
          .toUpperCase();

  /// Whether "2,5" is two and a half here.
  bool get decimalComma => numberFormatSymbols[localeName]?.DECIMAL_SEP == ',';

  /// A logged number without trailing zeros: "3.5", or "3,5" in German.
  String number(double v) =>
      decimalComma ? fmtNum(v).replaceAll('.', ',') : fmtNum(v);

  /// "3.5 km"
  String amount(double v, String unit) => unit.isEmpty
      ? number(v)
      : amountUnit(amount: number(v), unit: this.unit(unit));

  /// "3.5 km", or "3.5 / 5 km" with a target.
  String progress(double v, double? target, String unit) => target == null
      ? amount(v, unit)
      : amountOfTarget(
          amount: number(v),
          target: number(target),
          unit: this.unit(unit),
        ).trim();

  /// Keeps "+5" in that order in right-to-left text too.
  String plus(String amount) => localeIsRtl ? '\u200E+$amount' : '+$amount';

  bool get localeIsRtl => localeName == 'ar' || localeName == 'ur';

  /// A saved unit as shown: the built-in ones are translated, custom ones
  /// stay as typed.
  String unit(String saved) =>
      unitSteps.containsKey(saved) ? unitName(unit: saved) : saved;

  /// A saved category as shown. Custom ones stay as typed.
  String category(String saved) =>
      defaultCategories.contains(saved) ? categoryName(category: saved) : saved;

  /// What a habit icon shows, such as "Run".
  String icon(HabitIcon icon) =>
      iconName(icon: icon.label.replaceAll(RegExp('[^A-Za-z]'), ''));

  /// "1 day", "3 weeks": a streak in its goal's periods.
  String streakLength(int n, GoalKind goal) => switch (goal) {
    GoalKind.daily => daysCount(count: n),
    GoalKind.weekly => weeksCount(count: n),
    GoalKind.monthly => monthsCount(count: n),
  };

  /// "7-Day Streak!", "Habit started", or the note's text.
  String eventTitle(TimelineEvent e) => switch (e.kind) {
    TimelineEventKind.started => habitStarted,
    TimelineEventKind.streak => switch (e.goal) {
      GoalKind.daily => dayStreakMilestone(count: e.length),
      GoalKind.weekly => weekStreakMilestone(count: e.length),
      GoalKind.monthly => monthStreakMilestone(count: e.length),
    },
    TimelineEventKind.note => e.note!,
  };
}
