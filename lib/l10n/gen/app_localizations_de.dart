// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get navToday => 'Heute';

  @override
  String get navWeek => 'Woche';

  @override
  String get navInsights => 'Statistik';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get addHabit => 'Gewohnheit hinzufügen';

  @override
  String get undo => 'Rückgängig';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';

  @override
  String get add => 'Hinzufügen';

  @override
  String get back => 'Zurück';

  @override
  String get close => 'Schließen';

  @override
  String get today => 'Heute';

  @override
  String get yesterday => 'Gestern';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wochen',
      one: '1 Woche',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate',
      one: '1 Monat',
    );
    return '$_temp0';
  }

  @override
  String amountUnit({required Object amount, required Object unit}) {
    return '$amount $unit';
  }

  @override
  String amountOfTarget({
    required Object amount,
    required Object target,
    required Object unit,
  }) {
    return '$amount / $target $unit';
  }

  @override
  String unitName({required String unit}) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'hr': 'Std',
      'min': 'Min',
      'km': 'km',
      'mi': 'mi',
      'pages': 'Seiten',
      'glasses': 'Gläser',
      'reps': 'Wdh',
      'kcal': 'kcal',
      'words': 'Wörter',
      'steps': 'Schritte',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · BEARBEITEN';
  }

  @override
  String get backToToday => 'Zurück zu heute';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Längste aktive Serie, $count Tage',
      one: 'Längste aktive Serie, 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => 'Fortschrittsring für heute';

  @override
  String doneOfTotal({required int done, required int total}) {
    return '$done von $total erledigt';
  }

  @override
  String get onlyMonthlyHint =>
      'Monatsziele zählen für den Monat, siehe unten.';

  @override
  String get addHabitHint => 'Füge eine Gewohnheit hinzu, um loszulegen.';

  @override
  String get allDone => 'Alles erledigt. Deine Serien sind heute sicher.';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Gewohnheiten, damit deine Serien weiterleben.',
      one: 'Noch 1 Gewohnheit, damit deine Serien weiterleben.',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Alle';

  @override
  String get filterQuitting => 'Abgewöhnen';

  @override
  String thisMonthHeader({required Object month}) {
    return 'DIESER MONAT · $month';
  }

  @override
  String get monthlyNotToday =>
      'Monatsziele zählen nicht zum heutigen Fortschritt.';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return '$done von $goal diese Woche';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return '$done von $goal diesen Monat';
  }

  @override
  String get quittingStart => 'Abgewöhnen · starte heute';

  @override
  String quittingDay({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Abgewöhnen · $count Tage ohne Rückfall',
      one: 'Abgewöhnen · 1 Tag ohne Rückfall',
    );
    return '$_temp0';
  }

  @override
  String get startStreak => 'Starte heute eine Serie';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-Tage-Serie',
      one: '$count-Tages-Serie',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '$habit: Ziel für $month erreicht';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return '$amount zu $habit hinzufügen';
  }

  @override
  String markHabitDone({required Object habit}) {
    return '$habit als erledigt markieren';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return '$habit als nicht erledigt markieren';
  }

  @override
  String get openInsights => 'Statistik öffnen';

  @override
  String get logAmount => 'Menge eintragen';

  @override
  String get habitOptions => 'Optionen der Gewohnheit';

  @override
  String doneHeader({required int count}) {
    return 'ERLEDIGT · $count';
  }

  @override
  String get hide => 'Ausblenden';

  @override
  String get show => 'Anzeigen';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return 'Ziel für $month erreicht · Eintrag: $date';
  }

  @override
  String monthMetaDays({
    required Object month,
    required int done,
    required int goal,
  }) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: 'Ziel für $month erreicht · $done von $goal Tagen',
      one: 'Ziel für $month erreicht · $done von $goal Tag',
    );
    return '$_temp0';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '$habit: Ziel für $month erreicht. Eintrag: $date.';
  }

  @override
  String monthDoneDays({
    required Object habit,
    required Object month,
    required int done,
    required int goal,
  }) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other:
          '$habit: Ziel für $month erreicht. $done von $goal Tagen eingetragen.',
      one: '$habit: Ziel für $month erreicht. $done von $goal Tag eingetragen.',
    );
    return '$_temp0';
  }

  @override
  String showDate({required Object date}) {
    return '$date anzeigen';
  }

  @override
  String loggedAmount({required Object amount, required Object habit}) {
    return '$habit: $amount';
  }

  @override
  String loggedAmountOn({
    required Object amount,
    required Object date,
    required Object habit,
  }) {
    return '$habit: $amount ($date)';
  }

  @override
  String cleanLogged({required Object habit}) {
    return '$habit: Tag ohne Rückfall eingetragen';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit: Tag ohne Rückfall eingetragen ($date)';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit: Tag ohne Rückfall entfernt';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit: Tag ohne Rückfall entfernt ($date)';
  }

  @override
  String markedDone({required Object habit}) {
    return '$habit: als erledigt markiert';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '$habit: als erledigt markiert ($date)';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '$habit: als nicht erledigt markiert';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '$habit: als nicht erledigt markiert ($date)';
  }

  @override
  String get noHabits => 'Noch keine Gewohnheiten';

  @override
  String get noHabitsBody =>
      'Bau eine Routine auf oder leg eine schlechte Gewohnheit ab. Hak sie ab oder trag eine Zahl ein und halte deine Serie am Leben.';

  @override
  String get createAHabit => 'Gewohnheit erstellen';

  @override
  String get loadSamples => 'Beispiele laden';

  @override
  String get days => 'Tage';

  @override
  String get thisWeek => 'DIESE WOCHE';

  @override
  String get lastWeek => 'LETZTE WOCHE';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'VOR $count WOCHEN',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => 'Vorherige Woche';

  @override
  String get nextWeek => 'Nächste Woche';

  @override
  String get weekScoreSoFar => 'Wochenwertung bisher';

  @override
  String get weekScore => 'Wochenwertung';

  @override
  String checkInsHit({required int hits, required int total}) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$hits von $total Check-ins geschafft',
      one: '$hits von $total Check-in geschafft',
    );
    return '$_temp0';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Tage',
      one: 'Noch 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty =>
      'Hier erscheinen deine Gewohnheiten, eine Zeile pro Gewohnheit.';

  @override
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  }) {
    return '$done von $goal im $month';
  }

  @override
  String doneOfWeeklyGoal({required int done, required int goal}) {
    return '$done von $goal · Wochenziel';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '$done von 7 Tagen';
  }

  @override
  String get legendDone => 'Erledigt';

  @override
  String get legendPartial => 'Teilweise';

  @override
  String get legendMissed => 'Verpasst';

  @override
  String get legendUpcoming => 'Kommt noch';

  @override
  String get legendMonthDone => 'Monat geschafft';

  @override
  String get stateDone => 'erledigt';

  @override
  String get stateNotDone => 'nicht erledigt';

  @override
  String get statePartlyDone => 'teilweise erledigt';

  @override
  String get stateUpcoming => 'kommt noch';

  @override
  String stateDoneForMonth({required Object month}) {
    return 'Ziel für $month erreicht';
  }

  @override
  String get stateHasNote => 'mit Notiz';

  @override
  String get tapToClear => 'Tippe zum Löschen';

  @override
  String get tapToLog => 'Tippe zum Eintragen';

  @override
  String get insightsHeader => 'STATISTIK';

  @override
  String get insightsEmpty => 'Noch nichts zu sehen';

  @override
  String get insightsEmptyBody =>
      'Serien, Trends und deine besten Tage erscheinen, sobald du eine Gewohnheit verfolgst.';

  @override
  String get openTimeline => 'Verlauf öffnen';

  @override
  String get streakUnitDay => 'Serie\nin Tagen';

  @override
  String get streakUnitWeek => 'Serie\nin Wochen';

  @override
  String get streakUnitMonth => 'Serie\nin Monaten';

  @override
  String get bestStreak => 'Beste Serie';

  @override
  String get runningSince => 'Läuft seit';

  @override
  String get completion => 'Erfolgsquote';

  @override
  String get thisMonth => 'Dieser Monat';

  @override
  String get allTime => 'Gesamt';

  @override
  String get completionTrend => 'Verlauf der Erfolgsquote';

  @override
  String rangeDays({required int count}) {
    return '${count}T';
  }

  @override
  String trendLabel({required int count}) {
    return 'Verlauf der Erfolgsquote in den letzten $count Tagen';
  }

  @override
  String get last20Weeks => 'Letzte 20 Wochen';

  @override
  String get tapDayToEdit => 'Tag zum Bearbeiten antippen';

  @override
  String get heatmapLabel =>
      'Heatmap der Erfolgsquote für die letzten 20 Wochen';

  @override
  String get bestDays => 'Beste Tage';

  @override
  String bestDayWins({required Object weekday}) {
    return '$weekday liegt vorn';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday, $percent Prozent';
  }

  @override
  String get streakHistory => 'Bisherige Serien';

  @override
  String get noStreaks => 'Noch keine Serien. Ein Tag genügt für den Anfang.';

  @override
  String sinceToday({required Object date}) {
    return '$date – heute';
  }

  @override
  String shortDays({required int count}) {
    return '${count}T';
  }

  @override
  String shortWeeks({required int count}) {
    return '${count}W';
  }

  @override
  String shortMonths({required int count}) {
    return '${count}M';
  }

  @override
  String get timeline => 'Verlauf';

  @override
  String get logValue => 'Wert eintragen';

  @override
  String get editHabit => 'Gewohnheit bearbeiten';

  @override
  String get restore => 'Wiederherstellen';

  @override
  String get archive => 'Archivieren';

  @override
  String get delete => 'Löschen';

  @override
  String deleteTitle({required Object habit}) {
    return '$habit löschen?';
  }

  @override
  String get deleteBody =>
      'Der gesamte Verlauf wird mitgelöscht. Beim Archivieren bleibt er erhalten.';

  @override
  String get timelineHeader => 'VERLAUF';

  @override
  String noteFor({required Object date}) {
    return 'Notiz: $date';
  }

  @override
  String editNoteFor({required Object date}) {
    return 'Notiz bearbeiten: $date';
  }

  @override
  String get howDidItGo => 'Wie lief es?';

  @override
  String get markDone => 'Als erledigt markieren';

  @override
  String get markNotDone => 'Als nicht erledigt markieren';

  @override
  String get editNote => 'Notiz bearbeiten';

  @override
  String get addNote => 'Notiz hinzufügen';

  @override
  String get removeNote => 'Notiz entfernen';

  @override
  String get habitNotFound => 'Gewohnheit nicht gefunden';

  @override
  String get showEarlier => 'Frühere Monate anzeigen';

  @override
  String get addNoteToday => 'Notiz für heute hinzufügen';

  @override
  String get note => 'Notiz';

  @override
  String noteLabel({required Object note}) {
    return 'Notiz: $note';
  }

  @override
  String get streak => 'Serie';

  @override
  String get daysDone => 'Tage erledigt';

  @override
  String get timelineHint =>
      'Tippe auf einen Tag, um ihn als erledigt zu markieren oder das rückgängig zu machen. Für Notizen lange drücken.';

  @override
  String get timelineHintValues =>
      'Tippe auf einen Tag, um ihn als erledigt zu markieren oder das rückgängig zu machen. Für Notizen und Werte lange drücken.';

  @override
  String monthDoneCount({required int count}) {
    return '$count erledigt';
  }

  @override
  String get habitStarted => 'Gewohnheit gestartet';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-Tage-Serie!',
      one: '$count-Tages-Serie!',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-Wochen-Serie!',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-Monats-Serie!',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone Weiter so.';
  }

  @override
  String targetLine({required Object amount}) {
    return 'Tagesziel: $amount';
  }

  @override
  String get enterValue => 'Wert eingeben';

  @override
  String get liveTimer => 'Live-Timer';

  @override
  String get quickAdd => 'SCHNELL HINZUFÜGEN';

  @override
  String get hitTarget => 'Auffüllen';

  @override
  String get noteHeader => 'NOTIZ';

  @override
  String get noteHint => 'Wie lief es? (optional)';

  @override
  String get monthlyGoal => 'Monatsziel';

  @override
  String get weeklyGoal => 'Wochenziel';

  @override
  String get currentStreak => 'Aktuelle Serie';

  @override
  String doneOfDays({required int done, required int goal}) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$done von $goal Tagen',
      one: '$done von $goal Tag',
    );
    return '$_temp0';
  }

  @override
  String saveAmount({required Object amount}) {
    return '$amount speichern';
  }

  @override
  String subtractAmount({required Object amount}) {
    return '$amount abziehen';
  }

  @override
  String addAmount({required Object amount}) {
    return '$amount hinzufügen';
  }

  @override
  String get noTarget => 'Kein Tagesziel';

  @override
  String percentOfTarget({required Object percent}) {
    return '$percent % des heutigen Tagesziels';
  }

  @override
  String amountToGo({required Object amount}) {
    return 'Noch $amount';
  }

  @override
  String get targetReached => 'Tagesziel erreicht';

  @override
  String get timerOnlyTime =>
      'Der Live-Timer ist für Gewohnheiten, die in Minuten oder Stunden gemessen werden.';

  @override
  String get pause => 'Pause';

  @override
  String get start => 'Start';

  @override
  String get resume => 'Fortsetzen';

  @override
  String get addToLog => 'Eintragen';

  @override
  String quickAddAmount({required Object amount}) {
    return '$amount schnell hinzufügen';
  }

  @override
  String get target => 'Tagesziel';

  @override
  String fillToTarget({required Object amount}) {
    return 'Bis zum Tagesziel auffüllen, $amount';
  }

  @override
  String get clear => 'Leeren';

  @override
  String get clearToZero => 'Auf null setzen';

  @override
  String typeAmount({required Object unit}) {
    return 'Menge eingeben ($unit)';
  }

  @override
  String get noteOptional => 'Notiz (optional)';

  @override
  String get timerAndMore => 'Timer & mehr';

  @override
  String get options => 'Optionen';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'Schritt $step von $total';
  }

  @override
  String get continueButton => 'Weiter';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get createHabit => 'Gewohnheit erstellen';

  @override
  String get whatTracking => 'Was möchtest du verfolgen?';

  @override
  String get whatTrackingBody =>
      'Wähle, wann ein Tag als erledigt zählt. Du kannst das später ändern.';

  @override
  String get typeTick => 'Ja oder nein';

  @override
  String get typeTickBody => 'Erledigt oder nicht, einmal am Tag';

  @override
  String get typeMeasurable => 'Messbar';

  @override
  String get typeMeasurableBody =>
      'Trag eine Zahl ein: Zeit, Strecke, Seiten, Wiederholungen';

  @override
  String get direction => 'ART DER GEWOHNHEIT';

  @override
  String get buildIt => 'Angewöhnen';

  @override
  String get quitIt => 'Abgewöhnen';

  @override
  String get buildBody =>
      'Eine positive Routine. Jeder geschaffte Tag verlängert deine Serie.';

  @override
  String get quitBody =>
      'Etwas, womit du aufhören willst. Jeder Tag, an dem du widerstehst, verlängert deine Serie; ein Rückfall setzt sie zurück.';

  @override
  String get makeItYours => 'Mach sie zu deiner';

  @override
  String get makeItYoursBody =>
      'Ein Name, ein Symbol und eine Leuchtfarbe, die du sofort erkennst.';

  @override
  String get nameHeader => 'NAME';

  @override
  String get nameHint => 'z. B. Morgenlauf';

  @override
  String get iconHeader => 'SYMBOL';

  @override
  String iconLabel({required Object icon}) {
    return 'Symbol: $icon';
  }

  @override
  String get glowHeader => 'LEUCHTFARBE';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'Limette',
      'Cyan': 'Cyan',
      'Pink': 'Pink',
      'Violet': 'Violett',
      'Orange': 'Orange',
      'Yellow': 'Gelb',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => 'Wie misst du es?';

  @override
  String get howOften => 'Wie oft?';

  @override
  String get unitHeader => 'EINHEIT';

  @override
  String get customUnit => 'Eigene Einheit';

  @override
  String get customUnitHint => 'z. B. Runden';

  @override
  String get custom => 'Eigene';

  @override
  String get dailyTargetHeader => 'TAGESZIEL (OPTIONAL)';

  @override
  String get noTargetHint =>
      'Lass es leer, dann zählt jeder eingetragene Wert als erledigt.';

  @override
  String get goalHeader => 'ZIEL';

  @override
  String get everyDay => 'Täglich';

  @override
  String get weekly => 'Wöchentlich';

  @override
  String get monthly => 'Monatlich';

  @override
  String get fewerDaysWeek => 'Weniger Tage pro Woche';

  @override
  String get fewerDaysMonth => 'Weniger Tage pro Monat';

  @override
  String get moreDaysWeek => 'Mehr Tage pro Woche';

  @override
  String get moreDaysMonth => 'Mehr Tage pro Monat';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tage pro Woche',
      one: 'Tag pro Woche',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tage pro Monat',
      one: 'Tag pro Monat',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Hak sie an $count Tagen pro Woche ab. Freie Tage unterbrechen die Serie nie.',
      one: 'Hak sie an 1 Tag pro Woche ab. Freie Tage unterbrechen die Serie nie.',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Hak sie an $count Tagen pro Monat ab. Freie Tage unterbrechen die Serie nie.',
      one: 'Hak sie an 1 Tag pro Monat ab. Freie Tage unterbrechen die Serie nie.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Erreiche dein Tagesziel an $count Tagen pro Woche. Freie Tage unterbrechen die Serie nie.',
      one: 'Erreiche dein Tagesziel an 1 Tag pro Woche. Freie Tage unterbrechen die Serie nie.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Erreiche dein Tagesziel an $count Tagen pro Monat. Freie Tage unterbrechen die Serie nie.',
      one: 'Erreiche dein Tagesziel an 1 Tag pro Monat. Freie Tage unterbrechen die Serie nie.',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => 'Wo passt sie hin?';

  @override
  String get categoryHeader => 'KATEGORIE';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'Fitness',
      'Health': 'Gesundheit',
      'Nutrition': 'Ernährung',
      'Study': 'Lernen',
      'Work': 'Arbeit',
      'Music': 'Musik',
      'Art': 'Kunst',
      'Finances': 'Finanzen',
      'Social': 'Soziales',
      'Morning': 'Morgen',
      'Evening': 'Abend',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => 'Neue Kategorie';

  @override
  String get newCategoryHint => 'z. B. Achtsamkeit';

  @override
  String get remindMe => 'Erinnere mich';

  @override
  String get remindMeBody => 'Ein kleiner Anstoß zur gewählten Zeit';

  @override
  String get reminder => 'Erinnerung';

  @override
  String reminderTime({required Object time}) {
    return 'Erinnerungszeit, $time. Ändern';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'Fitness',
      'Health': 'Gesundheit',
      'Mind': 'Psyche',
      'Learn': 'Lernen',
      'Work': 'Arbeit',
      'Money': 'Geld',
      'Food': 'Essen',
      'Home': 'Zuhause',
      'Social': 'Soziales',
      'Travel': 'Reisen',
      'Hobbies': 'Hobbys',
      'Quit': 'Abgewöhnen',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'Laufen',
      'Gym': 'Fitnessstudio',
      'Read': 'Lesen',
      'Water': 'Wasser',
      'Music': 'Musik',
      'Sleep': 'Schlafen',
      'Heart': 'Herz',
      'Energy': 'Energie',
      'Focus': 'Fokus',
      'Fire': 'Feuer',
      'Quit': 'Abgewöhnen',
      'Money': 'Geld',
      'Walk': 'Spazieren',
      'Cycle': 'Radfahren',
      'Swim': 'Schwimmen',
      'Yoga': 'Yoga',
      'Hike': 'Wandern',
      'Sports': 'Sport',
      'Tennis': 'Tennis',
      'Basketball': 'Basketball',
      'Martialarts': 'Kampfsport',
      'Stretch': 'Dehnen',
      'Meds': 'Medikamente',
      'Vitamins': 'Vitamine',
      'Weighin': 'Wiegen',
      'Hygiene': 'Hygiene',
      'Sunlight': 'Sonnenlicht',
      'Checkup': 'Vorsorge',
      'Skincare': 'Hautpflege',
      'Rest': 'Ausruhen',
      'Meditate': 'Meditieren',
      'Journal': 'Tagebuch',
      'Gratitude': 'Dankbarkeit',
      'Mood': 'Stimmung',
      'Breathe': 'Atmen',
      'Pray': 'Beten',
      'Study': 'Lernen',
      'Language': 'Sprache',
      'Code': 'Programmieren',
      'Podcast': 'Podcast',
      'Idea': 'Idee',
      'Science': 'Wissenschaft',
      'Write': 'Schreiben',
      'Work': 'Arbeit',
      'Tasks': 'Aufgaben',
      'Inbox': 'Posteingang',
      'Plan': 'Planen',
      'Timer': 'Timer',
      'Desk': 'Schreibtisch',
      'Goal': 'Ziel',
      'Save': 'Sparen',
      'Budget': 'Budget',
      'Invest': 'Investieren',
      'Nospend': 'Nichts ausgeben',
      'Bills': 'Rechnungen',
      'Eatwell': 'Gut essen',
      'Cook': 'Kochen',
      'Veggies': 'Gemüse',
      'Fruit': 'Obst',
      'Breakfast': 'Frühstück',
      'Coffee': 'Kaffee',
      'Tea': 'Tee',
      'Mealprep': 'Vorkochen',
      'Clean': 'Putzen',
      'Laundry': 'Wäsche',
      'Dishes': 'Abwasch',
      'Makebed': 'Bett machen',
      'Plants': 'Pflanzen',
      'Pet': 'Haustier',
      'Chores': 'Hausarbeit',
      'Recycle': 'Recyceln',
      'Family': 'Familie',
      'Friends': 'Freunde',
      'Call': 'Anrufen',
      'Message': 'Nachricht',
      'Kids': 'Kinder',
      'Datenight': 'Abend zu zweit',
      'Gift': 'Geschenk',
      'Volunteer': 'Ehrenamt',
      'Travel': 'Reisen',
      'Drive': 'Autofahren',
      'Train': 'Zug',
      'Commute': 'Arbeitsweg',
      'Explore': 'Entdecken',
      'Luggage': 'Gepäck',
      'Map': 'Karte',
      'Beach': 'Strand',
      'Outdoors': 'Natur',
      'Camp': 'Zelten',
      'City': 'Stadt',
      'Sail': 'Segeln',
      'Art': 'Kunst',
      'Photo': 'Foto',
      'Games': 'Spiele',
      'Piano': 'Klavier',
      'Garden': 'Garten',
      'Movies': 'Filme',
      'Craft': 'Basteln',
      'Dance': 'Tanzen',
      'Sing': 'Singen',
      'Puzzle': 'Puzzle',
      'Nosmoking': 'Nicht rauchen',
      'Noalcohol': 'Kein Alkohol',
      'Lessphone': 'Weniger Handy',
      'Nojunkfood': 'Kein Junkfood',
      'Nosugar': 'Kein Zucker',
      'LessTV': 'Weniger fernsehen',
      'Nosnooze': 'Keine Schlummertaste',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => 'Einstellungen';

  @override
  String get lookHeader => 'AUSSEHEN';

  @override
  String get theme => 'Design';

  @override
  String get themeNeonDark => 'Neon dunkel';

  @override
  String get glowColor => 'Leuchtfarbe';

  @override
  String get preferencesHeader => 'ALLGEMEIN';

  @override
  String get language => 'Sprache';

  @override
  String get languageSystem => 'Wie auf dem Handy';

  @override
  String get weekStartsOn => 'Wochenbeginn';

  @override
  String get reminders => 'Erinnerungen';

  @override
  String get remindersOff => 'Für alle Gewohnheiten aus';

  @override
  String get remindersBlocked =>
      'Benachrichtigungen sind blockiert. Tippe, um sie zu erlauben.';

  @override
  String get remindersInexact =>
      'Können bis zu einer Stunde zu spät kommen. Tippe für pünktliche Erinnerungen.';

  @override
  String get remindersOn =>
      'Klingeln auf diesem Handy zur Zeit jeder Gewohnheit';

  @override
  String get celebrations => 'Erfolge feiern';

  @override
  String get celebrationsBody =>
      'Ein Jubel, wenn alle Gewohnheiten erledigt sind';

  @override
  String get yourDataHeader => 'DEINE DATEN';

  @override
  String get archivedHabits => 'Archivierte Gewohnheiten';

  @override
  String addCount({required int count}) {
    return '$count hinzufügen';
  }

  @override
  String get eraseAll => 'Alle Gewohnheiten löschen';

  @override
  String get eraseAllTitle => 'Alle Gewohnheiten löschen?';

  @override
  String get eraseAllBody =>
      'Alle Gewohnheiten und ihr Verlauf werden von diesem Gerät gelöscht.';

  @override
  String get erase => 'Löschen';

  @override
  String get archivedEmpty =>
      'Nichts archiviert. Archiviere eine Gewohnheit über ihre Optionen, um sie zu pausieren, ohne den Verlauf zu verlieren.';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit, archiviert. Optionen';
  }

  @override
  String get aboutHeader => 'ÜBER';

  @override
  String get version => 'Version';

  @override
  String get backupHeader => 'BACKUP';

  @override
  String get cloudBackup => 'Cloud-Backup';

  @override
  String get backupUnsupported =>
      'Verfügbar in den Apps für Android und iPhone';

  @override
  String get connected => 'Verbunden';

  @override
  String get backupOff => 'Aus. Deine Gewohnheiten bleiben auf diesem Handy.';

  @override
  String get connecting => 'Verbinden…';

  @override
  String get connect => 'Verbinden';

  @override
  String get disconnect => 'Trennen';

  @override
  String disconnectTitle({required Object provider}) {
    return '$provider trennen?';
  }

  @override
  String disconnectBody({required Object provider}) {
    return 'Automatische Backups werden gestoppt. Dein letztes Backup bleibt in $provider, damit du es später wiederherstellen kannst.';
  }

  @override
  String get autoBackup => 'Automatisches Backup';

  @override
  String get autoBackupOff => 'Nur wenn du auf „Jetzt sichern“ tippst';

  @override
  String get autoBackupDaily =>
      'Beim Öffnen der App, wenn das letzte Backup älter als ein Tag ist';

  @override
  String get autoBackupWeekly =>
      'Beim Öffnen der App, wenn das letzte Backup älter als eine Woche ist';

  @override
  String get frequencyOff => 'Aus';

  @override
  String get frequencyDaily => 'Täglich';

  @override
  String get frequencyWeekly => 'Wöchentlich';

  @override
  String get backUpNow => 'Jetzt sichern';

  @override
  String get backingUp => 'Wird gesichert…';

  @override
  String get noBackupYet => 'Noch kein Backup';

  @override
  String lastBackup({required Object when}) {
    return 'Letztes Backup: $when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date, $time';
  }

  @override
  String get restoreFromBackup => 'Aus Backup wiederherstellen';

  @override
  String get restoreFromBackupBody =>
      'Ersetzt die Gewohnheiten auf diesem Handy';

  @override
  String get restoreTitle => 'Backup wiederherstellen?';

  @override
  String restoreBody({required Object when}) {
    return 'Das Backup ($when) ersetzt alle Gewohnheiten und Einstellungen auf diesem Handy.';
  }

  @override
  String connectedTo({required Object provider}) {
    return 'Mit $provider verbunden.';
  }

  @override
  String get disconnectedNotice => 'Getrennt. Dein Backup ist noch da.';

  @override
  String backedUpTo({required Object provider}) {
    return 'In $provider gesichert.';
  }

  @override
  String noBackupIn({required Object provider}) {
    return 'In $provider gibt es noch kein Backup.';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gewohnheiten aus deinem Backup wiederhergestellt.',
      one: '1 Gewohnheit aus deinem Backup wiederhergestellt.',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed =>
      'Beim Backup ist etwas schiefgelaufen. Versuch es noch einmal.';

  @override
  String get backupAccessDenied =>
      'Der Zugriff auf Google Drive wurde nicht erlaubt.';

  @override
  String get backupSignInCancelled => 'Die Google-Anmeldung wurde abgebrochen.';

  @override
  String get backupSignInFailed => 'Anmeldung bei Google fehlgeschlagen.';

  @override
  String get backupSignInAgain =>
      'Du musst dich erneut bei Google Drive anmelden. Öffne „Einstellungen“ und tippe auf „Jetzt sichern“.';

  @override
  String get backupOffline =>
      'Google Drive ist nicht erreichbar. Prüf deine Verbindung und versuch es noch einmal.';

  @override
  String get backupStorageFull => 'Dein Google-Speicher ist voll.';

  @override
  String get backupRefused =>
      'Google Drive hat den Zugriff verweigert. Trenne die Verbindung unter „Einstellungen“ und verbinde dich neu.';

  @override
  String get backupServerProblem =>
      'Bei Google Drive gab es ein Problem. Versuch es später noch einmal.';

  @override
  String get backupICloudOff =>
      'iCloud ist aus. Melde dich bei iCloud an und aktiviere iCloud Drive in der iPhone-App „Einstellungen“.';

  @override
  String get backupICloudProblem =>
      'Bei iCloud gab es ein Problem. Versuch es später noch einmal.';

  @override
  String get backupNotOurs => 'Das ist kein Backup von Neon Habit Tracker.';

  @override
  String get backupNewerVersion =>
      'Dieses Backup stammt von einer neueren Version der App. Aktualisiere die App, um es wiederherzustellen.';

  @override
  String get backupDamaged => 'Die Backup-Datei ist beschädigt.';

  @override
  String get ringOnTimeTitle => 'Pünktlich klingeln?';

  @override
  String get ringOnTimeBody =>
      'Damit es genau zur gewählten Minute klingelt, musst du in Android Wecker und Erinnerungen für Neon erlauben. Sonst können Erinnerungen bis zu einer Stunde zu spät kommen.';

  @override
  String get notNow => 'Nicht jetzt';

  @override
  String get allow => 'Erlauben';

  @override
  String get channelName => 'Gewohnheitserinnerungen';

  @override
  String get channelDescription =>
      'Ein kleiner Anstoß zur gewählten Zeit für jede Gewohnheit';

  @override
  String get reminderQuit => 'Bleib dran. Mach deinen Check-in für heute.';

  @override
  String reminderAmount({required Object amount}) {
    return 'Zeit für $amount. Tippe zum Eintragen.';
  }

  @override
  String get reminderCheckIn =>
      'Zeit für deinen Check-in. Halte deine Serie am Leben.';

  @override
  String get updateTapToCheck => 'Tippe, um nach Updates zu suchen';

  @override
  String get updateChecking => 'Suche nach Updates…';

  @override
  String get updateLatest => 'Du hast die neueste Version';

  @override
  String get updateAvailable => 'Update verfügbar. Tippe zum Aktualisieren.';

  @override
  String updateVersionOut({required Object version}) {
    return 'Version $version ist da. Tippe zum Aktualisieren.';
  }

  @override
  String get updateDownloading => 'Update wird heruntergeladen…';

  @override
  String get updateDownloaded =>
      'Update heruntergeladen. Tippe zum Neustarten.';

  @override
  String get updateFailed =>
      'Das Update wurde nicht abgeschlossen. Tippe, um es erneut zu versuchen.';

  @override
  String get updateFailedSnack =>
      'Das Update wurde nicht abgeschlossen. Du kannst es unter „Einstellungen“ erneut versuchen.';

  @override
  String get updateReadyTitle => 'Update bereit';

  @override
  String get updateReadyBody =>
      'Die neue Version von Neon ist heruntergeladen. Starte neu, um die Installation abzuschließen. Deine Gewohnheiten bleiben, wie sie sind.';

  @override
  String get restartNow => 'Jetzt neu starten';

  @override
  String get updateNeededTitle => 'Update erforderlich';

  @override
  String get updateNeededBody =>
      'Diese Version von Neon braucht eine wichtige Korrektur. Aktualisiere, um deine Gewohnheiten weiter zu verfolgen. Sie bleiben, wie sie sind.';

  @override
  String get update => 'Aktualisieren';

  @override
  String get newVersionTitle => 'Neue Version verfügbar';

  @override
  String get newVersionBody =>
      'Eine neue Version von Neon mit Korrekturen und Verbesserungen ist da. Aktualisiere jetzt oder mach weiter und aktualisiere später.';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'Neon $version mit Korrekturen und Verbesserungen ist da. Aktualisiere jetzt oder mach weiter und aktualisiere später.';
  }

  @override
  String get later => 'Später';
}
