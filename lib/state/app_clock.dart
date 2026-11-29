import '../logic/dates.dart';

/// Where "today" comes from. Tests pass a fixed clock.
class AppClock {
  AppClock([DateTime Function()? now]) : _now = now ?? DateTime.now;

  final DateTime Function() _now;

  DateTime get now => _now();

  DateTime get today => dateOnly(_now());
}
