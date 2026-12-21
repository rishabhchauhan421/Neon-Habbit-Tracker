// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get navToday => 'ఈరోజు';

  @override
  String get navWeek => 'వారం';

  @override
  String get navInsights => 'గణాంకాలు';

  @override
  String get navSettings => 'సెట్టింగ్స్';

  @override
  String get addHabit => 'అలవాటును జోడించండి';

  @override
  String get undo => 'రద్దు';

  @override
  String get cancel => 'వద్దు';

  @override
  String get save => 'సేవ్ చేయండి';

  @override
  String get add => 'జోడించండి';

  @override
  String get back => 'వెనుకకు';

  @override
  String get close => 'మూసివేయండి';

  @override
  String get today => 'ఈరోజు';

  @override
  String get yesterday => 'నిన్న';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రోజులు',
      one: '$count రోజు',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count వారాలు',
      one: '$count వారం',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count నెలలు',
      one: '$count నెల',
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
      'hr': 'గం.',
      'min': 'నిమి.',
      'km': 'కి.మీ.',
      'mi': 'మైళ్లు',
      'pages': 'పేజీలు',
      'glasses': 'గ్లాసులు',
      'reps': 'రెప్స్',
      'kcal': 'కి.కేలరీలు',
      'words': 'పదాలు',
      'steps': 'అడుగులు',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · ఎడిటింగ్';
  }

  @override
  String get backToToday => 'ఈరోజుకు తిరిగి వెళ్లండి';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ప్రస్తుత అతి పొడవైన స్ట్రీక్, $count రోజులు',
      one: 'ప్రస్తుత అతి పొడవైన స్ట్రీక్, $count రోజు',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => 'ఈరోజు ప్రోగ్రెస్ రింగ్';

  @override
  String doneOfTotal({required int done, required int total}) {
    return '$done/$total పూర్తి';
  }

  @override
  String get onlyMonthlyHint =>
      'నెలవారీ లక్ష్యాలు కింద ఉన్న నెల లెక్కలోకి వస్తాయి.';

  @override
  String get addHabitHint => 'ప్రారంభించడానికి ఒక అలవాటును జోడించండి.';

  @override
  String get allDone =>
      'అన్నీ పూర్తయ్యాయి. ఈ రాత్రికి మీ స్ట్రీక్‌లన్నీ సురక్షితం.';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'మీ స్ట్రీక్‌లు ఆరిపోకుండా ఉండాలంటే ఇంకా $count అలవాట్లు మిగిలి ఉన్నాయి.',
      one: 'మీ స్ట్రీక్ ఆరిపోకుండా ఉండాలంటే ఇంకా $count అలవాటు మిగిలి ఉంది.',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'అన్నీ';

  @override
  String get filterQuitting => 'మానేసేవి';

  @override
  String thisMonthHeader({required Object month}) {
    return 'ఈ నెల · $month';
  }

  @override
  String get monthlyNotToday =>
      'నెలవారీ లక్ష్యాలు ఈరోజు ప్రోగ్రెస్‌లో లెక్కలోకి రావు.';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return 'ఈ వారం $done/$goal';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return 'ఈ నెల $done/$goal';
  }

  @override
  String get quittingStart => 'మానేయడం · ఈరోజే మొదలుపెట్టండి';

  @override
  String quittingDay({required int count}) {
    return 'మానేయడం · దూరంగా ఉన్న రోజు $count';
  }

  @override
  String get startStreak => 'ఈరోజే స్ట్రీక్ మొదలుపెట్టండి';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రోజుల స్ట్రీక్',
      one: '$count రోజు స్ట్రీక్',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '$habit: $month నెల లక్ష్యం పూర్తయింది';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return '$amount జోడించండి: $habit';
  }

  @override
  String markHabitDone({required Object habit}) {
    return 'పూర్తయినట్లు గుర్తించండి: $habit';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return 'పూర్తి కానట్లు గుర్తించండి: $habit';
  }

  @override
  String get openInsights => 'గణాంకాలు తెరవండి';

  @override
  String get logAmount => 'మొత్తాన్ని నమోదు చేయండి';

  @override
  String get habitOptions => 'అలవాటు ఆప్షన్‌లు';

  @override
  String doneHeader({required int count}) {
    return 'పూర్తయినవి · $count';
  }

  @override
  String get hide => 'దాచండి';

  @override
  String get show => 'చూపండి';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return '$month నెల లక్ష్యం పూర్తి · నమోదు: $date';
  }

  @override
  String monthMetaDays({
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$month నెల లక్ష్యం పూర్తి · $done/$goal రోజులు';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '$habit: $month నెల లక్ష్యం పూర్తయింది. నమోదు: $date.';
  }

  @override
  String monthDoneDays({
    required Object habit,
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$habit: $month నెల లక్ష్యం పూర్తయింది. $done/$goal రోజులు నమోదయ్యాయి.';
  }

  @override
  String showDate({required Object date}) {
    return '$date చూపండి';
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
    return '$habit: దూరంగా ఉన్న రోజు నమోదైంది';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit: దూరంగా ఉన్న రోజు నమోదైంది ($date)';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit: దూరంగా ఉన్న రోజు తీసివేయబడింది';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit: దూరంగా ఉన్న రోజు తీసివేయబడింది ($date)';
  }

  @override
  String markedDone({required Object habit}) {
    return '$habit: పూర్తయింది';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '$habit: పూర్తయింది ($date)';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '$habit: పూర్తి కాలేదు';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '$habit: పూర్తి కాలేదు ($date)';
  }

  @override
  String get noHabits => 'ఇంకా అలవాట్లు లేవు';

  @override
  String get noHabitsBody =>
      'మంచి అలవాటును పెంచుకోండి లేదా చెడు అలవాటును మానేయండి. టిక్ చేయండి లేదా సంఖ్యను నమోదు చేయండి, మీ స్ట్రీక్‌ను ఆరిపోనివ్వకండి.';

  @override
  String get createAHabit => 'అలవాటును సృష్టించండి';

  @override
  String get loadSamples => 'నమూనా అలవాట్లను లోడ్ చేయండి';

  @override
  String get days => 'రోజులు';

  @override
  String get thisWeek => 'ఈ వారం';

  @override
  String get lastWeek => 'గత వారం';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count వారాల క్రితం',
      one: '$count వారం క్రితం',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => 'మునుపటి వారం';

  @override
  String get nextWeek => 'తర్వాతి వారం';

  @override
  String get weekScoreSoFar => 'ఇప్పటివరకు వారం స్కోర్';

  @override
  String get weekScore => 'వారం స్కోర్';

  @override
  String checkInsHit({required int hits, required int total}) {
    return '$hits/$total చెక్-ఇన్‌లు పూర్తి';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ఇంకా $count రోజులు',
      one: 'ఇంకా $count రోజు',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty => 'మీ అలవాట్లు ఇక్కడ కనిపిస్తాయి, వరుసకు ఒకటి చొప్పున.';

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
    return '$done/$goal · వారపు లక్ష్యం';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '$done/7 రోజులు';
  }

  @override
  String get legendDone => 'పూర్తి';

  @override
  String get legendPartial => 'కొంత';

  @override
  String get legendMissed => 'మిస్';

  @override
  String get legendUpcoming => 'రాబోయేది';

  @override
  String get legendMonthDone => 'నెల లక్ష్యం పూర్తి';

  @override
  String get stateDone => 'పూర్తయింది';

  @override
  String get stateNotDone => 'పూర్తి కాలేదు';

  @override
  String get statePartlyDone => 'కొంత పూర్తయింది';

  @override
  String get stateUpcoming => 'రాబోయేది';

  @override
  String stateDoneForMonth({required Object month}) {
    return '$month నెల లక్ష్యం పూర్తయింది';
  }

  @override
  String get stateHasNote => 'నోట్ ఉంది';

  @override
  String get tapToClear => 'తీసివేయడానికి ట్యాప్ చేయండి';

  @override
  String get tapToLog => 'నమోదుకు ట్యాప్ చేయండి';

  @override
  String get insightsHeader => 'గణాంకాలు';

  @override
  String get insightsEmpty => 'చూపడానికి ఇంకా ఏమీ లేదు';

  @override
  String get insightsEmptyBody =>
      'మీరు ఒక అలవాటును ట్రాక్ చేయడం మొదలుపెట్టాక స్ట్రీక్‌లు, ట్రెండ్‌లు, మీ ఉత్తమ రోజులు ఇక్కడ కనిపిస్తాయి.';

  @override
  String get openTimeline => 'టైమ్‌లైన్ తెరవండి';

  @override
  String get streakUnitDay => 'రోజుల\nస్ట్రీక్';

  @override
  String get streakUnitWeek => 'వారాల\nస్ట్రీక్';

  @override
  String get streakUnitMonth => 'నెలల\nస్ట్రీక్';

  @override
  String get bestStreak => 'ఉత్తమ స్ట్రీక్';

  @override
  String get runningSince => 'మొదలైన తేదీ';

  @override
  String get completion => 'పూర్తి శాతం';

  @override
  String get thisMonth => 'ఈ నెల';

  @override
  String get allTime => 'మొత్తం';

  @override
  String get completionTrend => 'పూర్తి ట్రెండ్';

  @override
  String rangeDays({required int count}) {
    return '$count రో';
  }

  @override
  String trendLabel({required int count}) {
    return 'గత $count రోజుల పూర్తి ట్రెండ్';
  }

  @override
  String get last20Weeks => 'గత 20 వారాలు';

  @override
  String get tapDayToEdit => 'ఎడిట్ చేయడానికి రోజును ట్యాప్ చేయండి';

  @override
  String get heatmapLabel => 'గత 20 వారాల పూర్తి హీట్‌మ్యాప్';

  @override
  String get bestDays => 'ఉత్తమ రోజులు';

  @override
  String bestDayWins({required Object weekday}) {
    return '$weekday టాప్';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday, $percent శాతం';
  }

  @override
  String get streakHistory => 'స్ట్రీక్ చరిత్ర';

  @override
  String get noStreaks =>
      'ఇంకా స్ట్రీక్‌లు లేవు. మొదలుపెట్టడానికి ఒక్క రోజు చాలు.';

  @override
  String sinceToday({required Object date}) {
    return '$date – ఈరోజు';
  }

  @override
  String shortDays({required int count}) {
    return '$count రో';
  }

  @override
  String shortWeeks({required int count}) {
    return '$count వా';
  }

  @override
  String shortMonths({required int count}) {
    return '$count నె';
  }

  @override
  String get timeline => 'టైమ్‌లైన్';

  @override
  String get logValue => 'విలువను నమోదు చేయండి';

  @override
  String get editHabit => 'అలవాటును ఎడిట్ చేయండి';

  @override
  String get restore => 'పునరుద్ధరించండి';

  @override
  String get archive => 'ఆర్కైవ్ చేయండి';

  @override
  String get delete => 'తొలగించండి';

  @override
  String deleteTitle({required Object habit}) {
    return 'తొలగించాలా: $habit?';
  }

  @override
  String get deleteBody =>
      'దీని చరిత్ర మొత్తం కూడా పోతుంది. ఆర్కైవ్ చేస్తే చరిత్ర అలాగే ఉంటుంది.';

  @override
  String get timelineHeader => 'టైమ్‌లైన్';

  @override
  String noteFor({required Object date}) {
    return 'నోట్: $date';
  }

  @override
  String editNoteFor({required Object date}) {
    return 'నోట్‌ను ఎడిట్ చేయండి: $date';
  }

  @override
  String get howDidItGo => 'ఎలా జరిగింది?';

  @override
  String get markDone => 'పూర్తయినట్లు గుర్తించండి';

  @override
  String get markNotDone => 'పూర్తి కానట్లు గుర్తించండి';

  @override
  String get editNote => 'నోట్‌ను ఎడిట్ చేయండి';

  @override
  String get addNote => 'నోట్ జోడించండి';

  @override
  String get removeNote => 'నోట్ తీసివేయండి';

  @override
  String get habitNotFound => 'అలవాటు కనబడలేదు';

  @override
  String get showEarlier => 'మునుపటి నెలలు చూపండి';

  @override
  String get addNoteToday => 'ఈరోజుకు నోట్ జోడించండి';

  @override
  String get note => 'నోట్';

  @override
  String noteLabel({required Object note}) {
    return 'నోట్: $note';
  }

  @override
  String get streak => 'స్ట్రీక్';

  @override
  String get daysDone => 'పూర్తయిన రోజులు';

  @override
  String get timelineHint =>
      'పూర్తయినట్లు గుర్తించడానికి లేదా రద్దు చేయడానికి రోజును ట్యాప్ చేయండి. నోట్స్ కోసం నొక్కి పట్టుకోండి.';

  @override
  String get timelineHintValues =>
      'పూర్తయినట్లు గుర్తించడానికి లేదా రద్దు చేయడానికి రోజును ట్యాప్ చేయండి. నోట్స్, విలువల కోసం నొక్కి పట్టుకోండి.';

  @override
  String monthDoneCount({required int count}) {
    return '$count పూర్తి';
  }

  @override
  String get habitStarted => 'అలవాటు మొదలైంది';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రోజుల స్ట్రీక్!',
      one: '$count రోజు స్ట్రీక్!',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count వారాల స్ట్రీక్!',
      one: '$count వారం స్ట్రీక్!',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count నెలల స్ట్రీక్!',
      one: '$count నెల స్ట్రీక్!',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone ఇలాగే కొనసాగించండి.';
  }

  @override
  String targetLine({required Object amount}) {
    return 'టార్గెట్ $amount';
  }

  @override
  String get enterValue => 'విలువ ఇవ్వండి';

  @override
  String get liveTimer => 'లైవ్ టైమర్';

  @override
  String get quickAdd => 'త్వరగా జోడించండి';

  @override
  String get hitTarget => 'టార్గెట్ పూర్తి';

  @override
  String get noteHeader => 'నోట్';

  @override
  String get noteHint => 'ఎలా జరిగింది? (ఐచ్ఛికం)';

  @override
  String get monthlyGoal => 'నెలవారీ లక్ష్యం';

  @override
  String get weeklyGoal => 'వారపు లక్ష్యం';

  @override
  String get currentStreak => 'ప్రస్తుత స్ట్రీక్';

  @override
  String doneOfDays({required int done, required int goal}) {
    return '$done/$goal రోజులు';
  }

  @override
  String saveAmount({required Object amount}) {
    return '$amount సేవ్ చేయండి';
  }

  @override
  String subtractAmount({required Object amount}) {
    return '$amount తీసివేయండి';
  }

  @override
  String addAmount({required Object amount}) {
    return '$amount జోడించండి';
  }

  @override
  String get noTarget => 'రోజువారీ టార్గెట్ లేదు';

  @override
  String percentOfTarget({required Object percent}) {
    return 'ఈరోజు టార్గెట్‌లో $percent%';
  }

  @override
  String amountToGo({required Object amount}) {
    return 'ఇంకా $amount';
  }

  @override
  String get targetReached => 'టార్గెట్ చేరుకున్నారు';

  @override
  String get timerOnlyTime =>
      'లైవ్ టైమర్ నిమిషాలు లేదా గంటల్లో కొలిచే అలవాట్లకు మాత్రమే.';

  @override
  String get pause => 'పాజ్';

  @override
  String get start => 'ప్రారంభించండి';

  @override
  String get resume => 'కొనసాగించండి';

  @override
  String get addToLog => 'నమోదులో జోడించండి';

  @override
  String quickAddAmount({required Object amount}) {
    return 'త్వరగా జోడించండి: $amount';
  }

  @override
  String get target => 'టార్గెట్';

  @override
  String fillToTarget({required Object amount}) {
    return 'టార్గెట్ వరకు నింపండి, $amount';
  }

  @override
  String get clear => 'తీసివేయండి';

  @override
  String get clearToZero => 'తీసివేసి సున్నా చేయండి';

  @override
  String typeAmount({required Object unit}) {
    return 'మొత్తాన్ని టైప్ చేయండి ($unit)';
  }

  @override
  String get noteOptional => 'నోట్ (ఐచ్ఛికం)';

  @override
  String get timerAndMore => 'టైమర్ & మరిన్ని';

  @override
  String get options => 'ఆప్షన్‌లు';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'దశ $step/$total';
  }

  @override
  String get continueButton => 'కొనసాగించండి';

  @override
  String get saveChanges => 'మార్పులను సేవ్ చేయండి';

  @override
  String get createHabit => 'అలవాటును సృష్టించండి';

  @override
  String get whatTracking => 'మీరు దేన్ని ట్రాక్ చేస్తున్నారు?';

  @override
  String get whatTrackingBody =>
      'రోజు ఎప్పుడు పూర్తయినట్లు లెక్కించాలో ఎంచుకోండి. తర్వాత మార్చుకోవచ్చు.';

  @override
  String get typeTick => 'టిక్';

  @override
  String get typeTickBody => 'పూర్తయిందా లేదా, రోజుకు ఒకసారి';

  @override
  String get typeMeasurable => 'కొలత';

  @override
  String get typeMeasurableBody =>
      'సంఖ్యను నమోదు చేయండి: సమయం, దూరం, పేజీలు, రెప్స్';

  @override
  String get direction => 'అలవాటు రకం';

  @override
  String get buildIt => 'పెంచుకోండి';

  @override
  String get quitIt => 'మానేయండి';

  @override
  String get buildBody =>
      'ఒక మంచి అలవాటు. పూర్తి చేసిన ప్రతి రోజూ మీ స్ట్రీక్‌ను పెంచుతుంది.';

  @override
  String get quitBody =>
      'మీరు మానేయాలనుకునే అలవాటు. దూరంగా ఉన్న ప్రతి రోజూ మీ స్ట్రీక్‌ను పెంచుతుంది; మళ్లీ చేస్తే స్ట్రీక్ సున్నా అవుతుంది.';

  @override
  String get makeItYours => 'మీకు నచ్చినట్లు మార్చుకోండి';

  @override
  String get makeItYoursBody => 'చూడగానే గుర్తుపట్టే పేరు, ఐకాన్, గ్లో.';

  @override
  String get nameHeader => 'పేరు';

  @override
  String get nameHint => 'ఉదా. ఉదయం పరుగు';

  @override
  String get iconHeader => 'ఐకాన్';

  @override
  String iconLabel({required Object icon}) {
    return '$icon ఐకాన్';
  }

  @override
  String get glowHeader => 'గ్లో';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'నిమ్మ పచ్చ',
      'Cyan': 'సయాన్',
      'Pink': 'గులాబీ',
      'Violet': 'ఊదా',
      'Orange': 'నారింజ',
      'Yellow': 'పసుపు',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => 'దీన్ని ఎలా కొలుస్తారు?';

  @override
  String get howOften => 'ఎంత తరచుగా?';

  @override
  String get unitHeader => 'యూనిట్';

  @override
  String get customUnit => 'సొంత యూనిట్';

  @override
  String get customUnitHint => 'ఉదా. రౌండ్లు';

  @override
  String get custom => 'సొంతం';

  @override
  String get dailyTargetHeader => 'రోజువారీ టార్గెట్ (ఐచ్ఛికం)';

  @override
  String get noTargetHint =>
      'ఖాళీగా వదిలేస్తే, నమోదు చేసిన ఏ విలువైనా పూర్తయినట్లు లెక్క.';

  @override
  String get goalHeader => 'లక్ష్యం';

  @override
  String get everyDay => 'ప్రతిరోజూ';

  @override
  String get weekly => 'వారానికి';

  @override
  String get monthly => 'నెలకు';

  @override
  String get fewerDaysWeek => 'వారానికి తక్కువ రోజులు';

  @override
  String get fewerDaysMonth => 'నెలకు తక్కువ రోజులు';

  @override
  String get moreDaysWeek => 'వారానికి ఎక్కువ రోజులు';

  @override
  String get moreDaysMonth => 'నెలకు ఎక్కువ రోజులు';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'రోజులు / వారం',
      one: 'రోజు / వారం',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'రోజులు / నెల',
      one: 'రోజు / నెల',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'వారానికి $count రోజులు టిక్ చేయండి. విరామ రోజులు స్ట్రీక్‌ను ఆపవు.',
      one: 'వారానికి $count రోజు టిక్ చేయండి. విరామ రోజులు స్ట్రీక్‌ను ఆపవు.',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'నెలకు $count రోజులు టిక్ చేయండి. విరామ రోజులు స్ట్రీక్‌ను ఆపవు.',
      one: 'నెలకు $count రోజు టిక్ చేయండి. విరామ రోజులు స్ట్రీక్‌ను ఆపవు.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'వారానికి $count రోజులు మీ టార్గెట్ చేరుకోండి. విరామ రోజులు స్ట్రీక్‌ను ఆపవు.',
      one:
          'వారానికి $count రోజు మీ టార్గెట్ చేరుకోండి. విరామ రోజులు స్ట్రీక్‌ను ఆపవు.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'నెలకు $count రోజులు మీ టార్గెట్ చేరుకోండి. విరామ రోజులు స్ట్రీక్‌ను ఆపవు.',
      one:
          'నెలకు $count రోజు మీ టార్గెట్ చేరుకోండి. విరామ రోజులు స్ట్రీక్‌ను ఆపవు.',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => 'ఇది ఎక్కడ సరిపోతుంది?';

  @override
  String get categoryHeader => 'వర్గం';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'ఫిట్‌నెస్',
      'Health': 'ఆరోగ్యం',
      'Nutrition': 'పోషణ',
      'Study': 'చదువు',
      'Work': 'పని',
      'Music': 'సంగీతం',
      'Art': 'కళ',
      'Finances': 'ఆర్థికం',
      'Social': 'సామాజికం',
      'Morning': 'ఉదయం',
      'Evening': 'సాయంత్రం',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => 'కొత్త వర్గం';

  @override
  String get newCategoryHint => 'ఉదా. మానసిక ప్రశాంతత';

  @override
  String get remindMe => 'నాకు గుర్తు చేయండి';

  @override
  String get remindMeBody => 'మీరు ఎంచుకున్న సమయానికి చిన్న రిమైండర్';

  @override
  String get reminder => 'రిమైండర్';

  @override
  String reminderTime({required Object time}) {
    return 'రిమైండర్ సమయం, $time. మార్చండి';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'ఫిట్‌నెస్',
      'Health': 'ఆరోగ్యం',
      'Mind': 'మనసు',
      'Learn': 'నేర్చుకోవడం',
      'Work': 'పని',
      'Money': 'డబ్బు',
      'Food': 'ఆహారం',
      'Home': 'ఇల్లు',
      'Social': 'సామాజికం',
      'Travel': 'ప్రయాణం',
      'Hobbies': 'హాబీలు',
      'Quit': 'మానేయడం',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'పరుగు',
      'Gym': 'జిమ్',
      'Read': 'పఠనం',
      'Water': 'నీళ్లు',
      'Music': 'సంగీతం',
      'Sleep': 'నిద్ర',
      'Heart': 'గుండె',
      'Energy': 'శక్తి',
      'Focus': 'ఏకాగ్రత',
      'Fire': 'మంట',
      'Quit': 'మానేయడం',
      'Money': 'డబ్బు',
      'Walk': 'నడక',
      'Cycle': 'సైకిల్',
      'Swim': 'ఈత',
      'Yoga': 'యోగా',
      'Hike': 'హైకింగ్',
      'Sports': 'క్రీడలు',
      'Tennis': 'టెన్నిస్',
      'Basketball': 'బాస్కెట్‌బాల్',
      'Martialarts': 'మార్షల్ ఆర్ట్స్',
      'Stretch': 'స్ట్రెచింగ్',
      'Meds': 'మందులు',
      'Vitamins': 'విటమిన్లు',
      'Weighin': 'బరువు చూసుకోవడం',
      'Hygiene': 'శుభ్రత',
      'Sunlight': 'సూర్యకాంతి',
      'Checkup': 'వైద్య పరీక్ష',
      'Skincare': 'చర్మ సంరక్షణ',
      'Rest': 'విశ్రాంతి',
      'Meditate': 'ధ్యానం',
      'Journal': 'డైరీ',
      'Gratitude': 'కృతజ్ఞత',
      'Mood': 'మూడ్',
      'Breathe': 'శ్వాస వ్యాయామం',
      'Pray': 'ప్రార్థన',
      'Study': 'చదువు',
      'Language': 'భాష',
      'Code': 'కోడింగ్',
      'Podcast': 'పాడ్‌కాస్ట్',
      'Idea': 'ఆలోచన',
      'Science': 'సైన్స్',
      'Write': 'రాయడం',
      'Work': 'పని',
      'Tasks': 'టాస్క్‌లు',
      'Inbox': 'ఇన్‌బాక్స్',
      'Plan': 'ప్లాన్',
      'Timer': 'టైమర్',
      'Desk': 'కంప్యూటర్ పని',
      'Goal': 'లక్ష్యం',
      'Save': 'డబ్బు పొదుపు',
      'Budget': 'బడ్జెట్',
      'Invest': 'పెట్టుబడి',
      'Nospend': 'ఖర్చు లేని రోజు',
      'Bills': 'బిల్లులు',
      'Eatwell': 'మంచి ఆహారం',
      'Cook': 'వంట',
      'Veggies': 'కూరగాయలు',
      'Fruit': 'పండ్లు',
      'Breakfast': 'అల్పాహారం',
      'Coffee': 'కాఫీ',
      'Tea': 'టీ',
      'Mealprep': 'భోజన తయారీ',
      'Clean': 'శుభ్రం చేయడం',
      'Laundry': 'బట్టలు ఉతకడం',
      'Dishes': 'గిన్నెలు కడగడం',
      'Makebed': 'పడక సర్దడం',
      'Plants': 'మొక్కలు',
      'Pet': 'పెంపుడు జంతువు',
      'Chores': 'ఇంటి పనులు',
      'Recycle': 'రీసైక్లింగ్',
      'Family': 'కుటుంబం',
      'Friends': 'స్నేహితులు',
      'Call': 'కాల్',
      'Message': 'మెసేజ్',
      'Kids': 'పిల్లలు',
      'Datenight': 'డేట్ నైట్',
      'Gift': 'బహుమతి',
      'Volunteer': 'స్వచ్ఛంద సేవ',
      'Travel': 'ప్రయాణం',
      'Drive': 'డ్రైవింగ్',
      'Train': 'రైలు',
      'Commute': 'ఆఫీసు ప్రయాణం',
      'Explore': 'అన్వేషణ',
      'Luggage': 'లగేజీ',
      'Map': 'మ్యాప్',
      'Beach': 'బీచ్',
      'Outdoors': 'ఆరుబయట',
      'Camp': 'క్యాంపింగ్',
      'City': 'నగరం',
      'Sail': 'పడవ ప్రయాణం',
      'Art': 'కళ',
      'Photo': 'ఫోటో',
      'Games': 'గేమ్స్',
      'Piano': 'పియానో',
      'Garden': 'తోట',
      'Movies': 'సినిమాలు',
      'Craft': 'చేతిపని',
      'Dance': 'డాన్స్',
      'Sing': 'పాడటం',
      'Puzzle': 'పజిల్',
      'Nosmoking': 'పొగ తాగకపోవడం',
      'Noalcohol': 'మద్యం తాగకపోవడం',
      'Lessphone': 'ఫోన్ తక్కువ',
      'Nojunkfood': 'జంక్ ఫుడ్ వద్దు',
      'Nosugar': 'చక్కెర వద్దు',
      'LessTV': 'టీవీ తక్కువ',
      'Nosnooze': 'మొదటి అలారానికే లేవడం',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => 'సెట్టింగ్స్';

  @override
  String get lookHeader => 'రూపం';

  @override
  String get theme => 'థీమ్';

  @override
  String get themeNeonDark => 'నియాన్ డార్క్';

  @override
  String get glowColor => 'గ్లో రంగు';

  @override
  String get preferencesHeader => 'ప్రాధాన్యతలు';

  @override
  String get language => 'భాష';

  @override
  String get languageSystem => 'ఫోన్‌లో ఉన్నట్లే';

  @override
  String get weekStartsOn => 'వారం మొదలయ్యే రోజు';

  @override
  String get reminders => 'రిమైండర్‌లు';

  @override
  String get remindersOff => 'అన్ని అలవాట్లకు ఆఫ్';

  @override
  String get remindersBlocked =>
      'నోటిఫికేషన్‌లు బ్లాక్ అయ్యాయి. అనుమతించడానికి ట్యాప్ చేయండి.';

  @override
  String get remindersInexact =>
      'గంట వరకు ఆలస్యం కావచ్చు. సమయానికి మోగడానికి ట్యాప్ చేయండి.';

  @override
  String get remindersOn => 'ప్రతి అలవాటు సమయానికి ఈ ఫోన్‌లో మోగుతుంది';

  @override
  String get celebrations => 'సంబరాలు';

  @override
  String get celebrationsBody => 'అన్ని అలవాట్లు పూర్తయినప్పుడు ఒక అభినందన';

  @override
  String get yourDataHeader => 'మీ డేటా';

  @override
  String get archivedHabits => 'ఆర్కైవ్ చేసిన అలవాట్లు';

  @override
  String addCount({required int count}) {
    return '$count జోడించండి';
  }

  @override
  String get eraseAll => 'అన్ని అలవాట్లను తుడిచివేయండి';

  @override
  String get eraseAllTitle => 'అన్ని అలవాట్లను తుడిచివేయాలా?';

  @override
  String get eraseAllBody =>
      'అన్ని అలవాట్లు, వాటి చరిత్ర ఈ పరికరం నుండి తొలగించబడతాయి.';

  @override
  String get erase => 'తుడిచివేయండి';

  @override
  String get archivedEmpty =>
      'ఆర్కైవ్‌లో ఏమీ లేదు. చరిత్ర పోకుండా అలవాటును పాజ్ చేయడానికి, దాని ఆప్షన్‌ల నుండి ఆర్కైవ్ చేయండి.';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit, ఆర్కైవ్‌లో ఉంది. ఆప్షన్‌లు';
  }

  @override
  String get aboutHeader => 'యాప్ గురించి';

  @override
  String get version => 'వెర్షన్';

  @override
  String get backupHeader => 'బ్యాకప్';

  @override
  String get cloudBackup => 'క్లౌడ్ బ్యాకప్';

  @override
  String get backupUnsupported => 'Android, iPhone యాప్‌లలో అందుబాటులో ఉంది';

  @override
  String get connected => 'కనెక్ట్ అయింది';

  @override
  String get backupOff => 'ఆఫ్. మీ అలవాట్లు ఈ ఫోన్‌లోనే ఉంటాయి.';

  @override
  String get connecting => 'కనెక్ట్ అవుతోంది…';

  @override
  String get connect => 'కనెక్ట్ చేయండి';

  @override
  String get disconnect => 'డిస్‌కనెక్ట్ చేయండి';

  @override
  String disconnectTitle({required Object provider}) {
    return '$provider డిస్‌కనెక్ట్ చేయాలా?';
  }

  @override
  String disconnectBody({required Object provider}) {
    return 'ఆటోమేటిక్ బ్యాకప్‌లు ఆగిపోతాయి. మీ చివరి బ్యాకప్ $provider ఖాతాలో ఉంటుంది, దాన్ని తర్వాత పునరుద్ధరించవచ్చు.';
  }

  @override
  String get autoBackup => 'ఆటోమేటిక్ బ్యాకప్';

  @override
  String get autoBackupOff =>
      '“ఇప్పుడే బ్యాకప్ చేయండి” ట్యాప్ చేసినప్పుడు మాత్రమే';

  @override
  String get autoBackupDaily =>
      'చివరి బ్యాకప్ ఒక రోజు కంటే పాతదైతే, యాప్ తెరిచినప్పుడు';

  @override
  String get autoBackupWeekly =>
      'చివరి బ్యాకప్ ఒక వారం కంటే పాతదైతే, యాప్ తెరిచినప్పుడు';

  @override
  String get frequencyOff => 'ఆఫ్';

  @override
  String get frequencyDaily => 'ప్రతిరోజూ';

  @override
  String get frequencyWeekly => 'ప్రతి వారం';

  @override
  String get backUpNow => 'ఇప్పుడే బ్యాకప్ చేయండి';

  @override
  String get backingUp => 'బ్యాకప్ అవుతోంది…';

  @override
  String get noBackupYet => 'ఇంకా బ్యాకప్ లేదు';

  @override
  String lastBackup({required Object when}) {
    return 'చివరి బ్యాకప్: $when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date, $time';
  }

  @override
  String get restoreFromBackup => 'బ్యాకప్ నుండి పునరుద్ధరించండి';

  @override
  String get restoreFromBackupBody => 'ఈ ఫోన్‌లోని అలవాట్ల స్థానంలో వస్తుంది';

  @override
  String get restoreTitle => 'బ్యాకప్‌ను పునరుద్ధరించాలా?';

  @override
  String restoreBody({required Object when}) {
    return 'ఈ ఫోన్‌లోని అన్ని అలవాట్లు, సెట్టింగ్స్ స్థానంలో బ్యాకప్ ($when) వస్తుంది.';
  }

  @override
  String connectedTo({required Object provider}) {
    return '$provider కనెక్ట్ అయింది.';
  }

  @override
  String get disconnectedNotice =>
      'డిస్‌కనెక్ట్ అయింది. మీ బ్యాకప్ అలాగే ఉంది.';

  @override
  String backedUpTo({required Object provider}) {
    return '$provider బ్యాకప్ పూర్తయింది.';
  }

  @override
  String noBackupIn({required Object provider}) {
    return '$provider ఖాతాలో ఇంకా బ్యాకప్ లేదు.';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'మీ బ్యాకప్ నుండి $count అలవాట్లు పునరుద్ధరించబడ్డాయి.',
      one: 'మీ బ్యాకప్ నుండి $count అలవాటు పునరుద్ధరించబడింది.',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed =>
      'బ్యాకప్‌లో ఏదో సమస్య వచ్చింది. మళ్లీ ప్రయత్నించండి.';

  @override
  String get backupAccessDenied => 'Google Drive యాక్సెస్‌కు అనుమతి ఇవ్వలేదు.';

  @override
  String get backupSignInCancelled => 'Google సైన్-ఇన్ రద్దయింది.';

  @override
  String get backupSignInFailed => 'Google లో సైన్ ఇన్ చేయడం కుదరలేదు.';

  @override
  String get backupSignInAgain =>
      'Google Drive లో మళ్లీ సైన్ ఇన్ చేయాలి. “సెట్టింగ్స్” తెరిచి “ఇప్పుడే బ్యాకప్ చేయండి” ట్యాప్ చేయండి.';

  @override
  String get backupOffline =>
      'Google Drive ను చేరుకోలేకపోయాం. మీ ఇంటర్నెట్ కనెక్షన్ చూసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get backupStorageFull => 'మీ Google స్టోరేజ్ నిండిపోయింది.';

  @override
  String get backupRefused =>
      'Google Drive యాక్సెస్‌ను నిరాకరించింది. “సెట్టింగ్స్” లో డిస్‌కనెక్ట్ చేసి మళ్లీ కనెక్ట్ చేయండి.';

  @override
  String get backupServerProblem =>
      'Google Drive లో సమస్య వచ్చింది. తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String get backupICloudOff =>
      'iCloud ఆఫ్‌లో ఉంది. iPhone “సెట్టింగ్స్” యాప్‌లో iCloud లో సైన్ ఇన్ చేసి, iCloud Drive ను ఆన్ చేయండి.';

  @override
  String get backupICloudProblem =>
      'iCloud లో సమస్య వచ్చింది. తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String get backupNotOurs => 'ఇది Neon Habit Tracker బ్యాకప్ కాదు.';

  @override
  String get backupNewerVersion =>
      'ఈ బ్యాకప్ యాప్ కొత్త వెర్షన్‌లో చేసినది. పునరుద్ధరించడానికి యాప్‌ను అప్‌డేట్ చేయండి.';

  @override
  String get backupDamaged => 'బ్యాకప్ ఫైల్ పాడైంది.';

  @override
  String get ringOnTimeTitle => 'సమయానికి మోగాలా?';

  @override
  String get ringOnTimeBody =>
      'మీరు ఎంచుకున్న నిమిషానికే మోగాలంటే, Neon కు అలారాలు, రిమైండర్‌ల అనుమతిని Android లో ఇవ్వాలి. లేకపోతే రిమైండర్‌లు గంట వరకు ఆలస్యం కావచ్చు.';

  @override
  String get notNow => 'ఇప్పుడు వద్దు';

  @override
  String get allow => 'అనుమతించండి';

  @override
  String get channelName => 'అలవాటు రిమైండర్‌లు';

  @override
  String get channelDescription =>
      'ప్రతి అలవాటుకు మీరు సెట్ చేసిన సమయానికి చిన్న రిమైండర్';

  @override
  String get reminderQuit => 'పట్టుదలగా ఉండండి. ఈరోజు చెక్-ఇన్ చేయండి.';

  @override
  String reminderAmount({required Object amount}) {
    return '$amount: సమయం అయింది. నమోదుకు ట్యాప్ చేయండి.';
  }

  @override
  String get reminderCheckIn =>
      'చెక్-ఇన్ సమయం అయింది. మీ స్ట్రీక్‌ను కొనసాగించండి.';

  @override
  String get updateTapToCheck => 'అప్‌డేట్‌ల కోసం ట్యాప్ చేయండి';

  @override
  String get updateChecking => 'అప్‌డేట్‌ల కోసం చూస్తోంది…';

  @override
  String get updateLatest => 'మీ దగ్గర తాజా వెర్షన్ ఉంది';

  @override
  String get updateAvailable =>
      'అప్‌డేట్ అందుబాటులో ఉంది. అప్‌డేట్ చేయడానికి ట్యాప్ చేయండి.';

  @override
  String updateVersionOut({required Object version}) {
    return 'వెర్షన్ $version వచ్చింది. అప్‌డేట్ చేయడానికి ట్యాప్ చేయండి.';
  }

  @override
  String get updateDownloading => 'అప్‌డేట్ డౌన్‌లోడ్ అవుతోంది…';

  @override
  String get updateDownloaded =>
      'అప్‌డేట్ డౌన్‌లోడ్ అయింది. రీస్టార్ట్ చేయడానికి ట్యాప్ చేయండి.';

  @override
  String get updateFailed =>
      'అప్‌డేట్ పూర్తి కాలేదు. మళ్లీ ప్రయత్నించడానికి ట్యాప్ చేయండి.';

  @override
  String get updateFailedSnack =>
      'అప్‌డేట్ పూర్తి కాలేదు. “సెట్టింగ్స్” లో మళ్లీ ప్రయత్నించవచ్చు.';

  @override
  String get updateReadyTitle => 'అప్‌డేట్ సిద్ధం';

  @override
  String get updateReadyBody =>
      'Neon కొత్త వెర్షన్ డౌన్‌లోడ్ అయింది. ఇన్‌స్టాల్ పూర్తి చేయడానికి రీస్టార్ట్ చేయండి. మీ అలవాట్లు అలాగే ఉంటాయి.';

  @override
  String get restartNow => 'ఇప్పుడే రీస్టార్ట్ చేయండి';

  @override
  String get updateNeededTitle => 'అప్‌డేట్ అవసరం';

  @override
  String get updateNeededBody =>
      'ఈ Neon వెర్షన్‌కు ఒక ముఖ్యమైన సవరణ అవసరం. మీ అలవాట్లను ట్రాక్ చేస్తూ ఉండటానికి అప్‌డేట్ చేయండి. మీ అలవాట్లు అలాగే ఉంటాయి.';

  @override
  String get update => 'అప్‌డేట్ చేయండి';

  @override
  String get newVersionTitle => 'కొత్త వెర్షన్ అందుబాటులో ఉంది';

  @override
  String get newVersionBody =>
      'సవరణలు, మెరుగుదలలతో Neon కొత్త వెర్షన్ వచ్చింది. ఇప్పుడే అప్‌డేట్ చేయండి, లేదా కొనసాగించి తర్వాత అప్‌డేట్ చేయండి.';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'సవరణలు, మెరుగుదలలతో Neon $version వచ్చింది. ఇప్పుడే అప్‌డేట్ చేయండి, లేదా కొనసాగించి తర్వాత అప్‌డేట్ చేయండి.';
  }

  @override
  String get later => 'తర్వాత';
}
