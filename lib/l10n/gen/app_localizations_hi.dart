// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get navToday => 'आज';

  @override
  String get navWeek => 'हफ़्ता';

  @override
  String get navInsights => 'इनसाइट';

  @override
  String get navSettings => 'सेटिंग';

  @override
  String get addHabit => 'आदत जोड़ें';

  @override
  String get undo => 'वापस लें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get save => 'सेव करें';

  @override
  String get add => 'जोड़ें';

  @override
  String get back => 'वापस';

  @override
  String get close => 'बंद करें';

  @override
  String get today => 'आज';

  @override
  String get yesterday => 'कल';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count हफ़्ते',
      one: '$count हफ़्ता',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count महीने',
      one: '$count महीना',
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
      'hr': 'घं॰',
      'min': 'मि॰',
      'km': 'किमी',
      'mi': 'मील',
      'pages': 'पेज',
      'glasses': 'गिलास',
      'reps': 'बार',
      'kcal': 'कैलोरी',
      'words': 'शब्द',
      'steps': 'कदम',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · बदलाव जारी';
  }

  @override
  String get backToToday => 'आज पर लौटें';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सबसे लंबी जारी स्ट्रीक, $count दिन',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => 'आज की प्रगति का रिंग';

  @override
  String doneOfTotal({required int done, required int total}) {
    return '$total में से $done पूरी';
  }

  @override
  String get onlyMonthlyHint =>
      'महीने के लक्ष्य नीचे, महीने के हिसाब में गिने जाते हैं।';

  @override
  String get addHabitHint => 'शुरू करने के लिए एक आदत जोड़ें।';

  @override
  String get allDone => 'सब पूरा! आज आपकी हर स्ट्रीक सुरक्षित है।';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'स्ट्रीक जारी रखने के लिए $count आदतें बाकी हैं।',
      one: 'स्ट्रीक जारी रखने के लिए $count आदत बाकी है।',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'सभी';

  @override
  String get filterQuitting => 'छोड़नी हैं';

  @override
  String thisMonthHeader({required Object month}) {
    return 'इस महीने · $month';
  }

  @override
  String get monthlyNotToday =>
      'महीने के लक्ष्य आज की प्रगति में नहीं गिने जाते।';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return 'इस हफ़्ते $goal में से $done';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return 'इस महीने $goal में से $done';
  }

  @override
  String get quittingStart => 'छोड़नी है · आज से शुरू करें';

  @override
  String quittingDay({required int count}) {
    return 'छोड़नी है · $count दिन से परहेज़';
  }

  @override
  String get startStreak => 'आज स्ट्रीक शुरू करें';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन की स्ट्रीक',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '$habit: $month का लक्ष्य पूरा';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return '$habit में $amount जोड़ें';
  }

  @override
  String markHabitDone({required Object habit}) {
    return '$habit: पूरा मार्क करें';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return '$habit: अधूरा मार्क करें';
  }

  @override
  String get openInsights => 'इनसाइट खोलें';

  @override
  String get logAmount => 'मात्रा दर्ज करें';

  @override
  String get habitOptions => 'आदत के विकल्प';

  @override
  String doneHeader({required int count}) {
    return 'पूरी · $count';
  }

  @override
  String get hide => 'छिपाएँ';

  @override
  String get show => 'दिखाएँ';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return '$month का लक्ष्य पूरा · दर्ज: $date';
  }

  @override
  String monthMetaDays({
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$month का लक्ष्य पूरा · $goal में से $done दिन';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '$habit: $month का लक्ष्य पूरा। दर्ज: $date।';
  }

  @override
  String monthDoneDays({
    required Object habit,
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$habit: $month का लक्ष्य पूरा। $goal में से $done दिन दर्ज।';
  }

  @override
  String showDate({required Object date}) {
    return '$date दिखाएँ';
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
    return '$habit: $date के लिए $amount';
  }

  @override
  String cleanLogged({required Object habit}) {
    return '$habit: परहेज़ का दिन दर्ज हुआ';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit: $date के लिए परहेज़ का दिन दर्ज हुआ';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit: परहेज़ का दिन हटाया गया';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit: $date से परहेज़ का दिन हटाया गया';
  }

  @override
  String markedDone({required Object habit}) {
    return '$habit: पूरा मार्क किया गया';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '$habit: $date के लिए पूरा मार्क किया गया';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '$habit: अधूरा मार्क किया गया';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '$habit: $date के लिए अधूरा मार्क किया गया';
  }

  @override
  String get noHabits => 'अभी कोई आदत नहीं';

  @override
  String get noHabitsBody =>
      'अच्छी आदत बनाएँ या बुरी आदत छोड़ें। टिक करें या संख्या दर्ज करें, और स्ट्रीक जारी रखें।';

  @override
  String get createAHabit => 'आदत बनाएँ';

  @override
  String get loadSamples => 'नमूना आदतें जोड़ें';

  @override
  String get days => 'दिन';

  @override
  String get thisWeek => 'इस हफ़्ते';

  @override
  String get lastWeek => 'पिछले हफ़्ते';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count हफ़्ते पहले',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => 'पिछला हफ़्ता';

  @override
  String get nextWeek => 'अगला हफ़्ता';

  @override
  String get weekScoreSoFar => 'हफ़्ते का अब तक का स्कोर';

  @override
  String get weekScore => 'हफ़्ते का स्कोर';

  @override
  String checkInsHit({required int hits, required int total}) {
    return '$total में से $hits चेक-इन पूरे';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन बाकी',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty => 'आपकी आदतें यहाँ दिखेंगी, हर आदत एक लाइन में।';

  @override
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  }) {
    return '$month में $goal में से $done';
  }

  @override
  String doneOfWeeklyGoal({required int done, required int goal}) {
    return '$goal में से $done · हफ़्ते का लक्ष्य';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '7 में से $done दिन';
  }

  @override
  String get legendDone => 'पूरा';

  @override
  String get legendPartial => 'थोड़ा';

  @override
  String get legendMissed => 'छूटा';

  @override
  String get legendUpcoming => 'आने वाला';

  @override
  String get legendMonthDone => 'महीना पूरा';

  @override
  String get stateDone => 'पूरा';

  @override
  String get stateNotDone => 'पूरा नहीं';

  @override
  String get statePartlyDone => 'थोड़ा पूरा';

  @override
  String get stateUpcoming => 'आने वाला';

  @override
  String stateDoneForMonth({required Object month}) {
    return '$month का लक्ष्य पूरा';
  }

  @override
  String get stateHasNote => 'नोट है';

  @override
  String get tapToClear => 'हटाने के लिए टैप करें';

  @override
  String get tapToLog => 'दर्ज करने के लिए टैप करें';

  @override
  String get insightsHeader => 'इनसाइट';

  @override
  String get insightsEmpty => 'अभी दिखाने को कुछ नहीं';

  @override
  String get insightsEmptyBody =>
      'आदत ट्रैक करना शुरू करते ही आपकी स्ट्रीक, ट्रेंड और सबसे अच्छे दिन यहाँ दिखेंगे।';

  @override
  String get openTimeline => 'टाइमलाइन खोलें';

  @override
  String get streakUnitDay => 'दिन की\nस्ट्रीक';

  @override
  String get streakUnitWeek => 'हफ़्ते की\nस्ट्रीक';

  @override
  String get streakUnitMonth => 'महीने की\nस्ट्रीक';

  @override
  String get bestStreak => 'सबसे लंबी स्ट्रीक';

  @override
  String get runningSince => 'कब से जारी';

  @override
  String get completion => 'पूरा किया';

  @override
  String get thisMonth => 'इस महीने';

  @override
  String get allTime => 'अब तक';

  @override
  String get completionTrend => 'पूरा करने का ट्रेंड';

  @override
  String rangeDays({required int count}) {
    return '$count दिन';
  }

  @override
  String trendLabel({required int count}) {
    return 'पिछले $count दिनों में पूरा करने का ट्रेंड';
  }

  @override
  String get last20Weeks => 'पिछले 20 हफ़्ते';

  @override
  String get tapDayToEdit => 'बदलने के लिए दिन पर टैप करें';

  @override
  String get heatmapLabel => 'पिछले 20 हफ़्तों में पूरा करने का हीटमैप';

  @override
  String get bestDays => 'सबसे अच्छे दिन';

  @override
  String bestDayWins({required Object weekday}) {
    return '$weekday सबसे आगे';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday, $percent प्रतिशत';
  }

  @override
  String get streakHistory => 'स्ट्रीक का इतिहास';

  @override
  String get noStreaks =>
      'अभी कोई स्ट्रीक नहीं। शुरू करने के लिए बस एक दिन काफ़ी है।';

  @override
  String sinceToday({required Object date}) {
    return '$date – आज';
  }

  @override
  String shortDays({required int count}) {
    return '$count दिन';
  }

  @override
  String shortWeeks({required int count}) {
    return '$count ह॰';
  }

  @override
  String shortMonths({required int count}) {
    return '$count माह';
  }

  @override
  String get timeline => 'टाइमलाइन';

  @override
  String get logValue => 'मात्रा दर्ज करें';

  @override
  String get editHabit => 'आदत बदलें';

  @override
  String get restore => 'वापस लाएँ';

  @override
  String get archive => 'आर्काइव करें';

  @override
  String get delete => 'मिटाएँ';

  @override
  String deleteTitle({required Object habit}) {
    return '$habit को मिटाएँ?';
  }

  @override
  String get deleteBody =>
      'इसका पूरा इतिहास भी मिट जाएगा। आर्काइव करने पर इतिहास बना रहता है।';

  @override
  String get timelineHeader => 'टाइमलाइन';

  @override
  String noteFor({required Object date}) {
    return '$date का नोट';
  }

  @override
  String editNoteFor({required Object date}) {
    return '$date का नोट बदलें';
  }

  @override
  String get howDidItGo => 'कैसा रहा?';

  @override
  String get markDone => 'पूरा मार्क करें';

  @override
  String get markNotDone => 'अधूरा मार्क करें';

  @override
  String get editNote => 'नोट बदलें';

  @override
  String get addNote => 'नोट जोड़ें';

  @override
  String get removeNote => 'नोट हटाएँ';

  @override
  String get habitNotFound => 'आदत नहीं मिली';

  @override
  String get showEarlier => 'पिछले महीने दिखाएँ';

  @override
  String get addNoteToday => 'आज का नोट जोड़ें';

  @override
  String get note => 'नोट';

  @override
  String noteLabel({required Object note}) {
    return 'नोट: $note';
  }

  @override
  String get streak => 'स्ट्रीक';

  @override
  String get daysDone => 'पूरे किए दिन';

  @override
  String get timelineHint =>
      'दिन को पूरा मार्क करने या वापस लेने के लिए टैप करें। नोट के लिए देर तक दबाएँ।';

  @override
  String get timelineHintValues =>
      'दिन को पूरा मार्क करने या वापस लेने के लिए टैप करें। नोट और मात्रा के लिए देर तक दबाएँ।';

  @override
  String monthDoneCount({required int count}) {
    return '$count पूरे';
  }

  @override
  String get habitStarted => 'आदत शुरू हुई';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन की स्ट्रीक!',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count हफ़्ते की स्ट्रीक!',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count महीने की स्ट्रीक!',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone ऐसे ही जारी रखें।';
  }

  @override
  String targetLine({required Object amount}) {
    return 'टारगेट $amount';
  }

  @override
  String get enterValue => 'मात्रा लिखें';

  @override
  String get liveTimer => 'लाइव टाइमर';

  @override
  String get quickAdd => 'झटपट जोड़ें';

  @override
  String get hitTarget => 'टारगेट पूरा करें';

  @override
  String get noteHeader => 'नोट';

  @override
  String get noteHint => 'कैसा रहा? (वैकल्पिक)';

  @override
  String get monthlyGoal => 'महीने का लक्ष्य';

  @override
  String get weeklyGoal => 'हफ़्ते का लक्ष्य';

  @override
  String get currentStreak => 'मौजूदा स्ट्रीक';

  @override
  String doneOfDays({required int done, required int goal}) {
    return '$goal में से $done दिन';
  }

  @override
  String saveAmount({required Object amount}) {
    return '$amount सेव करें';
  }

  @override
  String subtractAmount({required Object amount}) {
    return '$amount घटाएँ';
  }

  @override
  String addAmount({required Object amount}) {
    return '$amount जोड़ें';
  }

  @override
  String get noTarget => 'रोज़ का टारगेट नहीं है';

  @override
  String percentOfTarget({required Object percent}) {
    return 'आज के टारगेट का $percent%';
  }

  @override
  String amountToGo({required Object amount}) {
    return '$amount बाकी';
  }

  @override
  String get targetReached => 'टारगेट पूरा हुआ';

  @override
  String get timerOnlyTime =>
      'लाइव टाइमर सिर्फ़ मिनट या घंटों में मापी जाने वाली आदतों के लिए है।';

  @override
  String get pause => 'रोकें';

  @override
  String get start => 'शुरू करें';

  @override
  String get resume => 'फिर शुरू करें';

  @override
  String get addToLog => 'दर्ज करें';

  @override
  String quickAddAmount({required Object amount}) {
    return 'झटपट $amount जोड़ें';
  }

  @override
  String get target => 'टारगेट';

  @override
  String fillToTarget({required Object amount}) {
    return 'टारगेट तक भरें, $amount';
  }

  @override
  String get clear => 'हटाएँ';

  @override
  String get clearToZero => 'शून्य करें';

  @override
  String typeAmount({required Object unit}) {
    return 'मात्रा लिखें: $unit';
  }

  @override
  String get noteOptional => 'नोट (वैकल्पिक)';

  @override
  String get timerAndMore => 'टाइमर और अन्य';

  @override
  String get options => 'विकल्प';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'चरण $step / $total';
  }

  @override
  String get continueButton => 'आगे बढ़ें';

  @override
  String get saveChanges => 'बदलाव सेव करें';

  @override
  String get createHabit => 'आदत बनाएँ';

  @override
  String get whatTracking => 'आप क्या ट्रैक करेंगे?';

  @override
  String get whatTrackingBody =>
      'चुनें कि दिन कब पूरा माना जाए। इसे बाद में बदला जा सकता है।';

  @override
  String get typeTick => 'टिक';

  @override
  String get typeTickBody => 'दिन में एक बार, हुआ या नहीं';

  @override
  String get typeMeasurable => 'मापने वाली';

  @override
  String get typeMeasurableBody =>
      'संख्या दर्ज करें: समय, दूरी, पेज, कितनी बार';

  @override
  String get direction => 'आदत का प्रकार';

  @override
  String get buildIt => 'अपनानी है';

  @override
  String get quitIt => 'छोड़नी है';

  @override
  String get buildBody => 'एक अच्छी आदत। हर पूरा दिन आपकी स्ट्रीक बढ़ाता है।';

  @override
  String get quitBody =>
      'एक आदत जिसे आप छोड़ना चाहें। परहेज़ का हर दिन स्ट्रीक बढ़ाता है; चूकने पर स्ट्रीक फिर शून्य से शुरू होती है।';

  @override
  String get makeItYours => 'इसे अपना बनाएँ';

  @override
  String get makeItYoursBody => 'ऐसा नाम, आइकन और चमक जो एक नज़र में दिख जाए।';

  @override
  String get nameHeader => 'नाम';

  @override
  String get nameHint => 'जैसे सुबह की दौड़';

  @override
  String get iconHeader => 'आइकन';

  @override
  String iconLabel({required Object icon}) {
    return '$icon आइकन';
  }

  @override
  String get glowHeader => 'चमक';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'लाइम',
      'Cyan': 'सियान',
      'Pink': 'गुलाबी',
      'Violet': 'बैंगनी',
      'Orange': 'नारंगी',
      'Yellow': 'पीला',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => 'इसे कैसे मापेंगे?';

  @override
  String get howOften => 'कितनी बार?';

  @override
  String get unitHeader => 'इकाई';

  @override
  String get customUnit => 'अपनी इकाई';

  @override
  String get customUnitHint => 'जैसे चक्कर';

  @override
  String get custom => 'अपनी';

  @override
  String get dailyTargetHeader => 'रोज़ का टारगेट (वैकल्पिक)';

  @override
  String get noTargetHint =>
      'खाली छोड़ें तो कोई भी दर्ज मात्रा पूरी मानी जाएगी।';

  @override
  String get goalHeader => 'लक्ष्य';

  @override
  String get everyDay => 'हर दिन';

  @override
  String get weekly => 'हर हफ़्ते';

  @override
  String get monthly => 'हर महीने';

  @override
  String get fewerDaysWeek => 'हफ़्ते में कम दिन';

  @override
  String get fewerDaysMonth => 'महीने में कम दिन';

  @override
  String get moreDaysWeek => 'हफ़्ते में ज़्यादा दिन';

  @override
  String get moreDaysMonth => 'महीने में ज़्यादा दिन';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दिन हर हफ़्ते',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दिन हर महीने',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'हफ़्ते में $count दिन टिक करें। छुट्टी के दिनों से स्ट्रीक नहीं टूटती।',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'महीने में $count दिन टिक करें। छुट्टी के दिनों से स्ट्रीक नहीं टूटती।',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'हफ़्ते में $count दिन टारगेट पूरा करें। छुट्टी के दिनों से स्ट्रीक नहीं टूटती।',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'महीने में $count दिन टारगेट पूरा करें। छुट्टी के दिनों से स्ट्रीक नहीं टूटती।',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => 'यह दिन में कहाँ फ़िट होगी?';

  @override
  String get categoryHeader => 'कैटगरी';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'फ़िटनेस',
      'Health': 'सेहत',
      'Nutrition': 'पोषण',
      'Study': 'पढ़ाई',
      'Work': 'काम',
      'Music': 'संगीत',
      'Art': 'कला',
      'Finances': 'पैसे',
      'Social': 'मेल-जोल',
      'Morning': 'सुबह',
      'Evening': 'शाम',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => 'नई कैटगरी';

  @override
  String get newCategoryHint => 'जैसे मन की शांति';

  @override
  String get remindMe => 'मुझे याद दिलाएँ';

  @override
  String get remindMeBody => 'आपके चुने समय पर एक रिमाइंडर';

  @override
  String get reminder => 'रिमाइंडर';

  @override
  String reminderTime({required Object time}) {
    return 'रिमाइंडर का समय, $time। बदलें';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'फ़िटनेस',
      'Health': 'सेहत',
      'Mind': 'मन',
      'Learn': 'सीखना',
      'Work': 'काम',
      'Money': 'पैसे',
      'Food': 'खाना',
      'Home': 'घर',
      'Social': 'मेल-जोल',
      'Travel': 'यात्रा',
      'Hobbies': 'शौक',
      'Quit': 'छोड़ना',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'दौड़',
      'Gym': 'जिम',
      'Read': 'पढ़ना',
      'Water': 'पानी',
      'Music': 'संगीत',
      'Sleep': 'नींद',
      'Heart': 'दिल',
      'Energy': 'एनर्जी',
      'Focus': 'फ़ोकस',
      'Fire': 'आग',
      'Quit': 'छोड़ना',
      'Money': 'पैसे',
      'Walk': 'पैदल चलना',
      'Cycle': 'साइकल',
      'Swim': 'तैराकी',
      'Yoga': 'योग',
      'Hike': 'हाइकिंग',
      'Sports': 'खेल',
      'Tennis': 'टेनिस',
      'Basketball': 'बास्केटबॉल',
      'Martialarts': 'मार्शल आर्ट',
      'Stretch': 'स्ट्रेचिंग',
      'Meds': 'दवाइयाँ',
      'Vitamins': 'विटामिन',
      'Weighin': 'वज़न जाँच',
      'Hygiene': 'साफ़-सफ़ाई',
      'Sunlight': 'धूप',
      'Checkup': 'चेकअप',
      'Skincare': 'स्किनकेयर',
      'Rest': 'आराम',
      'Meditate': 'ध्यान',
      'Journal': 'डायरी',
      'Gratitude': 'आभार',
      'Mood': 'मूड',
      'Breathe': 'साँस',
      'Pray': 'प्रार्थना',
      'Study': 'पढ़ाई',
      'Language': 'भाषा',
      'Code': 'कोडिंग',
      'Podcast': 'पॉडकास्ट',
      'Idea': 'आइडिया',
      'Science': 'विज्ञान',
      'Write': 'लिखना',
      'Work': 'काम',
      'Tasks': 'टास्क',
      'Inbox': 'इनबॉक्स',
      'Plan': 'प्लान',
      'Timer': 'टाइमर',
      'Desk': 'डेस्क',
      'Goal': 'लक्ष्य',
      'Save': 'बचत',
      'Budget': 'बजट',
      'Invest': 'निवेश',
      'Nospend': 'बिना खर्च',
      'Bills': 'बिल',
      'Eatwell': 'अच्छा खाना',
      'Cook': 'खाना बनाना',
      'Veggies': 'सब्ज़ियाँ',
      'Fruit': 'फल',
      'Breakfast': 'नाश्ता',
      'Coffee': 'कॉफ़ी',
      'Tea': 'चाय',
      'Mealprep': 'खाने की तैयारी',
      'Clean': 'सफ़ाई',
      'Laundry': 'कपड़े धोना',
      'Dishes': 'बर्तन',
      'Makebed': 'बिस्तर ठीक करना',
      'Plants': 'पौधे',
      'Pet': 'पालतू जानवर',
      'Chores': 'घर के काम',
      'Recycle': 'रीसाइकल',
      'Family': 'परिवार',
      'Friends': 'दोस्त',
      'Call': 'कॉल',
      'Message': 'मैसेज',
      'Kids': 'बच्चे',
      'Datenight': 'डेट नाइट',
      'Gift': 'तोहफ़ा',
      'Volunteer': 'सेवा',
      'Travel': 'यात्रा',
      'Drive': 'ड्राइविंग',
      'Train': 'ट्रेन',
      'Commute': 'आना-जाना',
      'Explore': 'घूमना',
      'Luggage': 'सामान',
      'Map': 'नक्शा',
      'Beach': 'बीच',
      'Outdoors': 'खुली हवा',
      'Camp': 'कैंपिंग',
      'City': 'शहर',
      'Sail': 'नौकायन',
      'Art': 'कला',
      'Photo': 'फ़ोटो',
      'Games': 'गेम',
      'Piano': 'पियानो',
      'Garden': 'बागवानी',
      'Movies': 'फ़िल्में',
      'Craft': 'क्राफ़्ट',
      'Dance': 'डांस',
      'Sing': 'गाना',
      'Puzzle': 'पहेली',
      'Nosmoking': 'धूम्रपान नहीं',
      'Noalcohol': 'शराब नहीं',
      'Lessphone': 'कम फ़ोन',
      'Nojunkfood': 'जंक फ़ूड नहीं',
      'Nosugar': 'चीनी नहीं',
      'LessTV': 'कम टीवी',
      'Nosnooze': 'स्नूज़ नहीं',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => 'सेटिंग';

  @override
  String get lookHeader => 'रूप-रंग';

  @override
  String get theme => 'थीम';

  @override
  String get themeNeonDark => 'नियॉन डार्क';

  @override
  String get glowColor => 'चमक का रंग';

  @override
  String get preferencesHeader => 'पसंद';

  @override
  String get language => 'भाषा';

  @override
  String get languageSystem => 'फ़ोन जैसी';

  @override
  String get weekStartsOn => 'हफ़्ते की शुरुआत';

  @override
  String get reminders => 'रिमाइंडर';

  @override
  String get remindersOff => 'सभी आदतों के लिए बंद';

  @override
  String get remindersBlocked =>
      'नोटिफ़िकेशन ब्लॉक हैं। अनुमति देने के लिए टैप करें।';

  @override
  String get remindersInexact =>
      'एक घंटे तक की देरी हो सकती है। समय पर बजाने के लिए टैप करें।';

  @override
  String get remindersOn => 'हर आदत के समय पर इस फ़ोन पर बजता है';

  @override
  String get celebrations => 'जश्न';

  @override
  String get celebrationsBody => 'सारी आदतें पूरी होने पर शाबाशी';

  @override
  String get yourDataHeader => 'आपका डेटा';

  @override
  String get archivedHabits => 'आर्काइव की गई आदतें';

  @override
  String addCount({required int count}) {
    return '$count जोड़ें';
  }

  @override
  String get eraseAll => 'सभी आदतें मिटाएँ';

  @override
  String get eraseAllTitle => 'सभी आदतें मिटाएँ?';

  @override
  String get eraseAllBody => 'हर आदत और उसका इतिहास इस डिवाइस से मिट जाएगा।';

  @override
  String get erase => 'मिटाएँ';

  @override
  String get archivedEmpty =>
      'आर्काइव में कुछ नहीं है। इतिहास खोए बिना किसी आदत को रोकने के लिए उसे उसके विकल्पों से आर्काइव करें।';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit, आर्काइव की गई। विकल्प';
  }

  @override
  String get aboutHeader => 'ऐप के बारे में';

  @override
  String get version => 'वर्शन';

  @override
  String get backupHeader => 'बैकअप';

  @override
  String get cloudBackup => 'क्लाउड बैकअप';

  @override
  String get backupUnsupported => 'Android और iPhone ऐप में उपलब्ध';

  @override
  String get connected => 'कनेक्ट है';

  @override
  String get backupOff => 'बंद है। आपकी आदतें इसी फ़ोन में रहती हैं।';

  @override
  String get connecting => 'कनेक्ट हो रहा है…';

  @override
  String get connect => 'कनेक्ट करें';

  @override
  String get disconnect => 'डिस्कनेक्ट करें';

  @override
  String disconnectTitle({required Object provider}) {
    return '$provider को डिस्कनेक्ट करें?';
  }

  @override
  String disconnectBody({required Object provider}) {
    return 'अपने-आप बैकअप होना बंद हो जाएगा। आपका पिछला बैकअप $provider में रहेगा, ताकि उसे बाद में वापस लाया जा सके।';
  }

  @override
  String get autoBackup => 'अपने-आप बैकअप';

  @override
  String get autoBackupOff => 'सिर्फ़ “अभी बैकअप लें” पर टैप करने से';

  @override
  String get autoBackupDaily =>
      'ऐप खोलने पर, अगर पिछला बैकअप एक दिन से पुराना हो';

  @override
  String get autoBackupWeekly =>
      'ऐप खोलने पर, अगर पिछला बैकअप एक हफ़्ते से पुराना हो';

  @override
  String get frequencyOff => 'बंद';

  @override
  String get frequencyDaily => 'रोज़';

  @override
  String get frequencyWeekly => 'हर हफ़्ते';

  @override
  String get backUpNow => 'अभी बैकअप लें';

  @override
  String get backingUp => 'बैकअप हो रहा है…';

  @override
  String get noBackupYet => 'अभी कोई बैकअप नहीं';

  @override
  String lastBackup({required Object when}) {
    return 'पिछला बैकअप: $when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date, $time';
  }

  @override
  String get restoreFromBackup => 'बैकअप से वापस लाएँ';

  @override
  String get restoreFromBackupBody => 'इस फ़ोन की आदतों की जगह ले लेता है';

  @override
  String get restoreTitle => 'बैकअप वापस लाएँ?';

  @override
  String restoreBody({required Object when}) {
    return 'इस फ़ोन की हर आदत और सेटिंग की जगह यह बैकअप आ जाएगा: $when।';
  }

  @override
  String connectedTo({required Object provider}) {
    return '$provider से कनेक्ट हो गया।';
  }

  @override
  String get disconnectedNotice =>
      'डिस्कनेक्ट हो गया। आपका बैकअप अब भी वहीं है।';

  @override
  String backedUpTo({required Object provider}) {
    return '$provider में बैकअप हो गया।';
  }

  @override
  String noBackupIn({required Object provider}) {
    return '$provider में अभी कोई बैकअप नहीं है।';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'बैकअप से $count आदतें वापस आ गईं।',
      one: 'बैकअप से $count आदत वापस आ गई।',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed => 'बैकअप में कुछ गड़बड़ हुई। फिर कोशिश करें।';

  @override
  String get backupAccessDenied =>
      'Google Drive के ऐक्सेस की अनुमति नहीं मिली।';

  @override
  String get backupSignInCancelled => 'Google साइन-इन रद्द हो गया।';

  @override
  String get backupSignInFailed => 'Google में साइन इन नहीं हो सका।';

  @override
  String get backupSignInAgain =>
      'Google Drive के लिए फिर से साइन इन करना होगा। “सेटिंग” खोलें और “अभी बैकअप लें” पर टैप करें।';

  @override
  String get backupOffline =>
      'Google Drive से संपर्क नहीं हो सका। अपना इंटरनेट कनेक्शन देखें और फिर कोशिश करें।';

  @override
  String get backupStorageFull => 'आपका Google स्टोरेज भर गया है।';

  @override
  String get backupRefused =>
      'Google Drive ने ऐक्सेस नहीं दिया। “सेटिंग” में डिस्कनेक्ट करके फिर से कनेक्ट करें।';

  @override
  String get backupServerProblem =>
      'Google Drive में कोई दिक्कत आई। बाद में फिर कोशिश करें।';

  @override
  String get backupICloudOff =>
      'iCloud बंद है। iPhone के सेटिंग ऐप में iCloud में साइन इन करें और iCloud Drive चालू करें।';

  @override
  String get backupICloudProblem =>
      'iCloud में कोई दिक्कत आई। बाद में फिर कोशिश करें।';

  @override
  String get backupNotOurs => 'यह Neon ऐप का बैकअप नहीं है।';

  @override
  String get backupNewerVersion =>
      'यह बैकअप ऐप के नए वर्शन से बना है। इसे वापस लाने के लिए ऐप अपडेट करें।';

  @override
  String get backupDamaged => 'बैकअप फ़ाइल खराब है।';

  @override
  String get ringOnTimeTitle => 'ठीक समय पर बजाएँ?';

  @override
  String get ringOnTimeBody =>
      'आपके चुने मिनट पर ही बजने के लिए, Android में Neon को अलार्म और रिमाइंडर की अनुमति देनी होगी। इसके बिना रिमाइंडर एक घंटे तक देर से आ सकते हैं।';

  @override
  String get notNow => 'अभी नहीं';

  @override
  String get allow => 'अनुमति दें';

  @override
  String get channelName => 'आदतों के रिमाइंडर';

  @override
  String get channelDescription => 'हर आदत के लिए आपके चुने समय पर एक रिमाइंडर';

  @override
  String get reminderQuit => 'अपने इरादे पर टिके रहें। आज का चेक-इन करें।';

  @override
  String reminderAmount({required Object amount}) {
    return '$amount का समय हो गया। दर्ज करने के लिए टैप करें।';
  }

  @override
  String get reminderCheckIn => 'चेक-इन का समय हो गया। अपनी स्ट्रीक जारी रखें।';

  @override
  String get updateTapToCheck => 'अपडेट देखने के लिए टैप करें';

  @override
  String get updateChecking => 'अपडेट देखे जा रहे हैं…';

  @override
  String get updateLatest => 'आपके पास सबसे नया वर्शन है';

  @override
  String get updateAvailable => 'अपडेट उपलब्ध है। अपडेट करने के लिए टैप करें।';

  @override
  String updateVersionOut({required Object version}) {
    return 'वर्शन $version आ गया है। अपडेट करने के लिए टैप करें।';
  }

  @override
  String get updateDownloading => 'अपडेट डाउनलोड हो रहा है…';

  @override
  String get updateDownloaded =>
      'अपडेट डाउनलोड हो गया। रीस्टार्ट करने के लिए टैप करें।';

  @override
  String get updateFailed => 'अपडेट पूरा नहीं हुआ। फिर कोशिश के लिए टैप करें।';

  @override
  String get updateFailedSnack =>
      'अपडेट पूरा नहीं हुआ। “सेटिंग” में फिर कोशिश करें।';

  @override
  String get updateReadyTitle => 'अपडेट तैयार है';

  @override
  String get updateReadyBody =>
      'Neon का नया वर्शन डाउनलोड हो गया है। इंस्टॉल पूरा करने के लिए रीस्टार्ट करें। आपकी आदतें जैसी हैं वैसी ही रहेंगी।';

  @override
  String get restartNow => 'अभी रीस्टार्ट करें';

  @override
  String get updateNeededTitle => 'अपडेट ज़रूरी है';

  @override
  String get updateNeededBody =>
      'Neon के इस वर्शन में एक ज़रूरी सुधार चाहिए। आदतें ट्रैक करते रहने के लिए अपडेट करें। आपकी आदतें जैसी हैं वैसी ही रहेंगी।';

  @override
  String get update => 'अपडेट करें';

  @override
  String get newVersionTitle => 'नया वर्शन उपलब्ध है';

  @override
  String get newVersionBody =>
      'Neon का नया वर्शन सुधारों के साथ आ गया है। अभी अपडेट करें, या जारी रखें और बाद में अपडेट करें।';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'Neon $version सुधारों के साथ आ गया है। अभी अपडेट करें, या जारी रखें और बाद में अपडेट करें।';
  }

  @override
  String get later => 'बाद में';
}
