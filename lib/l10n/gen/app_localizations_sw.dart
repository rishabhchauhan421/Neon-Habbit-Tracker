// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swahili (`sw`).
class AppLocalizationsSw extends AppLocalizations {
  AppLocalizationsSw([String locale = 'sw']) : super(locale);

  @override
  String get navToday => 'Leo';

  @override
  String get navWeek => 'Wiki';

  @override
  String get navInsights => 'Takwimu';

  @override
  String get navSettings => 'Mipangilio';

  @override
  String get addHabit => 'Ongeza tabia';

  @override
  String get undo => 'Tendua';

  @override
  String get cancel => 'Ghairi';

  @override
  String get save => 'Hifadhi';

  @override
  String get add => 'Ongeza';

  @override
  String get back => 'Rudi';

  @override
  String get close => 'Funga';

  @override
  String get today => 'Leo';

  @override
  String get yesterday => 'Jana';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Siku $count',
      one: 'Siku $count',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wiki $count',
      one: 'Wiki $count',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Miezi $count',
      one: 'Mwezi $count',
    );
    return '$_temp0';
  }

  @override
  String amountUnit({required Object amount, required Object unit}) {
    return '$unit $amount';
  }

  @override
  String amountOfTarget({
    required Object amount,
    required Object target,
    required Object unit,
  }) {
    return '$unit $amount / $target';
  }

  @override
  String unitName({required String unit}) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'hr': 'saa',
      'min': 'dak',
      'km': 'km',
      'mi': 'maili',
      'pages': 'kurasa',
      'glasses': 'glasi',
      'reps': 'marudio',
      'kcal': 'kcal',
      'words': 'maneno',
      'steps': 'hatua',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · UNAHARIRI';
  }

  @override
  String get backToToday => 'Rudi leo';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mfululizo mrefu zaidi unaoendelea, siku $count',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => 'Duara la maendeleo ya leo';

  @override
  String doneOfTotal({required int done, required int total}) {
    return '$done kati ya $total zimekamilika';
  }

  @override
  String get onlyMonthlyHint =>
      'Malengo ya mwezi huhesabiwa kwenye mwezi, hapa chini.';

  @override
  String get addHabitHint => 'Ongeza tabia ili uanze.';

  @override
  String get allDone =>
      'Zote zimekamilika. Kila mfululizo uko salama usiku huu.';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zimebaki tabia $count ili mfululizo wako usizimike.',
      one: 'Imebaki tabia $count ili mfululizo wako usizimike.',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Zote';

  @override
  String get filterQuitting => 'Kuacha';

  @override
  String thisMonthHeader({required Object month}) {
    return 'MWEZI HUU · $month';
  }

  @override
  String get monthlyNotToday =>
      'Malengo ya mwezi hayahesabiwi kwenye maendeleo ya leo.';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return '$done kati ya $goal wiki hii';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return '$done kati ya $goal mwezi huu';
  }

  @override
  String get quittingStart => 'Kuacha · anza leo';

  @override
  String quittingDay({required int count}) {
    return 'Kuacha · siku ya $count bila kurudia';
  }

  @override
  String get startStreak => 'Anza mfululizo leo';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mfululizo wa siku $count',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '$habit: lengo la $month limekamilika';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return 'Ongeza $amount kwenye $habit';
  }

  @override
  String markHabitDone({required Object habit}) {
    return 'Weka alama kuwa imekamilika: $habit';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return 'Weka alama kuwa haijakamilika: $habit';
  }

  @override
  String get openInsights => 'Fungua takwimu';

  @override
  String get logAmount => 'Rekodi kiasi';

  @override
  String get habitOptions => 'Chaguo za tabia';

  @override
  String doneHeader({required int count}) {
    return 'ZILIZOKAMILIKA · $count';
  }

  @override
  String get hide => 'Ficha';

  @override
  String get show => 'Onyesha';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return 'Lengo la $month limekamilika · ilirekodiwa $date';
  }

  @override
  String monthMetaDays({
    required Object month,
    required int done,
    required int goal,
  }) {
    return 'Lengo la $month limekamilika · siku $done kati ya $goal';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '$habit: lengo la $month limekamilika. Ilirekodiwa $date.';
  }

  @override
  String monthDoneDays({
    required Object habit,
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$habit: lengo la $month limekamilika. Siku $done kati ya $goal zimerekodiwa.';
  }

  @override
  String showDate({required Object date}) {
    return 'Onyesha $date';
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
    return '$habit: $amount, $date';
  }

  @override
  String cleanLogged({required Object habit}) {
    return '$habit: siku bila kurudia imerekodiwa';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit: siku bila kurudia imerekodiwa, $date';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit: siku bila kurudia imeondolewa';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit: siku bila kurudia imeondolewa, $date';
  }

  @override
  String markedDone({required Object habit}) {
    return '$habit: imekamilika';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '$habit: imekamilika, $date';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '$habit: haijakamilika';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '$habit: haijakamilika, $date';
  }

  @override
  String get noHabits => 'Bado hakuna tabia';

  @override
  String get noHabitsBody =>
      'Jenga utaratibu mzuri au acha tabia mbaya. Weka tiki au rekodi namba, na mfululizo wako usizimike.';

  @override
  String get createAHabit => 'Unda tabia';

  @override
  String get loadSamples => 'Pakia tabia za mfano';

  @override
  String get days => 'Siku';

  @override
  String get thisWeek => 'WIKI HII';

  @override
  String get lastWeek => 'WIKI ILIYOPITA';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'WIKI $count ZILIZOPITA',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => 'Wiki iliyotangulia';

  @override
  String get nextWeek => 'Wiki inayofuata';

  @override
  String get weekScoreSoFar => 'Alama za wiki hadi sasa';

  @override
  String get weekScore => 'Alama za wiki';

  @override
  String checkInsHit({required int hits, required int total}) {
    return 'Rekodi $hits kati ya $total zimekamilika';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zimebaki siku $count',
      one: 'Imebaki siku $count',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty =>
      'Tabia zako huonekana hapa, kila tabia na mstari wake.';

  @override
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  }) {
    return '$done kati ya $goal · $month';
  }

  @override
  String doneOfWeeklyGoal({required int done, required int goal}) {
    return '$done kati ya $goal · lengo la wiki';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return 'Siku $done kati ya 7';
  }

  @override
  String get legendDone => 'Imekamilika';

  @override
  String get legendPartial => 'Kiasi';

  @override
  String get legendMissed => 'Imekosa';

  @override
  String get legendUpcoming => 'Ijayo';

  @override
  String get legendMonthDone => 'Lengo la mwezi limekamilika';

  @override
  String get stateDone => 'imekamilika';

  @override
  String get stateNotDone => 'haijakamilika';

  @override
  String get statePartlyDone => 'imekamilika kiasi';

  @override
  String get stateUpcoming => 'ijayo';

  @override
  String stateDoneForMonth({required Object month}) {
    return 'lengo la $month limekamilika';
  }

  @override
  String get stateHasNote => 'ina dokezo';

  @override
  String get tapToClear => 'Gusa ili kufuta';

  @override
  String get tapToLog => 'Gusa ili kurekodi';

  @override
  String get insightsHeader => 'TAKWIMU';

  @override
  String get insightsEmpty => 'Bado hakuna cha kuonyesha';

  @override
  String get insightsEmptyBody =>
      'Mfululizo, mwelekeo na siku zako bora huonekana unapoanza kufuatilia tabia.';

  @override
  String get openTimeline => 'Fungua historia';

  @override
  String get streakUnitDay => 'mfululizo\nwa siku';

  @override
  String get streakUnitWeek => 'mfululizo\nwa wiki';

  @override
  String get streakUnitMonth => 'mfululizo\nwa miezi';

  @override
  String get bestStreak => 'Mfululizo bora';

  @override
  String get runningSince => 'Unaendelea tangu';

  @override
  String get completion => 'Ukamilishaji';

  @override
  String get thisMonth => 'Mwezi huu';

  @override
  String get allTime => 'Wakati wote';

  @override
  String get completionTrend => 'Mwelekeo wa ukamilishaji';

  @override
  String rangeDays({required int count}) {
    return 'Siku $count';
  }

  @override
  String trendLabel({required int count}) {
    return 'Mwelekeo wa ukamilishaji kwa siku $count zilizopita';
  }

  @override
  String get last20Weeks => 'Wiki 20 zilizopita';

  @override
  String get tapDayToEdit => 'Gusa siku ili kuhariri';

  @override
  String get heatmapLabel => 'Ramani ya ukamilishaji kwa wiki 20 zilizopita';

  @override
  String get bestDays => 'Siku bora';

  @override
  String bestDayWins({required Object weekday}) {
    return '$weekday inaongoza';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday, asilimia $percent';
  }

  @override
  String get streakHistory => 'Historia ya mfululizo';

  @override
  String get noStreaks =>
      'Bado hakuna mfululizo. Siku moja tu inatosha kuanza.';

  @override
  String sinceToday({required Object date}) {
    return '$date – leo';
  }

  @override
  String shortDays({required int count}) {
    return '$count sk';
  }

  @override
  String shortWeeks({required int count}) {
    return '$count wk';
  }

  @override
  String shortMonths({required int count}) {
    return '$count mz';
  }

  @override
  String get timeline => 'Historia';

  @override
  String get logValue => 'Rekodi thamani';

  @override
  String get editHabit => 'Hariri tabia';

  @override
  String get restore => 'Rejesha';

  @override
  String get archive => 'Weka kwenye kumbukumbu';

  @override
  String get delete => 'Futa';

  @override
  String deleteTitle({required Object habit}) {
    return 'Ungependa kufuta $habit?';
  }

  @override
  String get deleteBody =>
      'Historia yake yote itafutwa pia. Ukiiweka kwenye kumbukumbu, historia itabaki.';

  @override
  String get timelineHeader => 'HISTORIA';

  @override
  String noteFor({required Object date}) {
    return 'Dokezo la $date';
  }

  @override
  String editNoteFor({required Object date}) {
    return 'Hariri dokezo la $date';
  }

  @override
  String get howDidItGo => 'Ilikuwaje?';

  @override
  String get markDone => 'Imekamilika';

  @override
  String get markNotDone => 'Haijakamilika';

  @override
  String get editNote => 'Hariri dokezo';

  @override
  String get addNote => 'Ongeza dokezo';

  @override
  String get removeNote => 'Ondoa dokezo';

  @override
  String get habitNotFound => 'Tabia haijapatikana';

  @override
  String get showEarlier => 'Onyesha miezi ya awali';

  @override
  String get addNoteToday => 'Ongeza dokezo la leo';

  @override
  String get note => 'Dokezo';

  @override
  String noteLabel({required Object note}) {
    return 'Dokezo: $note';
  }

  @override
  String get streak => 'Mfululizo';

  @override
  String get daysDone => 'Siku zilizokamilika';

  @override
  String get timelineHint =>
      'Gusa siku ili kuikamilisha au kuitendua. Bonyeza kwa muda mrefu kwa madokezo.';

  @override
  String get timelineHintValues =>
      'Gusa siku ili kuikamilisha au kuitendua. Bonyeza kwa muda mrefu kwa madokezo na thamani.';

  @override
  String monthDoneCount({required int count}) {
    return 'Zimekamilika $count';
  }

  @override
  String get habitStarted => 'Tabia ilianza';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mfululizo wa Siku $count!',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mfululizo wa Wiki $count!',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mfululizo wa Miezi $count!',
      one: 'Mfululizo wa Mwezi $count!',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone Endelea hivyo hivyo.';
  }

  @override
  String targetLine({required Object amount}) {
    return 'lengo la siku $amount';
  }

  @override
  String get enterValue => 'Weka thamani';

  @override
  String get liveTimer => 'Kipima muda';

  @override
  String get quickAdd => 'ONGEZA HARAKA';

  @override
  String get hitTarget => 'Fikia lengo';

  @override
  String get noteHeader => 'DOKEZO';

  @override
  String get noteHint => 'Ilikuwaje? (si lazima)';

  @override
  String get monthlyGoal => 'Lengo la mwezi';

  @override
  String get weeklyGoal => 'Lengo la wiki';

  @override
  String get currentStreak => 'Mfululizo wa sasa';

  @override
  String doneOfDays({required int done, required int goal}) {
    return 'Siku $done kati ya $goal';
  }

  @override
  String saveAmount({required Object amount}) {
    return 'Hifadhi $amount';
  }

  @override
  String subtractAmount({required Object amount}) {
    return 'Punguza $amount';
  }

  @override
  String addAmount({required Object amount}) {
    return 'Ongeza $amount';
  }

  @override
  String get noTarget => 'Hakuna lengo la siku';

  @override
  String percentOfTarget({required Object percent}) {
    return '$percent% ya lengo la leo';
  }

  @override
  String amountToGo({required Object amount}) {
    return 'Bado $amount';
  }

  @override
  String get targetReached => 'Lengo limefikiwa';

  @override
  String get timerOnlyTime =>
      'Kipima muda ni cha tabia zinazopimwa kwa dakika au saa.';

  @override
  String get pause => 'Sitisha';

  @override
  String get start => 'Anza';

  @override
  String get resume => 'Endelea';

  @override
  String get addToLog => 'Ongeza kwenye rekodi';

  @override
  String quickAddAmount({required Object amount}) {
    return 'Ongeza haraka $amount';
  }

  @override
  String get target => 'Lengo';

  @override
  String fillToTarget({required Object amount}) {
    return 'Jaza hadi lengo, $amount';
  }

  @override
  String get clear => 'Futa';

  @override
  String get clearToZero => 'Futa hadi sifuri';

  @override
  String typeAmount({required Object unit}) {
    return 'Andika kiasi ($unit)';
  }

  @override
  String get noteOptional => 'Dokezo (si lazima)';

  @override
  String get timerAndMore => 'Kipima muda na zaidi';

  @override
  String get options => 'Chaguo';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'Hatua ya $step kati ya $total';
  }

  @override
  String get continueButton => 'Endelea';

  @override
  String get saveChanges => 'Hifadhi mabadiliko';

  @override
  String get createHabit => 'Unda tabia';

  @override
  String get whatTracking => 'Unafuatilia nini?';

  @override
  String get whatTrackingBody =>
      'Chagua jinsi siku inavyohesabiwa kuwa imekamilika. Unaweza kubadilisha baadaye.';

  @override
  String get typeTick => 'Tiki';

  @override
  String get typeTickBody => 'Imekamilika au la, mara moja kwa siku';

  @override
  String get typeMeasurable => 'Inayopimika';

  @override
  String get typeMeasurableBody =>
      'Rekodi namba: muda, umbali, kurasa, marudio';

  @override
  String get direction => 'AINA YA TABIA';

  @override
  String get buildIt => 'Jenga';

  @override
  String get quitIt => 'Acha';

  @override
  String get buildBody =>
      'Utaratibu mzuri. Kila siku unayokamilisha huongeza mfululizo wako.';

  @override
  String get quitBody =>
      'Tabia unayotaka kuacha. Kila siku unayojizuia huongeza mfululizo wako; ukirudia, unaanza upya.';

  @override
  String get makeItYours => 'Ifanye iwe yako';

  @override
  String get makeItYoursBody =>
      'Jina, ikoni na mng\'ao utakaoutambua mara moja.';

  @override
  String get nameHeader => 'JINA';

  @override
  String get nameHint => 'k.m. Kukimbia asubuhi';

  @override
  String get iconHeader => 'IKONI';

  @override
  String iconLabel({required Object icon}) {
    return 'Ikoni ya $icon';
  }

  @override
  String get glowHeader => 'MNG\'AO';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'Kijani ndimu',
      'Cyan': 'Samawati',
      'Pink': 'Waridi',
      'Violet': 'Zambarau',
      'Orange': 'Chungwa',
      'Yellow': 'Manjano',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => 'Unaipimaje?';

  @override
  String get howOften => 'Mara ngapi?';

  @override
  String get unitHeader => 'KIPIMO';

  @override
  String get customUnit => 'Kipimo chako';

  @override
  String get customUnitHint => 'k.m. mizunguko';

  @override
  String get custom => 'Maalum';

  @override
  String get dailyTargetHeader => 'LENGO LA SIKU (SI LAZIMA)';

  @override
  String get noTargetHint =>
      'Ukiacha wazi, thamani yoyote utakayorekodi itahesabiwa kuwa imekamilika.';

  @override
  String get goalHeader => 'LENGO';

  @override
  String get everyDay => 'Kila siku';

  @override
  String get weekly => 'Kwa wiki';

  @override
  String get monthly => 'Kwa mwezi';

  @override
  String get fewerDaysWeek => 'Siku chache zaidi kwa wiki';

  @override
  String get fewerDaysMonth => 'Siku chache zaidi kwa mwezi';

  @override
  String get moreDaysWeek => 'Siku nyingi zaidi kwa wiki';

  @override
  String get moreDaysMonth => 'Siku nyingi zaidi kwa mwezi';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'siku kwa wiki',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'siku kwa mwezi',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Weka tiki siku $count kwa wiki. Siku za mapumziko hazikatizi mfululizo.',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Weka tiki siku $count kwa mwezi. Siku za mapumziko hazikatizi mfululizo.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Fikia lengo la siku mara $count kwa wiki. Siku za mapumziko hazikatizi mfululizo.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Fikia lengo la siku mara $count kwa mwezi. Siku za mapumziko hazikatizi mfululizo.',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => 'Inafaa wapi?';

  @override
  String get categoryHeader => 'KATEGORIA';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'Mazoezi',
      'Health': 'Afya',
      'Nutrition': 'Lishe',
      'Study': 'Masomo',
      'Work': 'Kazi',
      'Music': 'Muziki',
      'Art': 'Sanaa',
      'Finances': 'Fedha',
      'Social': 'Jamii',
      'Morning': 'Asubuhi',
      'Evening': 'Jioni',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => 'Kategoria mpya';

  @override
  String get newCategoryHint => 'k.m. Utulivu wa akili';

  @override
  String get remindMe => 'Nikumbushe';

  @override
  String get remindMeBody => 'Kikumbusho kidogo kwa wakati unaochagua';

  @override
  String get reminder => 'Kikumbusho';

  @override
  String reminderTime({required Object time}) {
    return 'Wakati wa kikumbusho, $time. Badilisha';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'Mazoezi',
      'Health': 'Afya',
      'Mind': 'Akili',
      'Learn': 'Kujifunza',
      'Work': 'Kazi',
      'Money': 'Pesa',
      'Food': 'Chakula',
      'Home': 'Nyumbani',
      'Social': 'Jamii',
      'Travel': 'Safari',
      'Hobbies': 'Burudani',
      'Quit': 'Kuacha',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'Kukimbia',
      'Gym': 'Gym',
      'Read': 'Kusoma',
      'Water': 'Maji',
      'Music': 'Muziki',
      'Sleep': 'Usingizi',
      'Heart': 'Moyo',
      'Energy': 'Nguvu',
      'Focus': 'Umakini',
      'Fire': 'Moto',
      'Quit': 'Kuacha',
      'Money': 'Pesa',
      'Walk': 'Kutembea',
      'Cycle': 'Baiskeli',
      'Swim': 'Kuogelea',
      'Yoga': 'Yoga',
      'Hike': 'Kupanda milima',
      'Sports': 'Michezo',
      'Tennis': 'Tenisi',
      'Basketball': 'Mpira wa kikapu',
      'Martialarts': 'Sanaa za mapigano',
      'Stretch': 'Kunyoosha viungo',
      'Meds': 'Dawa',
      'Vitamins': 'Vitamini',
      'Weighin': 'Kupima uzito',
      'Hygiene': 'Usafi wa mwili',
      'Sunlight': 'Mwanga wa jua',
      'Checkup': 'Uchunguzi wa afya',
      'Skincare': 'Utunzaji wa ngozi',
      'Rest': 'Mapumziko',
      'Meditate': 'Kutafakari',
      'Journal': 'Shajara',
      'Gratitude': 'Shukrani',
      'Mood': 'Hali ya moyo',
      'Breathe': 'Kupumua',
      'Pray': 'Sala',
      'Study': 'Masomo',
      'Language': 'Lugha',
      'Code': 'Programu za kompyuta',
      'Podcast': 'Podikasti',
      'Idea': 'Wazo',
      'Science': 'Sayansi',
      'Write': 'Kuandika',
      'Work': 'Kazi',
      'Tasks': 'Majukumu',
      'Inbox': 'Kikasha',
      'Plan': 'Mpango',
      'Timer': 'Kipima muda',
      'Desk': 'Kazi ya kompyuta',
      'Goal': 'Lengo',
      'Save': 'Kuweka akiba',
      'Budget': 'Bajeti',
      'Invest': 'Uwekezaji',
      'Nospend': 'Siku bila matumizi',
      'Bills': 'Bili',
      'Eatwell': 'Kula vizuri',
      'Cook': 'Kupika',
      'Veggies': 'Mboga',
      'Fruit': 'Matunda',
      'Breakfast': 'Kifungua kinywa',
      'Coffee': 'Kahawa',
      'Tea': 'Chai',
      'Mealprep': 'Maandalizi ya mlo',
      'Clean': 'Kusafisha',
      'Laundry': 'Kufua nguo',
      'Dishes': 'Kuosha vyombo',
      'Makebed': 'Kutandika kitanda',
      'Plants': 'Mimea',
      'Pet': 'Mnyama kipenzi',
      'Chores': 'Kazi za nyumbani',
      'Recycle': 'Kuchakata taka',
      'Family': 'Familia',
      'Friends': 'Marafiki',
      'Call': 'Simu',
      'Message': 'Ujumbe',
      'Kids': 'Watoto',
      'Datenight': 'Miadi ya wapenzi',
      'Gift': 'Zawadi',
      'Volunteer': 'Kujitolea',
      'Travel': 'Safari',
      'Drive': 'Kuendesha gari',
      'Train': 'Treni',
      'Commute': 'Safari ya kazini',
      'Explore': 'Kuvumbua',
      'Luggage': 'Mizigo',
      'Map': 'Ramani',
      'Beach': 'Ufukwe',
      'Outdoors': 'Nje',
      'Camp': 'Kambi',
      'City': 'Jiji',
      'Sail': 'Mashua',
      'Art': 'Sanaa',
      'Photo': 'Picha',
      'Games': 'Michezo ya video',
      'Piano': 'Piano',
      'Garden': 'Bustani',
      'Movies': 'Filamu',
      'Craft': 'Kazi za mikono',
      'Dance': 'Kucheza dansi',
      'Sing': 'Kuimba',
      'Puzzle': 'Fumbo',
      'Nosmoking': 'Bila sigara',
      'Noalcohol': 'Bila pombe',
      'Lessphone': 'Simu kidogo',
      'Nojunkfood': 'Bila vyakula ovyo',
      'Nosugar': 'Bila sukari',
      'LessTV': 'TV kidogo',
      'Nosnooze': 'Kuamka kengele ya kwanza',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => 'Mipangilio';

  @override
  String get lookHeader => 'MWONEKANO';

  @override
  String get theme => 'Mandhari';

  @override
  String get themeNeonDark => 'Neon nyeusi';

  @override
  String get glowColor => 'Rangi ya mng\'ao';

  @override
  String get preferencesHeader => 'MAPENDELEO';

  @override
  String get language => 'Lugha';

  @override
  String get languageSystem => 'Sawa na simu';

  @override
  String get weekStartsOn => 'Wiki huanza';

  @override
  String get reminders => 'Vikumbusho';

  @override
  String get remindersOff => 'Vimezimwa kwa kila tabia';

  @override
  String get remindersBlocked => 'Arifa zimezuiwa. Gusa ili kuruhusu.';

  @override
  String get remindersInexact =>
      'Vinaweza kuchelewa hadi saa moja. Gusa ili vilie kwa wakati.';

  @override
  String get remindersOn => 'Hulia kwenye simu hii kwa wakati wa kila tabia';

  @override
  String get celebrations => 'Sherehe';

  @override
  String get celebrationsBody => 'Shangwe kila tabia inapokamilika';

  @override
  String get yourDataHeader => 'DATA YAKO';

  @override
  String get archivedHabits => 'Tabia kwenye kumbukumbu';

  @override
  String addCount({required int count}) {
    return 'Ongeza $count';
  }

  @override
  String get eraseAll => 'Futa tabia zote';

  @override
  String get eraseAllTitle => 'Ungependa kufuta tabia zote?';

  @override
  String get eraseAllBody =>
      'Kila tabia na historia yake itafutwa kwenye kifaa hiki.';

  @override
  String get erase => 'Futa';

  @override
  String get archivedEmpty =>
      'Hakuna kitu kwenye kumbukumbu. Weka tabia kwenye kumbukumbu kupitia chaguo zake ili kuisitisha bila kupoteza historia yake.';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit, kwenye kumbukumbu. Chaguo';
  }

  @override
  String get aboutHeader => 'KUHUSU';

  @override
  String get version => 'Toleo';

  @override
  String get backupHeader => 'NAKALA RUDUFU';

  @override
  String get cloudBackup => 'Nakala kwenye wingu';

  @override
  String get backupUnsupported =>
      'Inapatikana kwenye programu za Android na iPhone';

  @override
  String get connected => 'Imeunganishwa';

  @override
  String get backupOff => 'Imezimwa. Tabia zako hubaki kwenye simu hii.';

  @override
  String get connecting => 'Inaunganisha…';

  @override
  String get connect => 'Unganisha';

  @override
  String get disconnect => 'Tenganisha';

  @override
  String disconnectTitle({required Object provider}) {
    return 'Ungependa kutenganisha $provider?';
  }

  @override
  String disconnectBody({required Object provider}) {
    return 'Nakala za kiotomatiki zitasimama. Nakala yako ya mwisho itabaki kwenye $provider, ili uweze kuirejesha baadaye.';
  }

  @override
  String get autoBackup => 'Nakala za kiotomatiki';

  @override
  String get autoBackupOff => 'Unapogusa “Hifadhi nakala sasa” tu';

  @override
  String get autoBackupDaily =>
      'Unapofungua programu, ikiwa nakala ya mwisho ina zaidi ya siku moja';

  @override
  String get autoBackupWeekly =>
      'Unapofungua programu, ikiwa nakala ya mwisho ina zaidi ya wiki moja';

  @override
  String get frequencyOff => 'Imezimwa';

  @override
  String get frequencyDaily => 'Kila siku';

  @override
  String get frequencyWeekly => 'Kila wiki';

  @override
  String get backUpNow => 'Hifadhi nakala sasa';

  @override
  String get backingUp => 'Inahifadhi nakala…';

  @override
  String get noBackupYet => 'Bado hakuna nakala';

  @override
  String lastBackup({required Object when}) {
    return 'Nakala ya mwisho: $when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date, $time';
  }

  @override
  String get restoreFromBackup => 'Rejesha kutoka kwenye nakala';

  @override
  String get restoreFromBackupBody =>
      'Hubadilisha tabia zilizo kwenye simu hii';

  @override
  String get restoreTitle => 'Ungependa kurejesha nakala?';

  @override
  String restoreBody({required Object when}) {
    return 'Nakala ya $when itachukua nafasi ya kila tabia na mipangilio kwenye simu hii.';
  }

  @override
  String connectedTo({required Object provider}) {
    return 'Imeunganishwa na $provider.';
  }

  @override
  String get disconnectedNotice => 'Imetenganishwa. Nakala yako bado ipo.';

  @override
  String backedUpTo({required Object provider}) {
    return 'Nakala imehifadhiwa kwenye $provider.';
  }

  @override
  String noBackupIn({required Object provider}) {
    return 'Bado hakuna nakala kwenye $provider.';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tabia $count zimerejeshwa kutoka kwenye nakala yako.',
      one: 'Tabia $count imerejeshwa kutoka kwenye nakala yako.',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed => 'Hitilafu imetokea kwenye nakala. Jaribu tena.';

  @override
  String get backupAccessDenied => 'Ufikiaji wa Google Drive haukuruhusiwa.';

  @override
  String get backupSignInCancelled => 'Kuingia kwenye Google kumeghairiwa.';

  @override
  String get backupSignInFailed => 'Imeshindwa kuingia kwenye Google.';

  @override
  String get backupSignInAgain =>
      'Google Drive inahitaji uingie tena. Fungua “Mipangilio” kisha uguse “Hifadhi nakala sasa”.';

  @override
  String get backupOffline =>
      'Imeshindwa kufikia Google Drive. Angalia muunganisho wako kisha ujaribu tena.';

  @override
  String get backupStorageFull => 'Hifadhi yako ya Google imejaa.';

  @override
  String get backupRefused =>
      'Google Drive imekataa ufikiaji. Tenganisha kisha uunganishe tena kwenye “Mipangilio”.';

  @override
  String get backupServerProblem =>
      'Google Drive imepata hitilafu. Jaribu tena baadaye.';

  @override
  String get backupICloudOff =>
      'iCloud imezimwa. Ingia kwenye iCloud na uwashe iCloud Drive katika programu ya Mipangilio ya iPhone.';

  @override
  String get backupICloudProblem =>
      'iCloud imepata hitilafu. Jaribu tena baadaye.';

  @override
  String get backupNotOurs => 'Hii si nakala ya Neon Habit Tracker.';

  @override
  String get backupNewerVersion =>
      'Nakala hii iliundwa na toleo jipya zaidi la programu. Sasisha programu ili uirejeshe.';

  @override
  String get backupDamaged => 'Faili ya nakala imeharibika.';

  @override
  String get ringOnTimeTitle => 'Vilie kwa wakati?';

  @override
  String get ringOnTimeBody =>
      'Ili vikumbusho vilie dakika ile ile uliyochagua, Android inahitaji uruhusu kengele na vikumbusho vya Neon. Bila hivyo, vikumbusho vinaweza kuchelewa hadi saa moja.';

  @override
  String get notNow => 'Si sasa';

  @override
  String get allow => 'Ruhusu';

  @override
  String get channelName => 'Vikumbusho vya tabia';

  @override
  String get channelDescription =>
      'Kikumbusho kidogo kwa wakati uliowekea kila tabia';

  @override
  String get reminderQuit => 'Usikate tamaa. Rekodi siku ya leo.';

  @override
  String reminderAmount({required Object amount}) {
    return 'Wakati umefika: $amount. Gusa ili kurekodi.';
  }

  @override
  String get reminderCheckIn =>
      'Wakati wa kurekodi umefika. Endeleza mfululizo wako.';

  @override
  String get updateTapToCheck => 'Gusa ili kuangalia masasisho';

  @override
  String get updateChecking => 'Inaangalia masasisho…';

  @override
  String get updateLatest => 'Una toleo jipya zaidi';

  @override
  String get updateAvailable => 'Sasisho linapatikana. Gusa ili kusasisha.';

  @override
  String updateVersionOut({required Object version}) {
    return 'Toleo la $version limetoka. Gusa ili kusasisha.';
  }

  @override
  String get updateDownloading => 'Inapakua sasisho…';

  @override
  String get updateDownloaded => 'Sasisho limepakuliwa. Gusa ili kuwasha upya.';

  @override
  String get updateFailed => 'Sasisho halikukamilika. Gusa ili kujaribu tena.';

  @override
  String get updateFailedSnack =>
      'Sasisho halikukamilika. Unaweza kujaribu tena kwenye “Mipangilio”.';

  @override
  String get updateReadyTitle => 'Sasisho liko tayari';

  @override
  String get updateReadyBody =>
      'Toleo jipya la Neon limepakuliwa. Washa programu upya ili kumaliza kulisakinisha. Tabia zako zitabaki kama zilivyo.';

  @override
  String get restartNow => 'Washa upya sasa';

  @override
  String get updateNeededTitle => 'Sasisho linahitajika';

  @override
  String get updateNeededBody =>
      'Toleo hili la Neon linahitaji marekebisho muhimu. Sasisha ili uendelee kufuatilia tabia zako. Tabia zako zitabaki kama zilivyo.';

  @override
  String get update => 'Sasisha';

  @override
  String get newVersionTitle => 'Toleo jipya linapatikana';

  @override
  String get newVersionBody =>
      'Toleo jipya la Neon limetoka likiwa na marekebisho na maboresho. Sasisha sasa, au endelea na usasishe baadaye.';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'Neon $version imetoka ikiwa na marekebisho na maboresho. Sasisha sasa, au endelea na usasishe baadaye.';
  }

  @override
  String get later => 'Baadaye';
}
