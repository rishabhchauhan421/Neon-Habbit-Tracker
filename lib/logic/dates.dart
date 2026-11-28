/// Calendar helpers. All dates are local, at midnight.
library;

const monthNames = <String>[
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

const weekdayNames = <String>[
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

DateTime addDays(DateTime d, int n) => DateTime(d.year, d.month, d.day + n);

/// Whole calendar days from [a] to [b] (DST-safe).
int daysBetween(DateTime a, DateTime b) => DateTime.utc(
  b.year,
  b.month,
  b.day,
).difference(DateTime.utc(a.year, a.month, a.day)).inDays;

bool sameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

/// The first day of the week holding [d].
DateTime startOfWeek(DateTime d, {bool monday = true}) =>
    addDays(dateOnly(d), -((d.weekday - (monday ? 1 : 7)) % 7));

/// Index of [d] inside its week, 0 being the first day of the week.
int weekdayIndex(DateTime d, {bool monday = true}) =>
    (d.weekday - (monday ? 1 : 7)) % 7;

String dayKey(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

DateTime parseDayKey(String k) {
  final p = k.split('-');
  return DateTime(int.parse(p[0]), int.parse(p[1]), int.parse(p[2]));
}

String shortMonth(int month) => monthNames[month - 1].substring(0, 3);

/// "17 Nov"
String shortDate(DateTime d) => '${d.day} ${shortMonth(d.month)}';

/// "23 – 29 Nov" or "30 Nov – 6 Dec"
String rangeLabel(DateTime a, DateTime b) => a.month == b.month
    ? '${a.day} – ${b.day} ${shortMonth(b.month)}'
    : '${shortDate(a)} – ${shortDate(b)}';

/// Formats a logged number without trailing zeros: 3.5, 20, 0.25.
String fmtNum(double v) {
  var s = v.toStringAsFixed(2);
  if (s.contains('.')) {
    s = s.replaceFirst(RegExp(r'0+$'), '').replaceFirst(RegExp(r'\.$'), '');
  }
  return s;
}

DateTime startOfMonth(DateTime d) => DateTime(d.year, d.month, 1);

/// Adds [n] calendar months to a first-of-month date.
DateTime addMonths(DateTime d, int n) => DateTime(d.year, d.month + n, 1);

/// Number of days in the month holding [d].
int daysInMonth(DateTime d) => DateTime(d.year, d.month + 1, 0).day;
