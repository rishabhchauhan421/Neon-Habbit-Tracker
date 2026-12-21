// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get navToday => 'আজ';

  @override
  String get navWeek => 'সপ্তাহ';

  @override
  String get navInsights => 'ইনসাইট';

  @override
  String get navSettings => 'সেটিংস';

  @override
  String get addHabit => 'অভ্যাস যোগ করুন';

  @override
  String get undo => 'ফিরিয়ে নিন';

  @override
  String get cancel => 'বাতিল';

  @override
  String get save => 'সেভ করুন';

  @override
  String get add => 'যোগ করুন';

  @override
  String get back => 'পেছনে';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get today => 'আজ';

  @override
  String get yesterday => 'গতকাল';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিন',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সপ্তাহ',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count মাস',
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
      'hr': 'ঘণ্টা',
      'min': 'মিনিট',
      'km': 'কিমি',
      'mi': 'মাইল',
      'pages': 'পৃষ্ঠা',
      'glasses': 'গ্লাস',
      'reps': 'বার',
      'kcal': 'ক্যালরি',
      'words': 'শব্দ',
      'steps': 'স্টেপ',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · এডিট চলছে';
  }

  @override
  String get backToToday => 'আজকে ফিরুন';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'সবচেয়ে লম্বা চলমান স্ট্রিক, $count দিন',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => 'আজকের অগ্রগতির রিং';

  @override
  String doneOfTotal({required int done, required int total}) {
    return '$totalটির মধ্যে $doneটি সম্পন্ন';
  }

  @override
  String get onlyMonthlyHint => 'মাসিক লক্ষ্য নিচে, মাসের হিসাবে ধরা হয়।';

  @override
  String get addHabitHint => 'শুরু করতে একটি অভ্যাস যোগ করুন।';

  @override
  String get allDone => 'সব শেষ! আজ আপনার সব স্ট্রিক নিরাপদ।';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'স্ট্রিক চালু রাখতে আর $countটি অভ্যাস বাকি।',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'সব';

  @override
  String get filterQuitting => 'ছাড়ছি';

  @override
  String thisMonthHeader({required Object month}) {
    return 'এই মাসে · $month';
  }

  @override
  String get monthlyNotToday => 'মাসিক লক্ষ্য আজকের অগ্রগতিতে ধরা হয় না।';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return 'এই সপ্তাহে $goal-এর মধ্যে $done';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return 'এই মাসে $goal-এর মধ্যে $done';
  }

  @override
  String get quittingStart => 'ছাড়ছি · আজই শুরু করুন';

  @override
  String quittingDay({required int count}) {
    return 'ছাড়ছি · $count দিন বিরত';
  }

  @override
  String get startStreak => 'আজ স্ট্রিক শুরু করুন';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিনের স্ট্রিক',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '$habit: $month মাসের লক্ষ্য পূরণ';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return '$habit: $amount যোগ করুন';
  }

  @override
  String markHabitDone({required Object habit}) {
    return '$habit: সম্পন্ন চিহ্ন দিন';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return '$habit: অসম্পন্ন চিহ্ন দিন';
  }

  @override
  String get openInsights => 'ইনসাইট খুলুন';

  @override
  String get logAmount => 'পরিমাণ লগ করুন';

  @override
  String get habitOptions => 'অভ্যাসের অপশন';

  @override
  String doneHeader({required int count}) {
    return 'সম্পন্ন · $count';
  }

  @override
  String get hide => 'লুকান';

  @override
  String get show => 'দেখান';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return '$month মাসের লক্ষ্য পূরণ · লগ: $date';
  }

  @override
  String monthMetaDays({
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$month মাসের লক্ষ্য পূরণ · $goal দিনের মধ্যে $done দিন';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '$habit: $month মাসের লক্ষ্য পূরণ। লগ: $date।';
  }

  @override
  String monthDoneDays({
    required Object habit,
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$habit: $month মাসের লক্ষ্য পূরণ। $goal দিনের মধ্যে $done দিন লগ হয়েছে।';
  }

  @override
  String showDate({required Object date}) {
    return '$date দেখান';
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
    return '$habit: $date তারিখে $amount';
  }

  @override
  String cleanLogged({required Object habit}) {
    return '$habit: বিরত থাকার দিন লগ হয়েছে';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit: $date তারিখে বিরত থাকার দিন লগ হয়েছে';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit: বিরত থাকার দিন সরানো হয়েছে';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit: $date তারিখের বিরত থাকার দিন সরানো হয়েছে';
  }

  @override
  String markedDone({required Object habit}) {
    return '$habit: সম্পন্ন চিহ্ন দেওয়া হয়েছে';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '$habit: $date তারিখে সম্পন্ন চিহ্ন দেওয়া হয়েছে';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '$habit: অসম্পন্ন চিহ্ন দেওয়া হয়েছে';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '$habit: $date তারিখে অসম্পন্ন চিহ্ন দেওয়া হয়েছে';
  }

  @override
  String get noHabits => 'এখনও কোনো অভ্যাস নেই';

  @override
  String get noHabitsBody =>
      'ভালো অভ্যাস গড়ুন বা খারাপ অভ্যাস ছাড়ুন। টিক দিন বা সংখ্যা লগ করুন, আর স্ট্রিক চালু রাখুন।';

  @override
  String get createAHabit => 'অভ্যাস তৈরি করুন';

  @override
  String get loadSamples => 'নমুনা অভ্যাস যোগ করুন';

  @override
  String get days => 'দিন';

  @override
  String get thisWeek => 'এই সপ্তাহ';

  @override
  String get lastWeek => 'গত সপ্তাহ';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সপ্তাহ আগে',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => 'আগের সপ্তাহ';

  @override
  String get nextWeek => 'পরের সপ্তাহ';

  @override
  String get weekScoreSoFar => 'সপ্তাহের এ পর্যন্ত স্কোর';

  @override
  String get weekScore => 'সপ্তাহের স্কোর';

  @override
  String checkInsHit({required int hits, required int total}) {
    return '$totalটির মধ্যে $hitsটি চেক-ইন সম্পন্ন';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিন বাকি',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty =>
      'আপনার অভ্যাসগুলো এখানে দেখা যাবে, প্রতিটি এক সারিতে।';

  @override
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  }) {
    return '$month: $goal-এর মধ্যে $done';
  }

  @override
  String doneOfWeeklyGoal({required int done, required int goal}) {
    return '$goal-এর মধ্যে $done · সাপ্তাহিক লক্ষ্য';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '7 দিনের মধ্যে $done দিন';
  }

  @override
  String get legendDone => 'সম্পন্ন';

  @override
  String get legendPartial => 'আংশিক';

  @override
  String get legendMissed => 'বাদ গেছে';

  @override
  String get legendUpcoming => 'আসছে';

  @override
  String get legendMonthDone => 'মাস সম্পন্ন';

  @override
  String get stateDone => 'সম্পন্ন';

  @override
  String get stateNotDone => 'সম্পন্ন হয়নি';

  @override
  String get statePartlyDone => 'আংশিক সম্পন্ন';

  @override
  String get stateUpcoming => 'আসছে';

  @override
  String stateDoneForMonth({required Object month}) {
    return '$month মাসের লক্ষ্য পূরণ';
  }

  @override
  String get stateHasNote => 'নোট আছে';

  @override
  String get tapToClear => 'মুছতে ট্যাপ করুন';

  @override
  String get tapToLog => 'লগ করতে ট্যাপ করুন';

  @override
  String get insightsHeader => 'ইনসাইট';

  @override
  String get insightsEmpty => 'এখনও দেখানোর কিছু নেই';

  @override
  String get insightsEmptyBody =>
      'অভ্যাস ট্র্যাক করা শুরু করলে স্ট্রিক, ট্রেন্ড ও আপনার সেরা দিনগুলো এখানে দেখা যাবে।';

  @override
  String get openTimeline => 'টাইমলাইন খুলুন';

  @override
  String get streakUnitDay => 'দিনের\nস্ট্রিক';

  @override
  String get streakUnitWeek => 'সপ্তাহের\nস্ট্রিক';

  @override
  String get streakUnitMonth => 'মাসের\nস্ট্রিক';

  @override
  String get bestStreak => 'সেরা স্ট্রিক';

  @override
  String get runningSince => 'শুরু হয়েছে';

  @override
  String get completion => 'সম্পন্নের হার';

  @override
  String get thisMonth => 'এই মাসে';

  @override
  String get allTime => 'সব মিলিয়ে';

  @override
  String get completionTrend => 'সম্পন্নের ট্রেন্ড';

  @override
  String rangeDays({required int count}) {
    return '$count দিন';
  }

  @override
  String trendLabel({required int count}) {
    return 'গত $count দিনের সম্পন্নের ট্রেন্ড';
  }

  @override
  String get last20Weeks => 'গত 20 সপ্তাহ';

  @override
  String get tapDayToEdit => 'এডিট করতে দিনে ট্যাপ করুন';

  @override
  String get heatmapLabel => 'গত 20 সপ্তাহের সম্পন্নের হিটম্যাপ';

  @override
  String get bestDays => 'সেরা দিন';

  @override
  String bestDayWins({required Object weekday}) {
    return '$weekday সবার সেরা';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday, $percent শতাংশ';
  }

  @override
  String get streakHistory => 'স্ট্রিকের ইতিহাস';

  @override
  String get noStreaks => 'এখনও কোনো স্ট্রিক নেই। শুরু করতে একটা দিনই যথেষ্ট।';

  @override
  String sinceToday({required Object date}) {
    return '$date – আজ';
  }

  @override
  String shortDays({required int count}) {
    return '$count দিন';
  }

  @override
  String shortWeeks({required int count}) {
    return '$count সপ্তা';
  }

  @override
  String shortMonths({required int count}) {
    return '$count মাস';
  }

  @override
  String get timeline => 'টাইমলাইন';

  @override
  String get logValue => 'পরিমাণ লগ করুন';

  @override
  String get editHabit => 'অভ্যাস এডিট করুন';

  @override
  String get restore => 'ফিরিয়ে আনুন';

  @override
  String get archive => 'আর্কাইভ করুন';

  @override
  String get delete => 'মুছুন';

  @override
  String deleteTitle({required Object habit}) {
    return '$habit মুছবেন?';
  }

  @override
  String get deleteBody =>
      'এর পুরো ইতিহাসও মুছে যাবে। আর্কাইভ করলে ইতিহাস থেকে যায়।';

  @override
  String get timelineHeader => 'টাইমলাইন';

  @override
  String noteFor({required Object date}) {
    return '$date তারিখের নোট';
  }

  @override
  String editNoteFor({required Object date}) {
    return '$date তারিখের নোট এডিট করুন';
  }

  @override
  String get howDidItGo => 'কেমন হলো?';

  @override
  String get markDone => 'সম্পন্ন চিহ্ন দিন';

  @override
  String get markNotDone => 'অসম্পন্ন চিহ্ন দিন';

  @override
  String get editNote => 'নোট এডিট করুন';

  @override
  String get addNote => 'নোট যোগ করুন';

  @override
  String get removeNote => 'নোট সরান';

  @override
  String get habitNotFound => 'অভ্যাসটি পাওয়া যায়নি';

  @override
  String get showEarlier => 'আগের মাসগুলো দেখান';

  @override
  String get addNoteToday => 'আজকের নোট যোগ করুন';

  @override
  String get note => 'নোট';

  @override
  String noteLabel({required Object note}) {
    return 'নোট: $note';
  }

  @override
  String get streak => 'স্ট্রিক';

  @override
  String get daysDone => 'সম্পন্ন দিন';

  @override
  String get timelineHint =>
      'দিনে ট্যাপ করে সম্পন্ন চিহ্ন দিন বা ফিরিয়ে নিন। নোটের জন্য চেপে ধরে রাখুন।';

  @override
  String get timelineHintValues =>
      'দিনে ট্যাপ করে সম্পন্ন চিহ্ন দিন বা ফিরিয়ে নিন। নোট ও পরিমাণের জন্য চেপে ধরে রাখুন।';

  @override
  String monthDoneCount({required int count}) {
    return '$count দিন সম্পন্ন';
  }

  @override
  String get habitStarted => 'অভ্যাস শুরু';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিনের স্ট্রিক!',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count সপ্তাহের স্ট্রিক!',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count মাসের স্ট্রিক!',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone এভাবেই চালিয়ে যান।';
  }

  @override
  String targetLine({required Object amount}) {
    return 'টার্গেট $amount';
  }

  @override
  String get enterValue => 'পরিমাণ লিখুন';

  @override
  String get liveTimer => 'লাইভ টাইমার';

  @override
  String get quickAdd => 'ঝটপট যোগ';

  @override
  String get hitTarget => 'টার্গেট পূরণ করুন';

  @override
  String get noteHeader => 'নোট';

  @override
  String get noteHint => 'কেমন হলো? (ঐচ্ছিক)';

  @override
  String get monthlyGoal => 'মাসিক লক্ষ্য';

  @override
  String get weeklyGoal => 'সাপ্তাহিক লক্ষ্য';

  @override
  String get currentStreak => 'বর্তমান স্ট্রিক';

  @override
  String doneOfDays({required int done, required int goal}) {
    return '$goal দিনের মধ্যে $done দিন';
  }

  @override
  String saveAmount({required Object amount}) {
    return '$amount সেভ করুন';
  }

  @override
  String subtractAmount({required Object amount}) {
    return '$amount কমান';
  }

  @override
  String addAmount({required Object amount}) {
    return '$amount যোগ করুন';
  }

  @override
  String get noTarget => 'দৈনিক টার্গেট নেই';

  @override
  String percentOfTarget({required Object percent}) {
    return 'আজকের টার্গেটের $percent%';
  }

  @override
  String amountToGo({required Object amount}) {
    return 'আর $amount বাকি';
  }

  @override
  String get targetReached => 'টার্গেট পূরণ হয়েছে';

  @override
  String get timerOnlyTime =>
      'লাইভ টাইমার শুধু মিনিট বা ঘণ্টায় মাপা অভ্যাসের জন্য।';

  @override
  String get pause => 'থামান';

  @override
  String get start => 'শুরু করুন';

  @override
  String get resume => 'আবার শুরু করুন';

  @override
  String get addToLog => 'লগে যোগ করুন';

  @override
  String quickAddAmount({required Object amount}) {
    return 'ঝটপট $amount যোগ করুন';
  }

  @override
  String get target => 'টার্গেট';

  @override
  String fillToTarget({required Object amount}) {
    return 'টার্গেট পর্যন্ত পূরণ করুন, $amount';
  }

  @override
  String get clear => 'মুছুন';

  @override
  String get clearToZero => 'শূন্য করুন';

  @override
  String typeAmount({required Object unit}) {
    return 'পরিমাণ লিখুন: $unit';
  }

  @override
  String get noteOptional => 'নোট (ঐচ্ছিক)';

  @override
  String get timerAndMore => 'টাইমার ও আরও';

  @override
  String get options => 'অপশন';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'ধাপ $step / $total';
  }

  @override
  String get continueButton => 'এগিয়ে যান';

  @override
  String get saveChanges => 'পরিবর্তন সেভ করুন';

  @override
  String get createHabit => 'অভ্যাস তৈরি করুন';

  @override
  String get whatTracking => 'আপনি কী ট্র্যাক করবেন?';

  @override
  String get whatTrackingBody =>
      'কখন দিনটি সম্পন্ন ধরা হবে তা বেছে নিন। পরে এটি বদলাতে পারবেন।';

  @override
  String get typeTick => 'টিক';

  @override
  String get typeTickBody => 'দিনে একবার, হয়েছে কি হয়নি';

  @override
  String get typeMeasurable => 'পরিমাপযোগ্য';

  @override
  String get typeMeasurableBody =>
      'সংখ্যা লগ করুন: সময়, দূরত্ব, পৃষ্ঠা, কতবার';

  @override
  String get direction => 'অভ্যাসের ধরন';

  @override
  String get buildIt => 'গড়ব';

  @override
  String get quitIt => 'ছাড়ব';

  @override
  String get buildBody =>
      'একটি ভালো অভ্যাস। প্রতিটি সম্পন্ন দিন আপনার স্ট্রিক বাড়ায়।';

  @override
  String get quitBody =>
      'যে অভ্যাস আপনি ছাড়তে চান। বিরত থাকার প্রতিটি দিন স্ট্রিক বাড়ায়; আবার করে ফেললে স্ট্রিক শূন্য থেকে শুরু হয়।';

  @override
  String get makeItYours => 'নিজের মতো সাজান';

  @override
  String get makeItYoursBody => 'এমন নাম, আইকন ও আভা, যা এক নজরেই চোখে পড়ে।';

  @override
  String get nameHeader => 'নাম';

  @override
  String get nameHint => 'যেমন সকালের দৌড়';

  @override
  String get iconHeader => 'আইকন';

  @override
  String iconLabel({required Object icon}) {
    return '$icon আইকন';
  }

  @override
  String get glowHeader => 'আভা';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'লাইম',
      'Cyan': 'সায়ান',
      'Pink': 'গোলাপি',
      'Violet': 'বেগুনি',
      'Orange': 'কমলা',
      'Yellow': 'হলুদ',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => 'এটি কীভাবে মাপবেন?';

  @override
  String get howOften => 'কত ঘন ঘন?';

  @override
  String get unitHeader => 'একক';

  @override
  String get customUnit => 'নিজের একক';

  @override
  String get customUnitHint => 'যেমন চক্কর';

  @override
  String get custom => 'নিজের';

  @override
  String get dailyTargetHeader => 'দৈনিক টার্গেট (ঐচ্ছিক)';

  @override
  String get noTargetHint =>
      'খালি রাখলে যেকোনো লগ করা পরিমাণই সম্পন্ন ধরা হবে।';

  @override
  String get goalHeader => 'লক্ষ্য';

  @override
  String get everyDay => 'প্রতিদিন';

  @override
  String get weekly => 'সাপ্তাহিক';

  @override
  String get monthly => 'মাসিক';

  @override
  String get fewerDaysWeek => 'সপ্তাহে কম দিন';

  @override
  String get fewerDaysMonth => 'মাসে কম দিন';

  @override
  String get moreDaysWeek => 'সপ্তাহে বেশি দিন';

  @override
  String get moreDaysMonth => 'মাসে বেশি দিন';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'দিন প্রতি সপ্তাহে',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'দিন প্রতি মাসে',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'সপ্তাহে $count দিন টিক দিন। ছুটির দিনে স্ট্রিক ভাঙে না।',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'মাসে $count দিন টিক দিন। ছুটির দিনে স্ট্রিক ভাঙে না।',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'সপ্তাহে $count দিন টার্গেট পূরণ করুন। ছুটির দিনে স্ট্রিক ভাঙে না।',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'মাসে $count দিন টার্গেট পূরণ করুন। ছুটির দিনে স্ট্রিক ভাঙে না।',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => 'এটি কোথায় মানায়?';

  @override
  String get categoryHeader => 'ক্যাটাগরি';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'ফিটনেস',
      'Health': 'স্বাস্থ্য',
      'Nutrition': 'পুষ্টি',
      'Study': 'পড়াশোনা',
      'Work': 'কাজ',
      'Music': 'সংগীত',
      'Art': 'শিল্প',
      'Finances': 'টাকাপয়সা',
      'Social': 'সামাজিক',
      'Morning': 'সকাল',
      'Evening': 'সন্ধ্যা',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => 'নতুন ক্যাটাগরি';

  @override
  String get newCategoryHint => 'যেমন মনের শান্তি';

  @override
  String get remindMe => 'মনে করিয়ে দিন';

  @override
  String get remindMeBody => 'আপনার বেছে নেওয়া সময়ে একটি রিমাইন্ডার';

  @override
  String get reminder => 'রিমাইন্ডার';

  @override
  String reminderTime({required Object time}) {
    return 'রিমাইন্ডারের সময়, $time। বদলান';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'ফিটনেস',
      'Health': 'স্বাস্থ্য',
      'Mind': 'মন',
      'Learn': 'শেখা',
      'Work': 'কাজ',
      'Money': 'টাকা',
      'Food': 'খাবার',
      'Home': 'বাড়ি',
      'Social': 'সামাজিক',
      'Travel': 'ভ্রমণ',
      'Hobbies': 'শখ',
      'Quit': 'ছাড়া',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'দৌড়',
      'Gym': 'জিম',
      'Read': 'বই পড়া',
      'Water': 'পানি',
      'Music': 'সংগীত',
      'Sleep': 'ঘুম',
      'Heart': 'হৃদয়',
      'Energy': 'এনার্জি',
      'Focus': 'ফোকাস',
      'Fire': 'আগুন',
      'Quit': 'ছাড়া',
      'Money': 'টাকা',
      'Walk': 'হাঁটা',
      'Cycle': 'সাইকেল',
      'Swim': 'সাঁতার',
      'Yoga': 'যোগব্যায়াম',
      'Hike': 'হাইকিং',
      'Sports': 'খেলাধুলা',
      'Tennis': 'টেনিস',
      'Basketball': 'বাস্কেটবল',
      'Martialarts': 'মার্শাল আর্ট',
      'Stretch': 'স্ট্রেচিং',
      'Meds': 'ওষুধ',
      'Vitamins': 'ভিটামিন',
      'Weighin': 'ওজন মাপা',
      'Hygiene': 'পরিচ্ছন্নতা',
      'Sunlight': 'রোদ',
      'Checkup': 'চেকআপ',
      'Skincare': 'ত্বকের যত্ন',
      'Rest': 'বিশ্রাম',
      'Meditate': 'ধ্যান',
      'Journal': 'ডায়েরি',
      'Gratitude': 'কৃতজ্ঞতা',
      'Mood': 'মুড',
      'Breathe': 'শ্বাস',
      'Pray': 'প্রার্থনা',
      'Study': 'পড়াশোনা',
      'Language': 'ভাষা',
      'Code': 'কোডিং',
      'Podcast': 'পডকাস্ট',
      'Idea': 'আইডিয়া',
      'Science': 'বিজ্ঞান',
      'Write': 'লেখা',
      'Work': 'কাজ',
      'Tasks': 'টাস্ক',
      'Inbox': 'ইনবক্স',
      'Plan': 'প্ল্যান',
      'Timer': 'টাইমার',
      'Desk': 'ডেস্ক',
      'Goal': 'লক্ষ্য',
      'Save': 'সঞ্চয়',
      'Budget': 'বাজেট',
      'Invest': 'বিনিয়োগ',
      'Nospend': 'খরচ নয়',
      'Bills': 'বিল',
      'Eatwell': 'ভালো খাওয়া',
      'Cook': 'রান্না',
      'Veggies': 'সবজি',
      'Fruit': 'ফল',
      'Breakfast': 'নাশতা',
      'Coffee': 'কফি',
      'Tea': 'চা',
      'Mealprep': 'খাবারের প্রস্তুতি',
      'Clean': 'পরিষ্কার',
      'Laundry': 'কাপড় ধোয়া',
      'Dishes': 'থালাবাসন',
      'Makebed': 'বিছানা গোছানো',
      'Plants': 'গাছপালা',
      'Pet': 'পোষা প্রাণী',
      'Chores': 'ঘরের কাজ',
      'Recycle': 'রিসাইকেল',
      'Family': 'পরিবার',
      'Friends': 'বন্ধু',
      'Call': 'কল',
      'Message': 'মেসেজ',
      'Kids': 'বাচ্চারা',
      'Datenight': 'ডেট নাইট',
      'Gift': 'উপহার',
      'Volunteer': 'স্বেচ্ছাসেবা',
      'Travel': 'ভ্রমণ',
      'Drive': 'ড্রাইভিং',
      'Train': 'ট্রেন',
      'Commute': 'যাতায়াত',
      'Explore': 'ঘুরে দেখা',
      'Luggage': 'লাগেজ',
      'Map': 'ম্যাপ',
      'Beach': 'সমুদ্রসৈকত',
      'Outdoors': 'খোলা হাওয়া',
      'Camp': 'ক্যাম্পিং',
      'City': 'শহর',
      'Sail': 'পালতোলা নৌকা',
      'Art': 'শিল্প',
      'Photo': 'ছবি তোলা',
      'Games': 'গেম',
      'Piano': 'পিয়ানো',
      'Garden': 'বাগান করা',
      'Movies': 'সিনেমা',
      'Craft': 'হস্তশিল্প',
      'Dance': 'নাচ',
      'Sing': 'গান গাওয়া',
      'Puzzle': 'ধাঁধা',
      'Nosmoking': 'ধূমপান নয়',
      'Noalcohol': 'মদ নয়',
      'Lessphone': 'কম ফোন',
      'Nojunkfood': 'জাঙ্ক ফুড নয়',
      'Nosugar': 'চিনি নয়',
      'LessTV': 'কম টিভি',
      'Nosnooze': 'স্নুজ নয়',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => 'সেটিংস';

  @override
  String get lookHeader => 'চেহারা';

  @override
  String get theme => 'থিম';

  @override
  String get themeNeonDark => 'নিয়ন ডার্ক';

  @override
  String get glowColor => 'আভার রং';

  @override
  String get preferencesHeader => 'পছন্দ';

  @override
  String get language => 'ভাষা';

  @override
  String get languageSystem => 'ফোনের মতো';

  @override
  String get weekStartsOn => 'সপ্তাহ শুরু';

  @override
  String get reminders => 'রিমাইন্ডার';

  @override
  String get remindersOff => 'সব অভ্যাসের জন্য বন্ধ';

  @override
  String get remindersBlocked =>
      'নোটিফিকেশন ব্লক করা আছে। অনুমতি দিতে ট্যাপ করুন।';

  @override
  String get remindersInexact =>
      'এক ঘণ্টা পর্যন্ত দেরি হতে পারে। ঠিক সময়ে বাজাতে ট্যাপ করুন।';

  @override
  String get remindersOn => 'প্রতিটি অভ্যাসের সময়ে এই ফোনে বাজে';

  @override
  String get celebrations => 'উদযাপন';

  @override
  String get celebrationsBody => 'সব অভ্যাস সম্পন্ন হলে বাহবা';

  @override
  String get yourDataHeader => 'আপনার ডেটা';

  @override
  String get archivedHabits => 'আর্কাইভ করা অভ্যাস';

  @override
  String addCount({required int count}) {
    return '$countটি যোগ করুন';
  }

  @override
  String get eraseAll => 'সব অভ্যাস মুছুন';

  @override
  String get eraseAllTitle => 'সব অভ্যাস মুছবেন?';

  @override
  String get eraseAllBody =>
      'প্রতিটি অভ্যাস ও তার ইতিহাস এই ডিভাইস থেকে মুছে যাবে।';

  @override
  String get erase => 'মুছুন';

  @override
  String get archivedEmpty =>
      'আর্কাইভে কিছু নেই। ইতিহাস না হারিয়ে কোনো অভ্যাস থামিয়ে রাখতে তার অপশন থেকে আর্কাইভ করুন।';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit, আর্কাইভ করা। অপশন';
  }

  @override
  String get aboutHeader => 'অ্যাপ সম্পর্কে';

  @override
  String get version => 'ভার্সন';

  @override
  String get backupHeader => 'ব্যাকআপ';

  @override
  String get cloudBackup => 'ক্লাউড ব্যাকআপ';

  @override
  String get backupUnsupported => 'Android ও iPhone অ্যাপে পাওয়া যায়';

  @override
  String get connected => 'কানেক্টেড';

  @override
  String get backupOff => 'বন্ধ আছে। আপনার অভ্যাসগুলো এই ফোনেই থাকে।';

  @override
  String get connecting => 'কানেক্ট হচ্ছে…';

  @override
  String get connect => 'কানেক্ট করুন';

  @override
  String get disconnect => 'ডিসকানেক্ট করুন';

  @override
  String disconnectTitle({required Object provider}) {
    return '$provider ডিসকানেক্ট করবেন?';
  }

  @override
  String disconnectBody({required Object provider}) {
    return 'স্বয়ংক্রিয় ব্যাকআপ বন্ধ হয়ে যাবে। আপনার শেষ ব্যাকআপ $provider-এ থাকবে, তাই পরে ফিরিয়ে আনতে পারবেন।';
  }

  @override
  String get autoBackup => 'স্বয়ংক্রিয় ব্যাকআপ';

  @override
  String get autoBackupOff => 'শুধু “এখনই ব্যাকআপ নিন”-এ ট্যাপ করলে';

  @override
  String get autoBackupDaily =>
      'অ্যাপ খুললে, যদি শেষ ব্যাকআপ এক দিনের বেশি পুরোনো হয়';

  @override
  String get autoBackupWeekly =>
      'অ্যাপ খুললে, যদি শেষ ব্যাকআপ এক সপ্তাহের বেশি পুরোনো হয়';

  @override
  String get frequencyOff => 'বন্ধ';

  @override
  String get frequencyDaily => 'প্রতিদিন';

  @override
  String get frequencyWeekly => 'প্রতি সপ্তাহে';

  @override
  String get backUpNow => 'এখনই ব্যাকআপ নিন';

  @override
  String get backingUp => 'ব্যাকআপ হচ্ছে…';

  @override
  String get noBackupYet => 'এখনও কোনো ব্যাকআপ নেই';

  @override
  String lastBackup({required Object when}) {
    return 'শেষ ব্যাকআপ: $when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date, $time';
  }

  @override
  String get restoreFromBackup => 'ব্যাকআপ থেকে ফিরিয়ে আনুন';

  @override
  String get restoreFromBackupBody => 'এই ফোনের অভ্যাসগুলোর জায়গায় বসবে';

  @override
  String get restoreTitle => 'ব্যাকআপ ফিরিয়ে আনবেন?';

  @override
  String restoreBody({required Object when}) {
    return 'এই ফোনের সব অভ্যাস ও সেটিংসের জায়গায় এই ব্যাকআপটি বসবে: $when।';
  }

  @override
  String connectedTo({required Object provider}) {
    return '$provider-এ কানেক্ট হয়েছে।';
  }

  @override
  String get disconnectedNotice =>
      'ডিসকানেক্ট হয়েছে। আপনার ব্যাকআপ এখনও সেখানেই আছে।';

  @override
  String backedUpTo({required Object provider}) {
    return '$provider-এ ব্যাকআপ হয়েছে।';
  }

  @override
  String noBackupIn({required Object provider}) {
    return '$provider-এ এখনও কোনো ব্যাকআপ নেই।';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ব্যাকআপ থেকে $countটি অভ্যাস ফিরে এসেছে।',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed => 'ব্যাকআপে কিছু সমস্যা হয়েছে। আবার চেষ্টা করুন।';

  @override
  String get backupAccessDenied => 'Google Drive ব্যবহারের অনুমতি মেলেনি।';

  @override
  String get backupSignInCancelled => 'Google সাইন-ইন বাতিল হয়েছে।';

  @override
  String get backupSignInFailed => 'Google-এ সাইন ইন করা যায়নি।';

  @override
  String get backupSignInAgain =>
      'Google Drive-এর জন্য আবার সাইন ইন করতে হবে। “সেটিংস” খুলে “এখনই ব্যাকআপ নিন”-এ ট্যাপ করুন।';

  @override
  String get backupOffline =>
      'Google Drive-এ পৌঁছানো যায়নি। ইন্টারনেট সংযোগ দেখে আবার চেষ্টা করুন।';

  @override
  String get backupStorageFull => 'আপনার Google স্টোরেজ ভরে গেছে।';

  @override
  String get backupRefused =>
      'Google Drive অ্যাক্সেস দেয়নি। “সেটিংস”-এ গিয়ে ডিসকানেক্ট করে আবার কানেক্ট করুন।';

  @override
  String get backupServerProblem =>
      'Google Drive-এ সমস্যা হয়েছে। পরে আবার চেষ্টা করুন।';

  @override
  String get backupICloudOff =>
      'iCloud বন্ধ আছে। iPhone-এর সেটিংস অ্যাপে iCloud-এ সাইন ইন করুন এবং iCloud Drive চালু করুন।';

  @override
  String get backupICloudProblem =>
      'iCloud-এ সমস্যা হয়েছে। পরে আবার চেষ্টা করুন।';

  @override
  String get backupNotOurs => 'এটি Neon অ্যাপের ব্যাকআপ নয়।';

  @override
  String get backupNewerVersion =>
      'এই ব্যাকআপ অ্যাপের আরও নতুন ভার্সনে তৈরি। ফিরিয়ে আনতে অ্যাপটি আপডেট করুন।';

  @override
  String get backupDamaged => 'ব্যাকআপ ফাইলটি নষ্ট হয়ে গেছে।';

  @override
  String get ringOnTimeTitle => 'ঠিক সময়ে বাজবে?';

  @override
  String get ringOnTimeBody =>
      'আপনার বেছে নেওয়া ঠিক মিনিটে বাজতে হলে Android-এ Neon-কে অ্যালার্ম ও রিমাইন্ডারের অনুমতি দিতে হবে। তা না হলে রিমাইন্ডার এক ঘণ্টা পর্যন্ত দেরিতে আসতে পারে।';

  @override
  String get notNow => 'এখন নয়';

  @override
  String get allow => 'অনুমতি দিন';

  @override
  String get channelName => 'অভ্যাসের রিমাইন্ডার';

  @override
  String get channelDescription =>
      'প্রতিটি অভ্যাসের জন্য আপনার ঠিক করা সময়ে একটি রিমাইন্ডার';

  @override
  String get reminderQuit => 'সংকল্পে অটল থাকুন। আজকের চেক-ইন করুন।';

  @override
  String reminderAmount({required Object amount}) {
    return '$amount: সময় হয়েছে। লগ করতে ট্যাপ করুন।';
  }

  @override
  String get reminderCheckIn =>
      'চেক-ইনের সময় হয়েছে। আপনার স্ট্রিক চালু রাখুন।';

  @override
  String get updateTapToCheck => 'আপডেট আছে কি না দেখতে ট্যাপ করুন';

  @override
  String get updateChecking => 'আপডেট খোঁজা হচ্ছে…';

  @override
  String get updateLatest => 'আপনার কাছে সর্বশেষ ভার্সন আছে';

  @override
  String get updateAvailable => 'আপডেট এসেছে। আপডেট করতে ট্যাপ করুন।';

  @override
  String updateVersionOut({required Object version}) {
    return 'ভার্সন $version এসেছে। আপডেট করতে ট্যাপ করুন।';
  }

  @override
  String get updateDownloading => 'আপডেট ডাউনলোড হচ্ছে…';

  @override
  String get updateDownloaded =>
      'আপডেট ডাউনলোড হয়েছে। রিস্টার্ট করতে ট্যাপ করুন।';

  @override
  String get updateFailed => 'আপডেট শেষ হয়নি। আবার চেষ্টা করতে ট্যাপ করুন।';

  @override
  String get updateFailedSnack =>
      'আপডেট শেষ হয়নি। “সেটিংস” থেকে আবার চেষ্টা করতে পারেন।';

  @override
  String get updateReadyTitle => 'আপডেট তৈরি';

  @override
  String get updateReadyBody =>
      'Neon-এর নতুন ভার্সন ডাউনলোড হয়েছে। ইনস্টল শেষ করতে রিস্টার্ট করুন। আপনার অভ্যাসগুলো যেমন আছে তেমনই থাকবে।';

  @override
  String get restartNow => 'এখনই রিস্টার্ট করুন';

  @override
  String get updateNeededTitle => 'আপডেট প্রয়োজন';

  @override
  String get updateNeededBody =>
      'Neon-এর এই ভার্সনে একটি জরুরি সংশোধন দরকার। অভ্যাস ট্র্যাক করা চালিয়ে যেতে আপডেট করুন। আপনার অভ্যাসগুলো যেমন আছে তেমনই থাকবে।';

  @override
  String get update => 'আপডেট করুন';

  @override
  String get newVersionTitle => 'নতুন ভার্সন এসেছে';

  @override
  String get newVersionBody =>
      'Neon-এর নতুন ভার্সন এসেছে, নানা সংশোধন ও উন্নতিসহ। এখনই আপডেট করুন, অথবা চালিয়ে যান ও পরে আপডেট করুন।';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'Neon $version এসেছে, নানা সংশোধন ও উন্নতিসহ। এখনই আপডেট করুন, অথবা চালিয়ে যান ও পরে আপডেট করুন।';
  }

  @override
  String get later => 'পরে';
}
