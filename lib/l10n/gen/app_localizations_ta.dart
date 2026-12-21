// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get navToday => 'இன்று';

  @override
  String get navWeek => 'வாரம்';

  @override
  String get navInsights => 'அலசல்';

  @override
  String get navSettings => 'அமைப்புகள்';

  @override
  String get addHabit => 'பழக்கம் சேர்';

  @override
  String get undo => 'செயல்தவிர்';

  @override
  String get cancel => 'ரத்துசெய்';

  @override
  String get save => 'சேமி';

  @override
  String get add => 'சேர்';

  @override
  String get back => 'பின்செல்';

  @override
  String get close => 'மூடு';

  @override
  String get today => 'இன்று';

  @override
  String get yesterday => 'நேற்று';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நாட்கள்',
      one: '$count நாள்',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வாரங்கள்',
      one: '$count வாரம்',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மாதங்கள்',
      one: '$count மாதம்',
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
      'hr': 'மணிநேரம்',
      'min': 'நிமி.',
      'km': 'கிமீ',
      'mi': 'மைல்',
      'pages': 'பக்கம்',
      'glasses': 'கிளாஸ்',
      'reps': 'முறை',
      'kcal': 'கி.கலோரி',
      'words': 'சொல்',
      'steps': 'ஸ்டெப்',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · திருத்தம்';
  }

  @override
  String get backToToday => 'இன்றைக்குத் திரும்பு';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'தற்போதைய மிக நீண்ட ஸ்ட்ரீக், $count நாட்கள்',
      one: 'தற்போதைய மிக நீண்ட ஸ்ட்ரீக், $count நாள்',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => 'இன்றைய முன்னேற்ற வளையம்';

  @override
  String doneOfTotal({required int done, required int total}) {
    return '$done/$total முடிந்தது';
  }

  @override
  String get onlyMonthlyHint =>
      'மாத இலக்குகள் கீழே உள்ள மாதக் கணக்கில் சேரும்.';

  @override
  String get addHabitHint => 'தொடங்க ஒரு பழக்கத்தைச் சேர்க்கவும்.';

  @override
  String get allDone =>
      'எல்லாம் முடிந்தது. இன்றிரவு எல்லா ஸ்ட்ரீக்கும் பத்திரம்.';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ஸ்ட்ரீக் அணையாமல் இருக்க இன்னும் $count பழக்கங்கள் உள்ளன.',
      one: 'ஸ்ட்ரீக் அணையாமல் இருக்க இன்னும் $count பழக்கம் உள்ளது.',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'அனைத்தும்';

  @override
  String get filterQuitting => 'கைவிடுபவை';

  @override
  String thisMonthHeader({required Object month}) {
    return 'இந்த மாதம் · $month';
  }

  @override
  String get monthlyNotToday => 'மாத இலக்குகள் இன்றைய முன்னேற்றத்தில் சேராது.';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return 'இந்த வாரம் $done/$goal';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return 'இந்த மாதம் $done/$goal';
  }

  @override
  String get quittingStart => 'கைவிடுதல் · இன்றே தொடங்குங்கள்';

  @override
  String quittingDay({required int count}) {
    return 'கைவிடுதல் · தவிர்த்த நாள் $count';
  }

  @override
  String get startStreak => 'இன்றே ஸ்ட்ரீக்கைத் தொடங்குங்கள்';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நாள் ஸ்ட்ரீக்',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '$habit: $month மாத இலக்கு முடிந்தது';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return '$amount சேர்: $habit';
  }

  @override
  String markHabitDone({required Object habit}) {
    return 'முடிந்ததாகக் குறி: $habit';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return 'முடியவில்லை எனக் குறி: $habit';
  }

  @override
  String get openInsights => 'அலசலைத் திற';

  @override
  String get logAmount => 'அளவைப் பதிவுசெய்';

  @override
  String get habitOptions => 'பழக்க விருப்பங்கள்';

  @override
  String doneHeader({required int count}) {
    return 'முடிந்தவை · $count';
  }

  @override
  String get hide => 'மறை';

  @override
  String get show => 'காட்டு';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return '$month மாத இலக்கு முடிந்தது · பதிவு: $date';
  }

  @override
  String monthMetaDays({
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$month மாத இலக்கு முடிந்தது · $done/$goal நாட்கள்';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '$habit: $month மாத இலக்கு முடிந்தது. பதிவு: $date.';
  }

  @override
  String monthDoneDays({
    required Object habit,
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$habit: $month மாத இலக்கு முடிந்தது. $done/$goal நாட்கள் பதிவாகியுள்ளன.';
  }

  @override
  String showDate({required Object date}) {
    return '$date காட்டு';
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
    return '$habit: தவிர்த்த நாள் பதிவானது';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit: தவிர்த்த நாள் பதிவானது ($date)';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit: தவிர்த்த நாள் நீக்கப்பட்டது';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit: தவிர்த்த நாள் நீக்கப்பட்டது ($date)';
  }

  @override
  String markedDone({required Object habit}) {
    return '$habit: முடிந்தது';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '$habit: முடிந்தது ($date)';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '$habit: முடியவில்லை';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '$habit: முடியவில்லை ($date)';
  }

  @override
  String get noHabits => 'இன்னும் பழக்கங்கள் இல்லை';

  @override
  String get noHabitsBody =>
      'நல்ல பழக்கத்தை வளர்க்கலாம், கெட்ட பழக்கத்தைக் கைவிடலாம். டிக் செய்யுங்கள் அல்லது எண்ணைப் பதிவுசெய்யுங்கள், ஸ்ட்ரீக் அணையாமல் பார்த்துக்கொள்ளுங்கள்.';

  @override
  String get createAHabit => 'பழக்கத்தை உருவாக்கு';

  @override
  String get loadSamples => 'மாதிரிப் பழக்கங்களை ஏற்று';

  @override
  String get days => 'நாட்கள்';

  @override
  String get thisWeek => 'இந்த வாரம்';

  @override
  String get lastWeek => 'கடந்த வாரம்';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வாரங்களுக்கு முன்பு',
      one: '$count வாரம் முன்பு',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => 'முந்தைய வாரம்';

  @override
  String get nextWeek => 'அடுத்த வாரம்';

  @override
  String get weekScoreSoFar => 'இதுவரை வார ஸ்கோர்';

  @override
  String get weekScore => 'வார ஸ்கோர்';

  @override
  String checkInsHit({required int hits, required int total}) {
    return '$hits/$total பதிவுகள் முடிந்தன';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'இன்னும் $count நாட்கள்',
      one: 'இன்னும் $count நாள்',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty => 'உங்கள் பழக்கங்கள் இங்கே தெரியும், வரிசைக்கு ஒன்றாக.';

  @override
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  }) {
    return '$month: $done/$goal';
  }

  @override
  String doneOfWeeklyGoal({required int done, required int goal}) {
    return '$done/$goal · வார இலக்கு';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '$done/7 நாட்கள்';
  }

  @override
  String get legendDone => 'முடிந்தது';

  @override
  String get legendPartial => 'பகுதி';

  @override
  String get legendMissed => 'தவறியது';

  @override
  String get legendUpcoming => 'வரவுள்ளது';

  @override
  String get legendMonthDone => 'மாத இலக்கு முடிந்தது';

  @override
  String get stateDone => 'முடிந்தது';

  @override
  String get stateNotDone => 'முடியவில்லை';

  @override
  String get statePartlyDone => 'பகுதி முடிந்தது';

  @override
  String get stateUpcoming => 'வரவுள்ளது';

  @override
  String stateDoneForMonth({required Object month}) {
    return '$month மாத இலக்கு முடிந்தது';
  }

  @override
  String get stateHasNote => 'குறிப்பு உள்ளது';

  @override
  String get tapToClear => 'அழிக்கத் தட்டவும்';

  @override
  String get tapToLog => 'பதிவுசெய்யத் தட்டவும்';

  @override
  String get insightsHeader => 'அலசல்';

  @override
  String get insightsEmpty => 'காட்ட இன்னும் எதுவும் இல்லை';

  @override
  String get insightsEmptyBody =>
      'பழக்கத்தைக் கண்காணிக்கத் தொடங்கியதும் ஸ்ட்ரீக்குகள், போக்குகள், உங்கள் சிறந்த நாட்கள் இங்கே தெரியும்.';

  @override
  String get openTimeline => 'காலவரிசையைத் திற';

  @override
  String get streakUnitDay => 'நாள்\nஸ்ட்ரீக்';

  @override
  String get streakUnitWeek => 'வார\nஸ்ட்ரீக்';

  @override
  String get streakUnitMonth => 'மாத\nஸ்ட்ரீக்';

  @override
  String get bestStreak => 'சிறந்த ஸ்ட்ரீக்';

  @override
  String get runningSince => 'தொடங்கிய நாள்';

  @override
  String get completion => 'நிறைவு';

  @override
  String get thisMonth => 'இந்த மாதம்';

  @override
  String get allTime => 'மொத்தம்';

  @override
  String get completionTrend => 'நிறைவுப் போக்கு';

  @override
  String rangeDays({required int count}) {
    return '$count நா';
  }

  @override
  String trendLabel({required int count}) {
    return 'கடந்த $count நாட்களின் நிறைவுப் போக்கு';
  }

  @override
  String get last20Weeks => 'கடந்த 20 வாரங்கள்';

  @override
  String get tapDayToEdit => 'திருத்த ஒரு நாளைத் தட்டவும்';

  @override
  String get heatmapLabel => 'கடந்த 20 வாரங்களின் நிறைவு வரைபடம்';

  @override
  String get bestDays => 'சிறந்த நாட்கள்';

  @override
  String bestDayWins({required Object weekday}) {
    return '$weekday முதலிடம்';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday, $percent சதவீதம்';
  }

  @override
  String get streakHistory => 'ஸ்ட்ரீக் வரலாறு';

  @override
  String get noStreaks => 'இன்னும் ஸ்ட்ரீக் இல்லை. தொடங்க ஒரே ஒரு நாள் போதும்.';

  @override
  String sinceToday({required Object date}) {
    return '$date – இன்று';
  }

  @override
  String shortDays({required int count}) {
    return '$count நா';
  }

  @override
  String shortWeeks({required int count}) {
    return '$count வா';
  }

  @override
  String shortMonths({required int count}) {
    return '$count மா';
  }

  @override
  String get timeline => 'காலவரிசை';

  @override
  String get logValue => 'மதிப்பைப் பதிவுசெய்';

  @override
  String get editHabit => 'பழக்கத்தைத் திருத்து';

  @override
  String get restore => 'மீட்டெடு';

  @override
  String get archive => 'காப்பகத்தில் வை';

  @override
  String get delete => 'நீக்கு';

  @override
  String deleteTitle({required Object habit}) {
    return 'நீக்கவா: $habit?';
  }

  @override
  String get deleteBody =>
      'இதன் முழு வரலாறும் நீங்கிவிடும். காப்பகத்தில் வைத்தால் வரலாறு அப்படியே இருக்கும்.';

  @override
  String get timelineHeader => 'காலவரிசை';

  @override
  String noteFor({required Object date}) {
    return 'குறிப்பு: $date';
  }

  @override
  String editNoteFor({required Object date}) {
    return 'குறிப்பைத் திருத்து: $date';
  }

  @override
  String get howDidItGo => 'எப்படிப் போனது?';

  @override
  String get markDone => 'முடிந்ததாகக் குறி';

  @override
  String get markNotDone => 'முடியவில்லை எனக் குறி';

  @override
  String get editNote => 'குறிப்பைத் திருத்து';

  @override
  String get addNote => 'குறிப்பு சேர்';

  @override
  String get removeNote => 'குறிப்பை அகற்று';

  @override
  String get habitNotFound => 'பழக்கம் கிடைக்கவில்லை';

  @override
  String get showEarlier => 'முந்தைய மாதங்களைக் காட்டு';

  @override
  String get addNoteToday => 'இன்றைய குறிப்பைச் சேர்';

  @override
  String get note => 'குறிப்பு';

  @override
  String noteLabel({required Object note}) {
    return 'குறிப்பு: $note';
  }

  @override
  String get streak => 'ஸ்ட்ரீக்';

  @override
  String get daysDone => 'முடித்த நாட்கள்';

  @override
  String get timelineHint =>
      'முடிந்ததாகக் குறிக்க அல்லது நீக்க ஒரு நாளைத் தட்டவும். குறிப்புகளுக்கு நீண்ட நேரம் அழுத்தவும்.';

  @override
  String get timelineHintValues =>
      'முடிந்ததாகக் குறிக்க அல்லது நீக்க ஒரு நாளைத் தட்டவும். குறிப்புகளுக்கும் மதிப்புகளுக்கும் நீண்ட நேரம் அழுத்தவும்.';

  @override
  String monthDoneCount({required int count}) {
    return '$count முடிந்தது';
  }

  @override
  String get habitStarted => 'பழக்கம் தொடங்கியது';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நாள் ஸ்ட்ரீக்!',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count வார ஸ்ட்ரீக்!',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count மாத ஸ்ட்ரீக்!',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone இப்படியே தொடருங்கள்.';
  }

  @override
  String targetLine({required Object amount}) {
    return 'தினசரி இலக்கு $amount';
  }

  @override
  String get enterValue => 'மதிப்பை உள்ளிடவும்';

  @override
  String get liveTimer => 'லைவ் டைமர்';

  @override
  String get quickAdd => 'விரைவாகச் சேர்';

  @override
  String get hitTarget => 'இலக்கை எட்டு';

  @override
  String get noteHeader => 'குறிப்பு';

  @override
  String get noteHint => 'எப்படிப் போனது? (விரும்பினால்)';

  @override
  String get monthlyGoal => 'மாத இலக்கு';

  @override
  String get weeklyGoal => 'வார இலக்கு';

  @override
  String get currentStreak => 'தற்போதைய ஸ்ட்ரீக்';

  @override
  String doneOfDays({required int done, required int goal}) {
    return '$done/$goal நாட்கள்';
  }

  @override
  String saveAmount({required Object amount}) {
    return '$amount சேமி';
  }

  @override
  String subtractAmount({required Object amount}) {
    return '$amount கழி';
  }

  @override
  String addAmount({required Object amount}) {
    return '$amount சேர்';
  }

  @override
  String get noTarget => 'தினசரி இலக்கு இல்லை';

  @override
  String percentOfTarget({required Object percent}) {
    return 'இன்றைய இலக்கில் $percent%';
  }

  @override
  String amountToGo({required Object amount}) {
    return 'இன்னும் $amount';
  }

  @override
  String get targetReached => 'இலக்கை எட்டிவிட்டீர்கள்';

  @override
  String get timerOnlyTime =>
      'நிமிடங்கள் அல்லது மணிநேரத்தில் அளவிடும் பழக்கங்களுக்கு மட்டுமே லைவ் டைமர்.';

  @override
  String get pause => 'இடைநிறுத்து';

  @override
  String get start => 'தொடங்கு';

  @override
  String get resume => 'தொடர்';

  @override
  String get addToLog => 'பதிவில் சேர்';

  @override
  String quickAddAmount({required Object amount}) {
    return 'விரைவாகச் சேர்: $amount';
  }

  @override
  String get target => 'இலக்கு';

  @override
  String fillToTarget({required Object amount}) {
    return 'இலக்கு வரை நிரப்பு, $amount';
  }

  @override
  String get clear => 'அழி';

  @override
  String get clearToZero => 'அழித்து பூஜ்ஜியமாக்கு';

  @override
  String typeAmount({required Object unit}) {
    return 'அளவை உள்ளிடவும் ($unit)';
  }

  @override
  String get noteOptional => 'குறிப்பு (விரும்பினால்)';

  @override
  String get timerAndMore => 'டைமர் & பிற';

  @override
  String get options => 'விருப்பங்கள்';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'படி $step/$total';
  }

  @override
  String get continueButton => 'தொடரவும்';

  @override
  String get saveChanges => 'மாற்றங்களைச் சேமி';

  @override
  String get createHabit => 'பழக்கத்தை உருவாக்கு';

  @override
  String get whatTracking => 'எதைக் கண்காணிக்கப் போகிறீர்கள்?';

  @override
  String get whatTrackingBody =>
      'ஒரு நாள் எப்போது முடிந்ததாகக் கணக்கிடப்படும் என்பதைத் தேர்ந்தெடுங்கள். பிறகு மாற்றலாம்.';

  @override
  String get typeTick => 'டிக்';

  @override
  String get typeTickBody => 'முடிந்ததா இல்லையா, நாளுக்கு ஒருமுறை';

  @override
  String get typeMeasurable => 'அளவு';

  @override
  String get typeMeasurableBody =>
      'எண்ணைப் பதிவுசெய்யுங்கள்: நேரம், தூரம், பக்கங்கள், முறைகள்';

  @override
  String get direction => 'பழக்க வகை';

  @override
  String get buildIt => 'வளர்க்க';

  @override
  String get quitIt => 'கைவிட';

  @override
  String get buildBody =>
      'ஒரு நல்ல பழக்கம். முடிக்கும் ஒவ்வொரு நாளும் ஸ்ட்ரீக்கை வளர்க்கும்.';

  @override
  String get quitBody =>
      'நீங்கள் நிறுத்த விரும்பும் பழக்கம். தவிர்க்கும் ஒவ்வொரு நாளும் ஸ்ட்ரீக்கை வளர்க்கும்; மீண்டும் செய்தால் ஸ்ட்ரீக் பூஜ்ஜியமாகும்.';

  @override
  String get makeItYours => 'உங்கள் விருப்பப்படி அமையுங்கள்';

  @override
  String get makeItYoursBody =>
      'பார்த்தவுடனே தெரியும் ஒரு பெயர், ஐகான், ஒளிர்வு.';

  @override
  String get nameHeader => 'பெயர்';

  @override
  String get nameHint => 'எ.கா. காலை ஓட்டம்';

  @override
  String get iconHeader => 'ஐகான்';

  @override
  String iconLabel({required Object icon}) {
    return '$icon ஐகான்';
  }

  @override
  String get glowHeader => 'ஒளிர்வு';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'எலுமிச்சைப் பச்சை',
      'Cyan': 'சியான்',
      'Pink': 'பிங்க்',
      'Violet': 'ஊதா',
      'Orange': 'ஆரஞ்சு',
      'Yellow': 'மஞ்சள்',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => 'எப்படி அளவிடுவீர்கள்?';

  @override
  String get howOften => 'எவ்வளவு அடிக்கடி?';

  @override
  String get unitHeader => 'அலகு';

  @override
  String get customUnit => 'சொந்த அலகு';

  @override
  String get customUnitHint => 'எ.கா. சுற்றுகள்';

  @override
  String get custom => 'சொந்தமாக';

  @override
  String get dailyTargetHeader => 'தினசரி இலக்கு (விரும்பினால்)';

  @override
  String get noTargetHint =>
      'காலியாக விட்டால், பதிவுசெய்யும் எந்த மதிப்பும் முடிந்ததாகக் கணக்கிடப்படும்.';

  @override
  String get goalHeader => 'இலக்கு';

  @override
  String get everyDay => 'தினமும்';

  @override
  String get weekly => 'வாரந்தோறும்';

  @override
  String get monthly => 'மாதந்தோறும்';

  @override
  String get fewerDaysWeek => 'வாரத்திற்குக் குறைவான நாட்கள்';

  @override
  String get fewerDaysMonth => 'மாதத்திற்குக் குறைவான நாட்கள்';

  @override
  String get moreDaysWeek => 'வாரத்திற்கு அதிக நாட்கள்';

  @override
  String get moreDaysMonth => 'மாதத்திற்கு அதிக நாட்கள்';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'நாட்கள் / வாரம்',
      one: 'நாள் / வாரம்',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'நாட்கள் / மாதம்',
      one: 'நாள் / மாதம்',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'வாரத்தில் $count நாட்கள் டிக் செய்யுங்கள். ஓய்வு நாட்கள் ஸ்ட்ரீக்கை முறிக்காது.',
      one:
          'வாரத்தில் $count நாள் டிக் செய்யுங்கள். ஓய்வு நாட்கள் ஸ்ட்ரீக்கை முறிக்காது.',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'மாதத்தில் $count நாட்கள் டிக் செய்யுங்கள். ஓய்வு நாட்கள் ஸ்ட்ரீக்கை முறிக்காது.',
      one:
          'மாதத்தில் $count நாள் டிக் செய்யுங்கள். ஓய்வு நாட்கள் ஸ்ட்ரீக்கை முறிக்காது.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'வாரத்தில் $count நாட்கள் தினசரி இலக்கை எட்டுங்கள். ஓய்வு நாட்கள் ஸ்ட்ரீக்கை முறிக்காது.',
      one:
          'வாரத்தில் $count நாள் தினசரி இலக்கை எட்டுங்கள். ஓய்வு நாட்கள் ஸ்ட்ரீக்கை முறிக்காது.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'மாதத்தில் $count நாட்கள் தினசரி இலக்கை எட்டுங்கள். ஓய்வு நாட்கள் ஸ்ட்ரீக்கை முறிக்காது.',
      one:
          'மாதத்தில் $count நாள் தினசரி இலக்கை எட்டுங்கள். ஓய்வு நாட்கள் ஸ்ட்ரீக்கை முறிக்காது.',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => 'இது எங்கே பொருந்தும்?';

  @override
  String get categoryHeader => 'வகை';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'ஃபிட்னஸ்',
      'Health': 'ஆரோக்கியம்',
      'Nutrition': 'ஊட்டச்சத்து',
      'Study': 'படிப்பு',
      'Work': 'வேலை',
      'Music': 'இசை',
      'Art': 'கலை',
      'Finances': 'நிதி',
      'Social': 'உறவுகள்',
      'Morning': 'காலை',
      'Evening': 'மாலை',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => 'புதிய வகை';

  @override
  String get newCategoryHint => 'எ.கா. மன அமைதி';

  @override
  String get remindMe => 'நினைவூட்டு';

  @override
  String get remindMeBody =>
      'நீங்கள் தேர்வுசெய்யும் நேரத்தில் ஒரு சிறு நினைவூட்டல்';

  @override
  String get reminder => 'நினைவூட்டல்';

  @override
  String reminderTime({required Object time}) {
    return 'நினைவூட்டல் நேரம், $time. மாற்று';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'ஃபிட்னஸ்',
      'Health': 'ஆரோக்கியம்',
      'Mind': 'மனம்',
      'Learn': 'கற்றல்',
      'Work': 'வேலை',
      'Money': 'பணம்',
      'Food': 'உணவு',
      'Home': 'வீடு',
      'Social': 'உறவுகள்',
      'Travel': 'பயணம்',
      'Hobbies': 'பொழுதுபோக்கு',
      'Quit': 'கைவிடுதல்',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'ஓட்டம்',
      'Gym': 'ஜிம்',
      'Read': 'வாசிப்பு',
      'Water': 'தண்ணீர்',
      'Music': 'இசை',
      'Sleep': 'தூக்கம்',
      'Heart': 'இதயம்',
      'Energy': 'ஆற்றல்',
      'Focus': 'கவனம்',
      'Fire': 'நெருப்பு',
      'Quit': 'கைவிடுதல்',
      'Money': 'பணம்',
      'Walk': 'நடை',
      'Cycle': 'சைக்கிள்',
      'Swim': 'நீச்சல்',
      'Yoga': 'யோகா',
      'Hike': 'மலையேற்றம்',
      'Sports': 'விளையாட்டு',
      'Tennis': 'டென்னிஸ்',
      'Basketball': 'கூடைப்பந்து',
      'Martialarts': 'தற்காப்புக் கலை',
      'Stretch': 'ஸ்ட்ரெச்சிங்',
      'Meds': 'மருந்து',
      'Vitamins': 'வைட்டமின்கள்',
      'Weighin': 'எடை பார்த்தல்',
      'Hygiene': 'சுகாதாரம்',
      'Sunlight': 'சூரிய ஒளி',
      'Checkup': 'மருத்துவப் பரிசோதனை',
      'Skincare': 'சருமப் பராமரிப்பு',
      'Rest': 'ஓய்வு',
      'Meditate': 'தியானம்',
      'Journal': 'டைரி',
      'Gratitude': 'நன்றியுணர்வு',
      'Mood': 'மனநிலை',
      'Breathe': 'மூச்சுப் பயிற்சி',
      'Pray': 'பிரார்த்தனை',
      'Study': 'படிப்பு',
      'Language': 'மொழி',
      'Code': 'கோடிங்',
      'Podcast': 'பாட்காஸ்ட்',
      'Idea': 'யோசனை',
      'Science': 'அறிவியல்',
      'Write': 'எழுத்து',
      'Work': 'வேலை',
      'Tasks': 'பணிகள்',
      'Inbox': 'இன்பாக்ஸ்',
      'Plan': 'திட்டம்',
      'Timer': 'டைமர்',
      'Desk': 'கணினி வேலை',
      'Goal': 'இலக்கு',
      'Save': 'பணம் சேமிப்பு',
      'Budget': 'பட்ஜெட்',
      'Invest': 'முதலீடு',
      'Nospend': 'செலவில்லா நாள்',
      'Bills': 'பில்கள்',
      'Eatwell': 'நல்ல உணவு',
      'Cook': 'சமையல்',
      'Veggies': 'காய்கறிகள்',
      'Fruit': 'பழங்கள்',
      'Breakfast': 'காலை உணவு',
      'Coffee': 'காபி',
      'Tea': 'டீ',
      'Mealprep': 'உணவுத் தயாரிப்பு',
      'Clean': 'சுத்தம் செய்தல்',
      'Laundry': 'துணி துவைத்தல்',
      'Dishes': 'பாத்திரம் கழுவுதல்',
      'Makebed': 'படுக்கையை ஒழுங்குபடுத்தல்',
      'Plants': 'செடிகள்',
      'Pet': 'செல்லப்பிராணி',
      'Chores': 'வீட்டு வேலைகள்',
      'Recycle': 'மறுசுழற்சி',
      'Family': 'குடும்பம்',
      'Friends': 'நண்பர்கள்',
      'Call': 'அழைப்பு',
      'Message': 'மெசேஜ்',
      'Kids': 'குழந்தைகள்',
      'Datenight': 'துணையுடன் மாலை',
      'Gift': 'பரிசு',
      'Volunteer': 'தன்னார்வப் பணி',
      'Travel': 'பயணம்',
      'Drive': 'வண்டி ஓட்டுதல்',
      'Train': 'ரயில்',
      'Commute': 'வேலைக்குப் பயணம்',
      'Explore': 'புதிய இடங்கள்',
      'Luggage': 'பெட்டி',
      'Map': 'வரைபடம்',
      'Beach': 'கடற்கரை',
      'Outdoors': 'வெளிப்புறம்',
      'Camp': 'முகாம்',
      'City': 'நகரம்',
      'Sail': 'பாய்மரப் படகு',
      'Art': 'கலை',
      'Photo': 'புகைப்படம்',
      'Games': 'கேம்ஸ்',
      'Piano': 'பியானோ',
      'Garden': 'தோட்டம்',
      'Movies': 'திரைப்படங்கள்',
      'Craft': 'கைவினை',
      'Dance': 'நடனம்',
      'Sing': 'பாட்டு',
      'Puzzle': 'புதிர்',
      'Nosmoking': 'புகைப்பிடிக்காமை',
      'Noalcohol': 'மது அருந்தாமை',
      'Lessphone': 'ஃபோன் குறைவாக',
      'Nojunkfood': 'ஜங்க் ஃபுட் இல்லை',
      'Nosugar': 'சர்க்கரை இல்லை',
      'LessTV': 'டிவி குறைவாக',
      'Nosnooze': 'முதல் அலாரத்தில் எழுதல்',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => 'அமைப்புகள்';

  @override
  String get lookHeader => 'தோற்றம்';

  @override
  String get theme => 'தீம்';

  @override
  String get themeNeonDark => 'நியான் டார்க்';

  @override
  String get glowColor => 'ஒளிர்வு நிறம்';

  @override
  String get preferencesHeader => 'விருப்பத்தேர்வுகள்';

  @override
  String get language => 'மொழி';

  @override
  String get languageSystem => 'ஃபோனில் உள்ளபடி';

  @override
  String get weekStartsOn => 'வாரத்தின் முதல் நாள்';

  @override
  String get reminders => 'நினைவூட்டல்கள்';

  @override
  String get remindersOff => 'எல்லாப் பழக்கங்களுக்கும் ஆஃப்';

  @override
  String get remindersBlocked =>
      'அறிவிப்புகள் தடுக்கப்பட்டுள்ளன. அனுமதிக்கத் தட்டவும்.';

  @override
  String get remindersInexact =>
      'ஒரு மணிநேரம் வரை தாமதமாகலாம். சரியான நேரத்தில் ஒலிக்கத் தட்டவும்.';

  @override
  String get remindersOn =>
      'ஒவ்வொரு பழக்கத்தின் நேரத்திலும் இந்த ஃபோனில் ஒலிக்கும்';

  @override
  String get celebrations => 'கொண்டாட்டங்கள்';

  @override
  String get celebrationsBody =>
      'எல்லாப் பழக்கங்களும் முடிந்ததும் ஒரு பாராட்டு';

  @override
  String get yourDataHeader => 'உங்கள் தரவு';

  @override
  String get archivedHabits => 'காப்பகப் பழக்கங்கள்';

  @override
  String addCount({required int count}) {
    return '$count சேர்';
  }

  @override
  String get eraseAll => 'எல்லாப் பழக்கங்களையும் அழி';

  @override
  String get eraseAllTitle => 'எல்லாப் பழக்கங்களையும் அழிக்கவா?';

  @override
  String get eraseAllBody =>
      'எல்லாப் பழக்கங்களும் அவற்றின் வரலாறும் இந்தச் சாதனத்திலிருந்து நீக்கப்படும்.';

  @override
  String get erase => 'அழி';

  @override
  String get archivedEmpty =>
      'காப்பகம் காலியாக உள்ளது. வரலாற்றை இழக்காமல் ஒரு பழக்கத்தை இடைநிறுத்த, அதன் விருப்பங்களில் இருந்து காப்பகத்தில் வைக்கவும்.';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit, காப்பகத்தில் உள்ளது. விருப்பங்கள்';
  }

  @override
  String get aboutHeader => 'அறிமுகம்';

  @override
  String get version => 'பதிப்பு';

  @override
  String get backupHeader => 'பேக்கப்';

  @override
  String get cloudBackup => 'கிளவுட் பேக்கப்';

  @override
  String get backupUnsupported => 'Android, iPhone ஆப்களில் கிடைக்கும்';

  @override
  String get connected => 'இணைக்கப்பட்டது';

  @override
  String get backupOff => 'ஆஃப். உங்கள் பழக்கங்கள் இந்த ஃபோனிலேயே இருக்கும்.';

  @override
  String get connecting => 'இணைக்கிறது…';

  @override
  String get connect => 'இணை';

  @override
  String get disconnect => 'துண்டி';

  @override
  String disconnectTitle({required Object provider}) {
    return '$provider இணைப்பைத் துண்டிக்கவா?';
  }

  @override
  String disconnectBody({required Object provider}) {
    return 'தானியங்கி பேக்கப் நின்றுவிடும். கடைசி பேக்கப் $provider கணக்கில் இருக்கும், அதைப் பிறகு மீட்டெடுக்கலாம்.';
  }

  @override
  String get autoBackup => 'தானியங்கி பேக்கப்';

  @override
  String get autoBackupOff =>
      '“இப்போது பேக்கப் எடு” என்பதைத் தட்டும்போது மட்டும்';

  @override
  String get autoBackupDaily =>
      'கடைசி பேக்கப் ஒரு நாளுக்கு மேல் பழையதானால், ஆப்பைத் திறக்கும்போது';

  @override
  String get autoBackupWeekly =>
      'கடைசி பேக்கப் ஒரு வாரத்திற்கு மேல் பழையதானால், ஆப்பைத் திறக்கும்போது';

  @override
  String get frequencyOff => 'ஆஃப்';

  @override
  String get frequencyDaily => 'தினமும்';

  @override
  String get frequencyWeekly => 'வாரந்தோறும்';

  @override
  String get backUpNow => 'இப்போது பேக்கப் எடு';

  @override
  String get backingUp => 'பேக்கப் எடுக்கிறது…';

  @override
  String get noBackupYet => 'இன்னும் பேக்கப் இல்லை';

  @override
  String lastBackup({required Object when}) {
    return 'கடைசி பேக்கப்: $when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date, $time';
  }

  @override
  String get restoreFromBackup => 'பேக்கப்பில் இருந்து மீட்டெடு';

  @override
  String get restoreFromBackupBody =>
      'இந்த ஃபோனில் உள்ள பழக்கங்களுக்குப் பதிலாக வரும்';

  @override
  String get restoreTitle => 'பேக்கப்பை மீட்டெடுக்கவா?';

  @override
  String restoreBody({required Object when}) {
    return 'இந்த ஃபோனில் உள்ள எல்லாப் பழக்கங்களும் அமைப்புகளும் நீங்கி, பேக்கப்பில் ($when) உள்ளவை வரும்.';
  }

  @override
  String connectedTo({required Object provider}) {
    return '$provider இணைக்கப்பட்டது.';
  }

  @override
  String get disconnectedNotice =>
      'துண்டிக்கப்பட்டது. உங்கள் பேக்கப் அப்படியே உள்ளது.';

  @override
  String backedUpTo({required Object provider}) {
    return '$provider பேக்கப் முடிந்தது.';
  }

  @override
  String noBackupIn({required Object provider}) {
    return '$provider கணக்கில் இன்னும் பேக்கப் இல்லை.';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'பேக்கப்பில் இருந்து $count பழக்கங்கள் மீட்டெடுக்கப்பட்டன.',
      one: 'பேக்கப்பில் இருந்து $count பழக்கம் மீட்டெடுக்கப்பட்டது.',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed => 'பேக்கப்பில் ஏதோ தவறு நடந்தது. மீண்டும் முயலவும்.';

  @override
  String get backupAccessDenied => 'Google Drive அணுகல் அனுமதிக்கப்படவில்லை.';

  @override
  String get backupSignInCancelled => 'Google உள்நுழைவு ரத்துசெய்யப்பட்டது.';

  @override
  String get backupSignInFailed => 'Google கணக்கில் உள்நுழைய முடியவில்லை.';

  @override
  String get backupSignInAgain =>
      'Google Drive கணக்கில் மீண்டும் உள்நுழைய வேண்டும். “அமைப்புகள்” திறந்து “இப்போது பேக்கப் எடு” என்பதைத் தட்டவும்.';

  @override
  String get backupOffline =>
      'Google Drive உடன் இணைக்க முடியவில்லை. இணைய இணைப்பைச் சரிபார்த்து மீண்டும் முயலவும்.';

  @override
  String get backupStorageFull => 'உங்கள் Google சேமிப்பிடம் நிரம்பிவிட்டது.';

  @override
  String get backupRefused =>
      'Google Drive அணுகலை மறுத்தது. “அமைப்புகள்” பகுதியில் துண்டித்து மீண்டும் இணைக்கவும்.';

  @override
  String get backupServerProblem =>
      'Google Drive சேவையில் சிக்கல். பிறகு முயலவும்.';

  @override
  String get backupICloudOff =>
      'iCloud ஆஃப் ஆக உள்ளது. iPhone “அமைப்புகள்” ஆப்பில் iCloud கணக்கில் உள்நுழைந்து iCloud Drive ஐ ஆன் செய்யவும்.';

  @override
  String get backupICloudProblem => 'iCloud சேவையில் சிக்கல். பிறகு முயலவும்.';

  @override
  String get backupNotOurs => 'இது Neon Habit Tracker பேக்கப் அல்ல.';

  @override
  String get backupNewerVersion =>
      'இந்த பேக்கப் ஆப்பின் புதிய பதிப்பில் எடுக்கப்பட்டது. மீட்டெடுக்க ஆப்பைப் புதுப்பிக்கவும்.';

  @override
  String get backupDamaged => 'பேக்கப் ஃபைல் சேதமடைந்துள்ளது.';

  @override
  String get ringOnTimeTitle => 'சரியான நேரத்தில் ஒலிக்கவா?';

  @override
  String get ringOnTimeBody =>
      'நீங்கள் தேர்ந்தெடுத்த நிமிடத்திலேயே ஒலிக்க, Neon ஆப்பிற்கு அலாரங்களையும் நினைவூட்டல்களையும் Android இல் அனுமதிக்க வேண்டும். இல்லையெனில் நினைவூட்டல்கள் ஒரு மணிநேரம் வரை தாமதமாகலாம்.';

  @override
  String get notNow => 'இப்போது வேண்டாம்';

  @override
  String get allow => 'அனுமதி';

  @override
  String get channelName => 'பழக்க நினைவூட்டல்கள்';

  @override
  String get channelDescription =>
      'ஒவ்வொரு பழக்கத்திற்கும் நீங்கள் அமைத்த நேரத்தில் ஒரு சிறு நினைவூட்டல்';

  @override
  String get reminderQuit =>
      'உறுதியாக இருங்கள். இன்றைய நாளைப் பதிவுசெய்யுங்கள்.';

  @override
  String reminderAmount({required Object amount}) {
    return '$amount: நேரம் வந்துவிட்டது. பதிவுசெய்யத் தட்டவும்.';
  }

  @override
  String get reminderCheckIn => 'பதிவுசெய்யும் நேரம். ஸ்ட்ரீக்கைத் தொடருங்கள்.';

  @override
  String get updateTapToCheck => 'புதுப்பிப்புகளைப் பார்க்கத் தட்டவும்';

  @override
  String get updateChecking => 'புதுப்பிப்புகளைத் தேடுகிறது…';

  @override
  String get updateLatest => 'உங்களிடம் சமீபத்திய பதிப்பு உள்ளது';

  @override
  String get updateAvailable => 'புதுப்பிப்பு உள்ளது. புதுப்பிக்கத் தட்டவும்.';

  @override
  String updateVersionOut({required Object version}) {
    return 'பதிப்பு $version வந்துவிட்டது. புதுப்பிக்கத் தட்டவும்.';
  }

  @override
  String get updateDownloading => 'புதுப்பிப்பு பதிவிறங்குகிறது…';

  @override
  String get updateDownloaded =>
      'புதுப்பிப்பு பதிவிறங்கியது. மறுதொடக்கம் செய்யத் தட்டவும்.';

  @override
  String get updateFailed =>
      'புதுப்பிப்பு முடியவில்லை. மீண்டும் முயலத் தட்டவும்.';

  @override
  String get updateFailedSnack =>
      'புதுப்பிப்பு முடியவில்லை. “அமைப்புகள்” பகுதியில் மீண்டும் முயலலாம்.';

  @override
  String get updateReadyTitle => 'புதுப்பிப்பு தயார்';

  @override
  String get updateReadyBody =>
      'Neon ஆப்பின் புதிய பதிப்பு பதிவிறங்கியது. நிறுவலை முடிக்க மறுதொடக்கம் செய்யவும். உங்கள் பழக்கங்கள் அப்படியே இருக்கும்.';

  @override
  String get restartNow => 'இப்போது மறுதொடக்கு';

  @override
  String get updateNeededTitle => 'புதுப்பிப்பு தேவை';

  @override
  String get updateNeededBody =>
      'Neon ஆப்பின் இந்தப் பதிப்பிற்கு ஒரு முக்கியத் திருத்தம் தேவை. பழக்கங்களைத் தொடர்ந்து கண்காணிக்கப் புதுப்பிக்கவும். உங்கள் பழக்கங்கள் அப்படியே இருக்கும்.';

  @override
  String get update => 'புதுப்பி';

  @override
  String get newVersionTitle => 'புதிய பதிப்பு உள்ளது';

  @override
  String get newVersionBody =>
      'திருத்தங்கள், மேம்பாடுகளுடன் Neon ஆப்பின் புதிய பதிப்பு வந்துவிட்டது. இப்போதே புதுப்பிக்கலாம், அல்லது தொடர்ந்து பயன்படுத்திப் பிறகு புதுப்பிக்கலாம்.';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'திருத்தங்கள், மேம்பாடுகளுடன் Neon $version வந்துவிட்டது. இப்போதே புதுப்பிக்கலாம், அல்லது தொடர்ந்து பயன்படுத்திப் பிறகு புதுப்பிக்கலாம்.';
  }

  @override
  String get later => 'பிறகு';
}
