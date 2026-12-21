// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get navToday => 'आज';

  @override
  String get navWeek => 'आठवडा';

  @override
  String get navInsights => 'आढावा';

  @override
  String get navSettings => 'सेटिंग्ज';

  @override
  String get addHabit => 'सवय जोडा';

  @override
  String get undo => 'पूर्ववत करा';

  @override
  String get cancel => 'रद्द करा';

  @override
  String get save => 'सेव्ह करा';

  @override
  String get add => 'जोडा';

  @override
  String get back => 'मागे';

  @override
  String get close => 'बंद करा';

  @override
  String get today => 'आज';

  @override
  String get yesterday => 'काल';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिवस',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आठवडे',
      one: '$count आठवडा',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count महिने',
      one: '$count महिना',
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
      'hr': 'तास',
      'min': 'मि.',
      'km': 'किमी',
      'mi': 'मैल',
      'pages': 'पेज',
      'glasses': 'ग्लास',
      'reps': 'वेळा',
      'kcal': 'कॅलरी',
      'words': 'शब्द',
      'steps': 'स्टेप',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · बदल सुरू';
  }

  @override
  String get backToToday => 'आजवर परत जा';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सर्वात मोठी सुरू स्ट्रीक, $count दिवस',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => 'आजच्या प्रगतीची रिंग';

  @override
  String doneOfTotal({required int done, required int total}) {
    return '$total पैकी $done पूर्ण';
  }

  @override
  String get onlyMonthlyHint =>
      'महिन्याची ध्येये खाली, महिन्याच्या हिशोबात मोजली जातात.';

  @override
  String get addHabitHint => 'सुरुवात करण्यासाठी एक सवय जोडा.';

  @override
  String get allDone => 'सगळं पूर्ण! आज तुमची प्रत्येक स्ट्रीक सुरक्षित आहे.';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'स्ट्रीक सुरू ठेवण्यासाठी $count सवयी बाकी आहेत.',
      one: 'स्ट्रीक सुरू ठेवण्यासाठी $count सवय बाकी आहे.',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'सर्व';

  @override
  String get filterQuitting => 'सोडायच्या';

  @override
  String thisMonthHeader({required Object month}) {
    return 'या महिन्यात · $month';
  }

  @override
  String get monthlyNotToday =>
      'महिन्याची ध्येये आजच्या प्रगतीत मोजली जात नाहीत.';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return 'या आठवड्यात $goal पैकी $done';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return 'या महिन्यात $goal पैकी $done';
  }

  @override
  String get quittingStart => 'सोडायची आहे · आज सुरू करा';

  @override
  String quittingDay({required int count}) {
    return 'सोडायची आहे · $count दिवस दूर';
  }

  @override
  String get startStreak => 'आज स्ट्रीक सुरू करा';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिवसांची स्ट्रीक',
      one: '$count दिवसाची स्ट्रीक',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '$habit: $month महिन्याचे ध्येय पूर्ण';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return '$habit मध्ये $amount जोडा';
  }

  @override
  String markHabitDone({required Object habit}) {
    return '$habit: पूर्ण म्हणून नोंदवा';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return '$habit: अपूर्ण म्हणून नोंदवा';
  }

  @override
  String get openInsights => 'आढावा उघडा';

  @override
  String get logAmount => 'प्रमाण नोंदवा';

  @override
  String get habitOptions => 'सवयीचे पर्याय';

  @override
  String doneHeader({required int count}) {
    return 'पूर्ण · $count';
  }

  @override
  String get hide => 'लपवा';

  @override
  String get show => 'दाखवा';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return '$month: ध्येय पूर्ण · नोंद: $date';
  }

  @override
  String monthMetaDays({
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$month: ध्येय पूर्ण · $goal पैकी $done दिवस';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '$habit: $month महिन्याचे ध्येय पूर्ण. नोंद: $date.';
  }

  @override
  String monthDoneDays({
    required Object habit,
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$habit: $month महिन्याचे ध्येय पूर्ण. $goal पैकी $done दिवस नोंदवले.';
  }

  @override
  String showDate({required Object date}) {
    return '$date दाखवा';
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
    return '$habit: $date साठी $amount';
  }

  @override
  String cleanLogged({required Object habit}) {
    return '$habit: दूर राहिल्याचा दिवस नोंदवला';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit: $date साठी दूर राहिल्याचा दिवस नोंदवला';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit: दूर राहिल्याचा दिवस काढला';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit: $date साठी दूर राहिल्याचा दिवस काढला';
  }

  @override
  String markedDone({required Object habit}) {
    return '$habit: पूर्ण म्हणून नोंदवले';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '$habit: $date साठी पूर्ण म्हणून नोंदवले';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '$habit: अपूर्ण म्हणून नोंदवले';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '$habit: $date साठी अपूर्ण म्हणून नोंदवले';
  }

  @override
  String get noHabits => 'अजून सवयी नाहीत';

  @override
  String get noHabitsBody =>
      'चांगली सवय लावा किंवा वाईट सवय सोडा. टिक करा किंवा आकडा नोंदवा, आणि स्ट्रीक सुरू ठेवा.';

  @override
  String get createAHabit => 'सवय तयार करा';

  @override
  String get loadSamples => 'नमुना सवयी जोडा';

  @override
  String get days => 'दिवस';

  @override
  String get thisWeek => 'या आठवड्यात';

  @override
  String get lastWeek => 'मागच्या आठवड्यात';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आठवड्यांपूर्वी',
      one: '$count आठवड्यापूर्वी',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => 'मागचा आठवडा';

  @override
  String get nextWeek => 'पुढचा आठवडा';

  @override
  String get weekScoreSoFar => 'आठवड्याचा आतापर्यंतचा स्कोअर';

  @override
  String get weekScore => 'आठवड्याचा स्कोअर';

  @override
  String checkInsHit({required int hits, required int total}) {
    return '$total पैकी $hits चेक-इन पूर्ण';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिवस बाकी',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty => 'तुमच्या सवयी इथे दिसतील, प्रत्येक सवय एका ओळीत.';

  @override
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  }) {
    return '$month: $goal पैकी $done';
  }

  @override
  String doneOfWeeklyGoal({required int done, required int goal}) {
    return '$goal पैकी $done · आठवड्याचे ध्येय';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '7 पैकी $done दिवस';
  }

  @override
  String get legendDone => 'पूर्ण';

  @override
  String get legendPartial => 'थोडे';

  @override
  String get legendMissed => 'चुकले';

  @override
  String get legendUpcoming => 'पुढे';

  @override
  String get legendMonthDone => 'महिना पूर्ण';

  @override
  String get stateDone => 'पूर्ण';

  @override
  String get stateNotDone => 'पूर्ण नाही';

  @override
  String get statePartlyDone => 'थोडे पूर्ण';

  @override
  String get stateUpcoming => 'पुढे येणारा';

  @override
  String stateDoneForMonth({required Object month}) {
    return '$month महिन्याचे ध्येय पूर्ण';
  }

  @override
  String get stateHasNote => 'नोट आहे';

  @override
  String get tapToClear => 'काढण्यासाठी टॅप करा';

  @override
  String get tapToLog => 'नोंदवण्यासाठी टॅप करा';

  @override
  String get insightsHeader => 'आढावा';

  @override
  String get insightsEmpty => 'अजून दाखवण्यासारखे काही नाही';

  @override
  String get insightsEmptyBody =>
      'सवय ट्रॅक करायला सुरुवात केली की स्ट्रीक, ट्रेंड आणि तुमचे सर्वोत्तम दिवस इथे दिसतील.';

  @override
  String get openTimeline => 'टाइमलाइन उघडा';

  @override
  String get streakUnitDay => 'दिवसांची\nस्ट्रीक';

  @override
  String get streakUnitWeek => 'आठवड्यांची\nस्ट्रीक';

  @override
  String get streakUnitMonth => 'महिन्यांची\nस्ट्रीक';

  @override
  String get bestStreak => 'सर्वोत्तम स्ट्रीक';

  @override
  String get runningSince => 'कधीपासून सुरू';

  @override
  String get completion => 'पूर्णता';

  @override
  String get thisMonth => 'या महिन्यात';

  @override
  String get allTime => 'आतापर्यंत';

  @override
  String get completionTrend => 'पूर्णतेचा ट्रेंड';

  @override
  String rangeDays({required int count}) {
    return '$count दि.';
  }

  @override
  String trendLabel({required int count}) {
    return 'मागच्या $count दिवसांतील पूर्णतेचा ट्रेंड';
  }

  @override
  String get last20Weeks => 'मागचे 20 आठवडे';

  @override
  String get tapDayToEdit => 'बदलण्यासाठी दिवसावर टॅप करा';

  @override
  String get heatmapLabel => 'मागच्या 20 आठवड्यांतील पूर्णतेचा हीटमॅप';

  @override
  String get bestDays => 'सर्वोत्तम दिवस';

  @override
  String bestDayWins({required Object weekday}) {
    return '$weekday सर्वात पुढे';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday, $percent टक्के';
  }

  @override
  String get streakHistory => 'स्ट्रीकचा इतिहास';

  @override
  String get noStreaks =>
      'अजून स्ट्रीक नाही. सुरुवात करायला एक दिवस पुरेसा आहे.';

  @override
  String sinceToday({required Object date}) {
    return '$date – आज';
  }

  @override
  String shortDays({required int count}) {
    return '$count दि.';
  }

  @override
  String shortWeeks({required int count}) {
    return '$count आ.';
  }

  @override
  String shortMonths({required int count}) {
    return '$count म.';
  }

  @override
  String get timeline => 'टाइमलाइन';

  @override
  String get logValue => 'प्रमाण नोंदवा';

  @override
  String get editHabit => 'सवय बदला';

  @override
  String get restore => 'परत आणा';

  @override
  String get archive => 'आर्काइव्ह करा';

  @override
  String get delete => 'हटवा';

  @override
  String deleteTitle({required Object habit}) {
    return '$habit हटवायची?';
  }

  @override
  String get deleteBody =>
      'तिचा सगळा इतिहासही जाईल. आर्काइव्ह केल्यास इतिहास राहतो.';

  @override
  String get timelineHeader => 'टाइमलाइन';

  @override
  String noteFor({required Object date}) {
    return '$date साठी नोट';
  }

  @override
  String editNoteFor({required Object date}) {
    return '$date ची नोट बदला';
  }

  @override
  String get howDidItGo => 'कसं झालं?';

  @override
  String get markDone => 'पूर्ण म्हणून नोंदवा';

  @override
  String get markNotDone => 'अपूर्ण म्हणून नोंदवा';

  @override
  String get editNote => 'नोट बदला';

  @override
  String get addNote => 'नोट जोडा';

  @override
  String get removeNote => 'नोट काढा';

  @override
  String get habitNotFound => 'सवय सापडली नाही';

  @override
  String get showEarlier => 'आधीचे महिने दाखवा';

  @override
  String get addNoteToday => 'आजची नोट जोडा';

  @override
  String get note => 'नोट';

  @override
  String noteLabel({required Object note}) {
    return 'नोट: $note';
  }

  @override
  String get streak => 'स्ट्रीक';

  @override
  String get daysDone => 'पूर्ण दिवस';

  @override
  String get timelineHint =>
      'दिवस पूर्ण म्हणून नोंदवण्यासाठी किंवा पूर्ववत करण्यासाठी टॅप करा. नोटसाठी दाबून धरा.';

  @override
  String get timelineHintValues =>
      'दिवस पूर्ण म्हणून नोंदवण्यासाठी किंवा पूर्ववत करण्यासाठी टॅप करा. नोट आणि प्रमाणासाठी दाबून धरा.';

  @override
  String monthDoneCount({required int count}) {
    return '$count पूर्ण';
  }

  @override
  String get habitStarted => 'सवय सुरू झाली';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिवसांची स्ट्रीक!',
      one: '$count दिवसाची स्ट्रीक!',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आठवड्यांची स्ट्रीक!',
      one: '$count आठवड्याची स्ट्रीक!',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count महिन्यांची स्ट्रीक!',
      one: '$count महिन्याची स्ट्रीक!',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone असेच सुरू ठेवा.';
  }

  @override
  String targetLine({required Object amount}) {
    return 'टार्गेट $amount';
  }

  @override
  String get enterValue => 'प्रमाण लिहा';

  @override
  String get liveTimer => 'लाइव्ह टायमर';

  @override
  String get quickAdd => 'झटपट जोडा';

  @override
  String get hitTarget => 'टार्गेट गाठा';

  @override
  String get noteHeader => 'नोट';

  @override
  String get noteHint => 'कसं झालं? (ऐच्छिक)';

  @override
  String get monthlyGoal => 'महिन्याचे ध्येय';

  @override
  String get weeklyGoal => 'आठवड्याचे ध्येय';

  @override
  String get currentStreak => 'सध्याची स्ट्रीक';

  @override
  String doneOfDays({required int done, required int goal}) {
    return '$goal पैकी $done दिवस';
  }

  @override
  String saveAmount({required Object amount}) {
    return '$amount सेव्ह करा';
  }

  @override
  String subtractAmount({required Object amount}) {
    return '$amount कमी करा';
  }

  @override
  String addAmount({required Object amount}) {
    return '$amount जोडा';
  }

  @override
  String get noTarget => 'रोजचे टार्गेट नाही';

  @override
  String percentOfTarget({required Object percent}) {
    return 'आजच्या टार्गेटच्या $percent%';
  }

  @override
  String amountToGo({required Object amount}) {
    return '$amount बाकी';
  }

  @override
  String get targetReached => 'टार्गेट गाठले';

  @override
  String get timerOnlyTime =>
      'लाइव्ह टायमर फक्त मिनिटे किंवा तासांत मोजल्या जाणाऱ्या सवयींसाठी आहे.';

  @override
  String get pause => 'थांबवा';

  @override
  String get start => 'सुरू करा';

  @override
  String get resume => 'पुन्हा सुरू करा';

  @override
  String get addToLog => 'नोंदवा';

  @override
  String quickAddAmount({required Object amount}) {
    return 'झटपट $amount जोडा';
  }

  @override
  String get target => 'टार्गेट';

  @override
  String fillToTarget({required Object amount}) {
    return 'टार्गेटपर्यंत भरा, $amount';
  }

  @override
  String get clear => 'काढा';

  @override
  String get clearToZero => 'शून्य करा';

  @override
  String typeAmount({required Object unit}) {
    return 'प्रमाण लिहा: $unit';
  }

  @override
  String get noteOptional => 'नोट (ऐच्छिक)';

  @override
  String get timerAndMore => 'टायमर आणि इतर';

  @override
  String get options => 'पर्याय';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'पायरी $step / $total';
  }

  @override
  String get continueButton => 'पुढे जा';

  @override
  String get saveChanges => 'बदल सेव्ह करा';

  @override
  String get createHabit => 'सवय तयार करा';

  @override
  String get whatTracking => 'तुम्ही काय ट्रॅक करणार?';

  @override
  String get whatTrackingBody =>
      'दिवस कधी पूर्ण मानायचा ते निवडा. हे नंतर बदलता येईल.';

  @override
  String get typeTick => 'टिक';

  @override
  String get typeTickBody => 'दिवसातून एकदा, झाले की नाही';

  @override
  String get typeMeasurable => 'मोजता येणारी';

  @override
  String get typeMeasurableBody => 'आकडा नोंदवा: वेळ, अंतर, पेज, किती वेळा';

  @override
  String get direction => 'सवयीचा प्रकार';

  @override
  String get buildIt => 'लावायची';

  @override
  String get quitIt => 'सोडायची';

  @override
  String get buildBody =>
      'एक चांगली सवय. प्रत्येक पूर्ण दिवस तुमची स्ट्रीक वाढवतो.';

  @override
  String get quitBody =>
      'तुम्हाला सोडायची असलेली सवय. दूर राहिल्याचा प्रत्येक दिवस स्ट्रीक वाढवतो; चुकल्यास स्ट्रीक पुन्हा शून्यापासून सुरू होते.';

  @override
  String get makeItYours => 'तुमच्या पसंतीने सजवा';

  @override
  String get makeItYoursBody => 'एका नजरेत ओळखता येईल असे नाव, आयकॉन आणि चमक.';

  @override
  String get nameHeader => 'नाव';

  @override
  String get nameHint => 'उदा. सकाळची धाव';

  @override
  String get iconHeader => 'आयकॉन';

  @override
  String iconLabel({required Object icon}) {
    return '$icon आयकॉन';
  }

  @override
  String get glowHeader => 'चमक';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'लाइम',
      'Cyan': 'सियान',
      'Pink': 'गुलाबी',
      'Violet': 'जांभळा',
      'Orange': 'नारिंगी',
      'Yellow': 'पिवळा',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => 'हे कसे मोजणार?';

  @override
  String get howOften => 'किती वेळा?';

  @override
  String get unitHeader => 'एकक';

  @override
  String get customUnit => 'तुमचे एकक';

  @override
  String get customUnitHint => 'उदा. फेऱ्या';

  @override
  String get custom => 'तुमचे';

  @override
  String get dailyTargetHeader => 'रोजचे टार्गेट (ऐच्छिक)';

  @override
  String get noTargetHint =>
      'रिकामे ठेवल्यास नोंदवलेले कोणतेही प्रमाण पूर्ण मानले जाईल.';

  @override
  String get goalHeader => 'ध्येय';

  @override
  String get everyDay => 'दररोज';

  @override
  String get weekly => 'दर आठवड्याला';

  @override
  String get monthly => 'दर महिन्याला';

  @override
  String get fewerDaysWeek => 'आठवड्यात कमी दिवस';

  @override
  String get fewerDaysMonth => 'महिन्यात कमी दिवस';

  @override
  String get moreDaysWeek => 'आठवड्यात जास्त दिवस';

  @override
  String get moreDaysMonth => 'महिन्यात जास्त दिवस';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दिवस दर आठवड्याला',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दिवस दर महिन्याला',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'आठवड्यातून $count दिवस टिक करा. सुट्टीच्या दिवसांनी स्ट्रीक तुटत नाही.',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'महिन्यातून $count दिवस टिक करा. सुट्टीच्या दिवसांनी स्ट्रीक तुटत नाही.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'आठवड्यातून $count दिवस टार्गेट गाठा. सुट्टीच्या दिवसांनी स्ट्रीक तुटत नाही.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'महिन्यातून $count दिवस टार्गेट गाठा. सुट्टीच्या दिवसांनी स्ट्रीक तुटत नाही.',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => 'ही सवय कुठे बसते?';

  @override
  String get categoryHeader => 'कॅटेगरी';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'फिटनेस',
      'Health': 'आरोग्य',
      'Nutrition': 'पोषण',
      'Study': 'अभ्यास',
      'Work': 'काम',
      'Music': 'संगीत',
      'Art': 'कला',
      'Finances': 'पैसे',
      'Social': 'गाठीभेटी',
      'Morning': 'सकाळ',
      'Evening': 'संध्याकाळ',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => 'नवी कॅटेगरी';

  @override
  String get newCategoryHint => 'उदा. मनःशांती';

  @override
  String get remindMe => 'मला आठवण करा';

  @override
  String get remindMeBody => 'तुम्ही निवडलेल्या वेळी एक आठवण';

  @override
  String get reminder => 'रिमाइंडर';

  @override
  String reminderTime({required Object time}) {
    return 'रिमाइंडरची वेळ, $time. बदला';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'फिटनेस',
      'Health': 'आरोग्य',
      'Mind': 'मन',
      'Learn': 'शिकणे',
      'Work': 'काम',
      'Money': 'पैसे',
      'Food': 'जेवण',
      'Home': 'घर',
      'Social': 'गाठीभेटी',
      'Travel': 'प्रवास',
      'Hobbies': 'छंद',
      'Quit': 'सोडणे',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'धावणे',
      'Gym': 'जिम',
      'Read': 'वाचन',
      'Water': 'पाणी',
      'Music': 'संगीत',
      'Sleep': 'झोप',
      'Heart': 'हृदय',
      'Energy': 'एनर्जी',
      'Focus': 'फोकस',
      'Fire': 'आग',
      'Quit': 'सोडणे',
      'Money': 'पैसे',
      'Walk': 'चालणे',
      'Cycle': 'सायकल',
      'Swim': 'पोहणे',
      'Yoga': 'योग',
      'Hike': 'हायकिंग',
      'Sports': 'खेळ',
      'Tennis': 'टेनिस',
      'Basketball': 'बास्केटबॉल',
      'Martialarts': 'मार्शल आर्ट',
      'Stretch': 'स्ट्रेचिंग',
      'Meds': 'औषधे',
      'Vitamins': 'व्हिटॅमिन',
      'Weighin': 'वजन तपासणे',
      'Hygiene': 'स्वच्छता',
      'Sunlight': 'ऊन',
      'Checkup': 'चेकअप',
      'Skincare': 'स्किनकेअर',
      'Rest': 'आराम',
      'Meditate': 'ध्यान',
      'Journal': 'डायरी',
      'Gratitude': 'कृतज्ञता',
      'Mood': 'मूड',
      'Breathe': 'श्वास',
      'Pray': 'प्रार्थना',
      'Study': 'अभ्यास',
      'Language': 'भाषा',
      'Code': 'कोडिंग',
      'Podcast': 'पॉडकास्ट',
      'Idea': 'आयडिया',
      'Science': 'विज्ञान',
      'Write': 'लेखन',
      'Work': 'काम',
      'Tasks': 'टास्क',
      'Inbox': 'इनबॉक्स',
      'Plan': 'प्लॅन',
      'Timer': 'टायमर',
      'Desk': 'डेस्क',
      'Goal': 'ध्येय',
      'Save': 'बचत',
      'Budget': 'बजेट',
      'Invest': 'गुंतवणूक',
      'Nospend': 'खर्च नाही',
      'Bills': 'बिले',
      'Eatwell': 'चांगला आहार',
      'Cook': 'स्वयंपाक',
      'Veggies': 'भाज्या',
      'Fruit': 'फळे',
      'Breakfast': 'नाश्ता',
      'Coffee': 'कॉफी',
      'Tea': 'चहा',
      'Mealprep': 'जेवणाची तयारी',
      'Clean': 'साफसफाई',
      'Laundry': 'कपडे धुणे',
      'Dishes': 'भांडी',
      'Makebed': 'अंथरूण आवरणे',
      'Plants': 'झाडे',
      'Pet': 'पाळीव प्राणी',
      'Chores': 'घरकाम',
      'Recycle': 'रिसायकल',
      'Family': 'कुटुंब',
      'Friends': 'मित्रमंडळी',
      'Call': 'कॉल',
      'Message': 'मेसेज',
      'Kids': 'मुले',
      'Datenight': 'डेट नाइट',
      'Gift': 'भेटवस्तू',
      'Volunteer': 'समाजसेवा',
      'Travel': 'प्रवास',
      'Drive': 'ड्रायव्हिंग',
      'Train': 'ट्रेन',
      'Commute': 'ये-जा',
      'Explore': 'भटकंती',
      'Luggage': 'सामान',
      'Map': 'नकाशा',
      'Beach': 'समुद्रकिनारा',
      'Outdoors': 'मोकळी हवा',
      'Camp': 'कॅम्पिंग',
      'City': 'शहर',
      'Sail': 'नौकानयन',
      'Art': 'कला',
      'Photo': 'फोटो',
      'Games': 'गेम',
      'Piano': 'पियानो',
      'Garden': 'बागकाम',
      'Movies': 'चित्रपट',
      'Craft': 'हस्तकला',
      'Dance': 'डान्स',
      'Sing': 'गाणे',
      'Puzzle': 'कोडे',
      'Nosmoking': 'धूम्रपान नाही',
      'Noalcohol': 'दारू नाही',
      'Lessphone': 'कमी फोन',
      'Nojunkfood': 'जंक फूड नाही',
      'Nosugar': 'साखर नाही',
      'LessTV': 'कमी टीव्ही',
      'Nosnooze': 'स्नूझ नाही',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => 'सेटिंग्ज';

  @override
  String get lookHeader => 'रंगरूप';

  @override
  String get theme => 'थीम';

  @override
  String get themeNeonDark => 'निऑन डार्क';

  @override
  String get glowColor => 'चमकीचा रंग';

  @override
  String get preferencesHeader => 'प्राधान्ये';

  @override
  String get language => 'भाषा';

  @override
  String get languageSystem => 'फोनप्रमाणे';

  @override
  String get weekStartsOn => 'आठवड्याची सुरुवात';

  @override
  String get reminders => 'रिमाइंडर';

  @override
  String get remindersOff => 'सर्व सवयींसाठी बंद';

  @override
  String get remindersBlocked =>
      'नोटिफिकेशन ब्लॉक आहेत. परवानगी देण्यासाठी टॅप करा.';

  @override
  String get remindersInexact =>
      'एक तासापर्यंत उशीर होऊ शकतो. वेळेवर वाजण्यासाठी टॅप करा.';

  @override
  String get remindersOn => 'प्रत्येक सवयीच्या वेळी या फोनवर वाजतो';

  @override
  String get celebrations => 'जल्लोष';

  @override
  String get celebrationsBody => 'सर्व सवयी पूर्ण झाल्यावर शाबासकी';

  @override
  String get yourDataHeader => 'तुमचा डेटा';

  @override
  String get archivedHabits => 'आर्काइव्ह केलेल्या सवयी';

  @override
  String addCount({required int count}) {
    return '$count जोडा';
  }

  @override
  String get eraseAll => 'सर्व सवयी पुसा';

  @override
  String get eraseAllTitle => 'सर्व सवयी पुसायच्या?';

  @override
  String get eraseAllBody =>
      'प्रत्येक सवय आणि तिचा इतिहास या डिव्हाइसवरून हटवला जाईल.';

  @override
  String get erase => 'पुसा';

  @override
  String get archivedEmpty =>
      'आर्काइव्हमध्ये काही नाही. इतिहास न गमावता सवय थांबवण्यासाठी तिच्या पर्यायांमधून ती आर्काइव्ह करा.';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit, आर्काइव्ह केलेली. पर्याय';
  }

  @override
  String get aboutHeader => 'अ‍ॅपबद्दल';

  @override
  String get version => 'व्हर्जन';

  @override
  String get backupHeader => 'बॅकअप';

  @override
  String get cloudBackup => 'क्लाउड बॅकअप';

  @override
  String get backupUnsupported => 'Android आणि iPhone अ‍ॅपमध्ये उपलब्ध';

  @override
  String get connected => 'कनेक्ट आहे';

  @override
  String get backupOff => 'बंद आहे. तुमच्या सवयी याच फोनवर राहतात.';

  @override
  String get connecting => 'कनेक्ट होत आहे…';

  @override
  String get connect => 'कनेक्ट करा';

  @override
  String get disconnect => 'डिस्कनेक्ट करा';

  @override
  String disconnectTitle({required Object provider}) {
    return '$provider डिस्कनेक्ट करायचे?';
  }

  @override
  String disconnectBody({required Object provider}) {
    return 'आपोआप होणारे बॅकअप थांबतील. तुमचा शेवटचा बॅकअप $provider मध्ये राहील, त्यामुळे तो नंतर परत आणता येईल.';
  }

  @override
  String get autoBackup => 'आपोआप बॅकअप';

  @override
  String get autoBackupOff => 'फक्त “आता बॅकअप घ्या” वर टॅप केल्यावर';

  @override
  String get autoBackupDaily =>
      'अ‍ॅप उघडल्यावर, शेवटचा बॅकअप एका दिवसापेक्षा जुना असल्यास';

  @override
  String get autoBackupWeekly =>
      'अ‍ॅप उघडल्यावर, शेवटचा बॅकअप एका आठवड्यापेक्षा जुना असल्यास';

  @override
  String get frequencyOff => 'बंद';

  @override
  String get frequencyDaily => 'रोज';

  @override
  String get frequencyWeekly => 'दर आठवड्याला';

  @override
  String get backUpNow => 'आता बॅकअप घ्या';

  @override
  String get backingUp => 'बॅकअप होत आहे…';

  @override
  String get noBackupYet => 'अजून बॅकअप नाही';

  @override
  String lastBackup({required Object when}) {
    return 'शेवटचा बॅकअप: $when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date, $time';
  }

  @override
  String get restoreFromBackup => 'बॅकअपमधून परत आणा';

  @override
  String get restoreFromBackupBody => 'या फोनवरील सवयींची जागा घेतो';

  @override
  String get restoreTitle => 'बॅकअप परत आणायचा?';

  @override
  String restoreBody({required Object when}) {
    return 'या फोनवरील प्रत्येक सवय आणि सेटिंगच्या जागी हा बॅकअप येईल: $when.';
  }

  @override
  String connectedTo({required Object provider}) {
    return '$provider शी कनेक्ट झाले.';
  }

  @override
  String get disconnectedNotice =>
      'डिस्कनेक्ट झाले. तुमचा बॅकअप अजूनही तिथेच आहे.';

  @override
  String backedUpTo({required Object provider}) {
    return '$provider मध्ये बॅकअप झाला.';
  }

  @override
  String noBackupIn({required Object provider}) {
    return '$provider मध्ये अजून बॅकअप नाही.';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'बॅकअपमधून $count सवयी परत आणल्या.',
      one: 'बॅकअपमधून $count सवय परत आणली.',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed => 'बॅकअपमध्ये काहीतरी चुकले. पुन्हा प्रयत्न करा.';

  @override
  String get backupAccessDenied =>
      'Google Drive च्या अ‍ॅक्सेसला परवानगी मिळाली नाही.';

  @override
  String get backupSignInCancelled => 'Google साइन-इन रद्द झाले.';

  @override
  String get backupSignInFailed => 'Google मध्ये साइन इन करता आले नाही.';

  @override
  String get backupSignInAgain =>
      'Google Drive साठी पुन्हा साइन इन करावे लागेल. “सेटिंग्ज” उघडा आणि “आता बॅकअप घ्या” वर टॅप करा.';

  @override
  String get backupOffline =>
      'Google Drive शी संपर्क झाला नाही. तुमचे इंटरनेट कनेक्शन तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get backupStorageFull => 'तुमचे Google स्टोरेज भरले आहे.';

  @override
  String get backupRefused =>
      'Google Drive ने अ‍ॅक्सेस नाकारला. “सेटिंग्ज” मध्ये डिस्कनेक्ट करून पुन्हा कनेक्ट करा.';

  @override
  String get backupServerProblem =>
      'Google Drive मध्ये अडचण आली. नंतर पुन्हा प्रयत्न करा.';

  @override
  String get backupICloudOff =>
      'iCloud बंद आहे. iPhone च्या सेटिंग्ज अ‍ॅपमध्ये iCloud मध्ये साइन इन करा आणि iCloud Drive सुरू करा.';

  @override
  String get backupICloudProblem =>
      'iCloud मध्ये अडचण आली. नंतर पुन्हा प्रयत्न करा.';

  @override
  String get backupNotOurs => 'हा Neon अ‍ॅपचा बॅकअप नाही.';

  @override
  String get backupNewerVersion =>
      'हा बॅकअप अ‍ॅपच्या नव्या व्हर्जनने बनवला आहे. तो परत आणण्यासाठी अ‍ॅप अपडेट करा.';

  @override
  String get backupDamaged => 'बॅकअप फाइल खराब झाली आहे.';

  @override
  String get ringOnTimeTitle => 'अगदी वेळेवर वाजवायचे?';

  @override
  String get ringOnTimeBody =>
      'तुम्ही निवडलेल्या मिनिटालाच वाजण्यासाठी, Android मध्ये Neon ला अलार्म आणि रिमाइंडरची परवानगी द्यावी लागेल. त्याशिवाय रिमाइंडर एक तासापर्यंत उशिरा येऊ शकतात.';

  @override
  String get notNow => 'आता नाही';

  @override
  String get allow => 'परवानगी द्या';

  @override
  String get channelName => 'सवयींचे रिमाइंडर';

  @override
  String get channelDescription =>
      'प्रत्येक सवयीसाठी तुम्ही ठरवलेल्या वेळी एक आठवण';

  @override
  String get reminderQuit => 'निर्धारावर ठाम राहा. आजचे चेक-इन करा.';

  @override
  String reminderAmount({required Object amount}) {
    return '$amount: वेळ झाली. नोंदवण्यासाठी टॅप करा.';
  }

  @override
  String get reminderCheckIn => 'चेक-इनची वेळ झाली. तुमची स्ट्रीक सुरू ठेवा.';

  @override
  String get updateTapToCheck => 'अपडेट तपासण्यासाठी टॅप करा';

  @override
  String get updateChecking => 'अपडेट तपासत आहे…';

  @override
  String get updateLatest => 'तुमच्याकडे सर्वात नवे व्हर्जन आहे';

  @override
  String get updateAvailable => 'अपडेट उपलब्ध आहे. अपडेट करण्यासाठी टॅप करा.';

  @override
  String updateVersionOut({required Object version}) {
    return 'व्हर्जन $version आले आहे. अपडेट करण्यासाठी टॅप करा.';
  }

  @override
  String get updateDownloading => 'अपडेट डाउनलोड होत आहे…';

  @override
  String get updateDownloaded =>
      'अपडेट डाउनलोड झाले. रीस्टार्ट करण्यासाठी टॅप करा.';

  @override
  String get updateFailed =>
      'अपडेट पूर्ण झाले नाही. पुन्हा प्रयत्नासाठी टॅप करा.';

  @override
  String get updateFailedSnack =>
      'अपडेट पूर्ण झाले नाही. “सेटिंग्ज” मध्ये पुन्हा प्रयत्न करा.';

  @override
  String get updateReadyTitle => 'अपडेट तयार आहे';

  @override
  String get updateReadyBody =>
      'Neon चे नवे व्हर्जन डाउनलोड झाले आहे. इंस्टॉल पूर्ण करण्यासाठी रीस्टार्ट करा. तुमच्या सवयी जशा आहेत तशाच राहतील.';

  @override
  String get restartNow => 'आता रीस्टार्ट करा';

  @override
  String get updateNeededTitle => 'अपडेट आवश्यक आहे';

  @override
  String get updateNeededBody =>
      'Neon च्या या व्हर्जनला एका महत्त्वाच्या दुरुस्तीची गरज आहे. सवयी ट्रॅक करत राहण्यासाठी अपडेट करा. तुमच्या सवयी जशा आहेत तशाच राहतील.';

  @override
  String get update => 'अपडेट करा';

  @override
  String get newVersionTitle => 'नवे व्हर्जन उपलब्ध';

  @override
  String get newVersionBody =>
      'Neon चे नवे व्हर्जन दुरुस्त्या आणि सुधारणांसह आले आहे. आता अपडेट करा, किंवा सुरू ठेवा आणि नंतर अपडेट करा.';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'Neon $version दुरुस्त्या आणि सुधारणांसह आले आहे. आता अपडेट करा, किंवा सुरू ठेवा आणि नंतर अपडेट करा.';
  }

  @override
  String get later => 'नंतर';
}
