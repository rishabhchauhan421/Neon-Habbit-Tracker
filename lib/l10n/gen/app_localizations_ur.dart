// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get navToday => 'آج';

  @override
  String get navWeek => 'ہفتہ';

  @override
  String get navInsights => 'جائزہ';

  @override
  String get navSettings => 'سیٹنگز';

  @override
  String get addHabit => 'عادت شامل کریں';

  @override
  String get undo => 'واپس لیں';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get save => 'محفوظ کریں';

  @override
  String get add => 'شامل کریں';

  @override
  String get back => 'واپس';

  @override
  String get close => 'بند کریں';

  @override
  String get today => 'آج';

  @override
  String get yesterday => 'گزشتہ کل';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ہفتے',
      one: '$count ہفتہ',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مہینے',
      one: '$count مہینہ',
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
      'hr': 'گھنٹے',
      'min': 'منٹ',
      'km': 'کلومیٹر',
      'mi': 'میل',
      'pages': 'پیج',
      'glasses': 'گلاس',
      'reps': 'بار',
      'kcal': 'کیلوری',
      'words': 'لفظ',
      'steps': 'قدم',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · ترمیم جاری';
  }

  @override
  String get backToToday => 'آج پر واپس جائیں';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سب سے لمبی جاری اسٹریک، $count دن',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => 'آج کی پیش رفت کا دائرہ';

  @override
  String doneOfTotal({required int done, required int total}) {
    return '$total میں سے $done مکمل';
  }

  @override
  String get onlyMonthlyHint =>
      'ماہانہ ہدف نیچے، مہینے کے حساب میں گنے جاتے ہیں۔';

  @override
  String get addHabitHint => 'شروع کرنے کے لیے ایک عادت شامل کریں۔';

  @override
  String get allDone => 'سب مکمل! آج آپ کی ہر اسٹریک محفوظ ہے۔';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اسٹریک جاری رکھنے کے لیے $count عادتیں باقی ہیں۔',
      one: 'اسٹریک جاری رکھنے کے لیے $count عادت باقی ہے۔',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'سب';

  @override
  String get filterQuitting => 'چھوڑنی ہیں';

  @override
  String thisMonthHeader({required Object month}) {
    return 'اس مہینے · $month';
  }

  @override
  String get monthlyNotToday => 'ماہانہ ہدف آج کی پیش رفت میں نہیں گنے جاتے۔';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return 'اس ہفتے $goal میں سے $done';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return 'اس مہینے $goal میں سے $done';
  }

  @override
  String get quittingStart => 'چھوڑنی ہے · آج سے شروع کریں';

  @override
  String quittingDay({required int count}) {
    return 'چھوڑنی ہے · $count دن سے پرہیز';
  }

  @override
  String get startStreak => 'آج اسٹریک شروع کریں';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن کی اسٹریک',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '$habit: $month کا ہدف مکمل';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return '$habit میں $amount شامل کریں';
  }

  @override
  String markHabitDone({required Object habit}) {
    return '$habit: مکمل کا نشان لگائیں';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return '$habit: نامکمل کا نشان لگائیں';
  }

  @override
  String get openInsights => 'جائزہ کھولیں';

  @override
  String get logAmount => 'مقدار درج کریں';

  @override
  String get habitOptions => 'عادت کے اختیارات';

  @override
  String doneHeader({required int count}) {
    return 'مکمل · $count';
  }

  @override
  String get hide => 'چھپائیں';

  @override
  String get show => 'دکھائیں';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return '$month کا ہدف مکمل · اندراج: $date';
  }

  @override
  String monthMetaDays({
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$month کا ہدف مکمل · $goal میں سے $done دن';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '$habit: $month کا ہدف مکمل۔ اندراج: $date۔';
  }

  @override
  String monthDoneDays({
    required Object habit,
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$habit: $month کا ہدف مکمل۔ $goal میں سے $done دن درج۔';
  }

  @override
  String showDate({required Object date}) {
    return '$date دکھائیں';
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
    return '$habit: $date کے لیے $amount';
  }

  @override
  String cleanLogged({required Object habit}) {
    return '$habit: پرہیز کا دن درج ہو گیا';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit: $date کے لیے پرہیز کا دن درج ہو گیا';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit: پرہیز کا دن ہٹا دیا گیا';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit: $date سے پرہیز کا دن ہٹا دیا گیا';
  }

  @override
  String markedDone({required Object habit}) {
    return '$habit: مکمل کا نشان لگ گیا';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '$habit: $date کے لیے مکمل کا نشان لگ گیا';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '$habit: نامکمل کا نشان لگ گیا';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '$habit: $date کے لیے نامکمل کا نشان لگ گیا';
  }

  @override
  String get noHabits => 'ابھی کوئی عادت نہیں';

  @override
  String get noHabitsBody =>
      'اچھی عادت بنائیں یا بری عادت چھوڑیں۔ ٹک کریں یا تعداد درج کریں، اور اسٹریک جاری رکھیں۔';

  @override
  String get createAHabit => 'عادت بنائیں';

  @override
  String get loadSamples => 'نمونے کی عادتیں شامل کریں';

  @override
  String get days => 'دن';

  @override
  String get thisWeek => 'اس ہفتے';

  @override
  String get lastWeek => 'پچھلے ہفتے';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ہفتے پہلے',
      one: '$count ہفتہ پہلے',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => 'پچھلا ہفتہ';

  @override
  String get nextWeek => 'اگلا ہفتہ';

  @override
  String get weekScoreSoFar => 'ہفتے کا اب تک کا اسکور';

  @override
  String get weekScore => 'ہفتے کا اسکور';

  @override
  String checkInsHit({required int hits, required int total}) {
    return '$total میں سے $hits چیک اِن مکمل';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن باقی',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty =>
      'آپ کی عادتیں یہاں نظر آئیں گی، ہر عادت ایک قطار میں۔';

  @override
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  }) {
    return '$month میں $goal میں سے $done';
  }

  @override
  String doneOfWeeklyGoal({required int done, required int goal}) {
    return '$goal میں سے $done · ہفتہ وار ہدف';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '7 میں سے $done دن';
  }

  @override
  String get legendDone => 'مکمل';

  @override
  String get legendPartial => 'جزوی';

  @override
  String get legendMissed => 'چھوٹ گیا';

  @override
  String get legendUpcoming => 'آنے والا';

  @override
  String get legendMonthDone => 'مہینہ مکمل';

  @override
  String get stateDone => 'مکمل';

  @override
  String get stateNotDone => 'مکمل نہیں';

  @override
  String get statePartlyDone => 'جزوی مکمل';

  @override
  String get stateUpcoming => 'آنے والا';

  @override
  String stateDoneForMonth({required Object month}) {
    return '$month کا ہدف مکمل';
  }

  @override
  String get stateHasNote => 'نوٹ موجود ہے';

  @override
  String get tapToClear => 'ہٹانے کے لیے ٹیپ کریں';

  @override
  String get tapToLog => 'درج کرنے کے لیے ٹیپ کریں';

  @override
  String get insightsHeader => 'جائزہ';

  @override
  String get insightsEmpty => 'ابھی دکھانے کو کچھ نہیں';

  @override
  String get insightsEmptyBody =>
      'عادت ٹریک کرنا شروع کرتے ہی اسٹریک، رجحان اور آپ کے بہترین دن یہاں نظر آئیں گے۔';

  @override
  String get openTimeline => 'ٹائم لائن کھولیں';

  @override
  String get streakUnitDay => 'دن کی\nاسٹریک';

  @override
  String get streakUnitWeek => 'ہفتے کی\nاسٹریک';

  @override
  String get streakUnitMonth => 'مہینے کی\nاسٹریک';

  @override
  String get bestStreak => 'بہترین اسٹریک';

  @override
  String get runningSince => 'کب سے جاری';

  @override
  String get completion => 'تکمیل';

  @override
  String get thisMonth => 'اس مہینے';

  @override
  String get allTime => 'اب تک';

  @override
  String get completionTrend => 'تکمیل کا رجحان';

  @override
  String rangeDays({required int count}) {
    return '$count دن';
  }

  @override
  String trendLabel({required int count}) {
    return 'پچھلے $count دنوں میں تکمیل کا رجحان';
  }

  @override
  String get last20Weeks => 'پچھلے 20 ہفتے';

  @override
  String get tapDayToEdit => 'ترمیم کے لیے دن پر ٹیپ کریں';

  @override
  String get heatmapLabel => 'پچھلے 20 ہفتوں کی تکمیل کا ہیٹ میپ';

  @override
  String get bestDays => 'بہترین دن';

  @override
  String bestDayWins({required Object weekday}) {
    return '$weekday سب سے آگے';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday، $percent فیصد';
  }

  @override
  String get streakHistory => 'اسٹریک کی ہسٹری';

  @override
  String get noStreaks =>
      'ابھی کوئی اسٹریک نہیں۔ شروع کرنے کے لیے ایک دن ہی کافی ہے۔';

  @override
  String sinceToday({required Object date}) {
    return '$date – آج';
  }

  @override
  String shortDays({required int count}) {
    return '$count دن';
  }

  @override
  String shortWeeks({required int count}) {
    return '$count ہفتے';
  }

  @override
  String shortMonths({required int count}) {
    return '$count ماہ';
  }

  @override
  String get timeline => 'ٹائم لائن';

  @override
  String get logValue => 'مقدار درج کریں';

  @override
  String get editHabit => 'عادت میں ترمیم';

  @override
  String get restore => 'بحال کریں';

  @override
  String get archive => 'آرکائیو کریں';

  @override
  String get delete => 'حذف کریں';

  @override
  String deleteTitle({required Object habit}) {
    return '$habit کو حذف کریں؟';
  }

  @override
  String get deleteBody =>
      'اس کی پوری ہسٹری بھی چلی جائے گی۔ آرکائیو کرنے سے ہسٹری محفوظ رہتی ہے۔';

  @override
  String get timelineHeader => 'ٹائم لائن';

  @override
  String noteFor({required Object date}) {
    return '$date کا نوٹ';
  }

  @override
  String editNoteFor({required Object date}) {
    return '$date کے نوٹ میں ترمیم کریں';
  }

  @override
  String get howDidItGo => 'کیسا رہا؟';

  @override
  String get markDone => 'مکمل کا نشان لگائیں';

  @override
  String get markNotDone => 'نامکمل کا نشان لگائیں';

  @override
  String get editNote => 'نوٹ میں ترمیم';

  @override
  String get addNote => 'نوٹ شامل کریں';

  @override
  String get removeNote => 'نوٹ ہٹائیں';

  @override
  String get habitNotFound => 'عادت نہیں ملی';

  @override
  String get showEarlier => 'پچھلے مہینے دکھائیں';

  @override
  String get addNoteToday => 'آج کا نوٹ شامل کریں';

  @override
  String get note => 'نوٹ';

  @override
  String noteLabel({required Object note}) {
    return 'نوٹ: $note';
  }

  @override
  String get streak => 'اسٹریک';

  @override
  String get daysDone => 'مکمل دن';

  @override
  String get timelineHint =>
      'دن پر ٹیپ کر کے مکمل کا نشان لگائیں یا واپس لیں۔ نوٹ کے لیے دیر تک دبائیں۔';

  @override
  String get timelineHintValues =>
      'دن پر ٹیپ کر کے مکمل کا نشان لگائیں یا واپس لیں۔ نوٹ اور مقدار کے لیے دیر تک دبائیں۔';

  @override
  String monthDoneCount({required int count}) {
    return '$count مکمل';
  }

  @override
  String get habitStarted => 'عادت شروع ہوئی';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن کی اسٹریک!',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ہفتوں کی اسٹریک!',
      one: '$count ہفتے کی اسٹریک!',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مہینوں کی اسٹریک!',
      one: '$count مہینے کی اسٹریک!',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone اسی طرح جاری رکھیں۔';
  }

  @override
  String targetLine({required Object amount}) {
    return 'ٹارگٹ $amount';
  }

  @override
  String get enterValue => 'مقدار لکھیں';

  @override
  String get liveTimer => 'لائیو ٹائمر';

  @override
  String get quickAdd => 'جھٹ پٹ شامل کریں';

  @override
  String get hitTarget => 'ٹارگٹ پورا کریں';

  @override
  String get noteHeader => 'نوٹ';

  @override
  String get noteHint => 'کیسا رہا؟ (اختیاری)';

  @override
  String get monthlyGoal => 'ماہانہ ہدف';

  @override
  String get weeklyGoal => 'ہفتہ وار ہدف';

  @override
  String get currentStreak => 'موجودہ اسٹریک';

  @override
  String doneOfDays({required int done, required int goal}) {
    return '$goal میں سے $done دن';
  }

  @override
  String saveAmount({required Object amount}) {
    return '$amount محفوظ کریں';
  }

  @override
  String subtractAmount({required Object amount}) {
    return '$amount کم کریں';
  }

  @override
  String addAmount({required Object amount}) {
    return '$amount شامل کریں';
  }

  @override
  String get noTarget => 'روزانہ کا ٹارگٹ نہیں';

  @override
  String percentOfTarget({required Object percent}) {
    return 'آج کے ٹارگٹ کا $percent%';
  }

  @override
  String amountToGo({required Object amount}) {
    return '$amount باقی';
  }

  @override
  String get targetReached => 'ٹارگٹ پورا ہو گیا';

  @override
  String get timerOnlyTime =>
      'لائیو ٹائمر صرف ان عادتوں کے لیے ہے جو منٹ یا گھنٹوں میں ناپی جاتی ہیں۔';

  @override
  String get pause => 'روکیں';

  @override
  String get start => 'شروع کریں';

  @override
  String get resume => 'دوبارہ شروع کریں';

  @override
  String get addToLog => 'درج کریں';

  @override
  String quickAddAmount({required Object amount}) {
    return 'جھٹ پٹ $amount شامل کریں';
  }

  @override
  String get target => 'ٹارگٹ';

  @override
  String fillToTarget({required Object amount}) {
    return 'ٹارگٹ تک بھریں، $amount';
  }

  @override
  String get clear => 'ہٹائیں';

  @override
  String get clearToZero => 'صفر کریں';

  @override
  String typeAmount({required Object unit}) {
    return 'مقدار لکھیں: $unit';
  }

  @override
  String get noteOptional => 'نوٹ (اختیاری)';

  @override
  String get timerAndMore => 'ٹائمر اور مزید';

  @override
  String get options => 'اختیارات';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'مرحلہ $step / $total';
  }

  @override
  String get continueButton => 'آگے بڑھیں';

  @override
  String get saveChanges => 'تبدیلیاں محفوظ کریں';

  @override
  String get createHabit => 'عادت بنائیں';

  @override
  String get whatTracking => 'آپ کیا ٹریک کریں گے؟';

  @override
  String get whatTrackingBody =>
      'چنیں کہ دن کب مکمل مانا جائے۔ اسے بعد میں بدلا جا سکتا ہے۔';

  @override
  String get typeTick => 'ٹک';

  @override
  String get typeTickBody => 'دن میں ایک بار، ہوا یا نہیں';

  @override
  String get typeMeasurable => 'قابلِ پیمائش';

  @override
  String get typeMeasurableBody => 'تعداد درج کریں: وقت، فاصلہ، پیج، کتنی بار';

  @override
  String get direction => 'عادت کی قسم';

  @override
  String get buildIt => 'اپنانی ہے';

  @override
  String get quitIt => 'چھوڑنی ہے';

  @override
  String get buildBody => 'ایک اچھی عادت۔ ہر مکمل دن آپ کی اسٹریک بڑھاتا ہے۔';

  @override
  String get quitBody =>
      'وہ عادت جسے آپ چھوڑنا چاہیں۔ پرہیز کا ہر دن اسٹریک بڑھاتا ہے؛ چوک جانے پر اسٹریک پھر صفر سے شروع ہوتی ہے۔';

  @override
  String get makeItYours => 'اسے اپنا بنائیں';

  @override
  String get makeItYoursBody =>
      'ایسا نام، آئیکن اور چمک جو ایک نظر میں پہچانی جائے۔';

  @override
  String get nameHeader => 'نام';

  @override
  String get nameHint => 'مثلاً صبح کی دوڑ';

  @override
  String get iconHeader => 'آئیکن';

  @override
  String iconLabel({required Object icon}) {
    return '$icon آئیکن';
  }

  @override
  String get glowHeader => 'چمک';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'لائم',
      'Cyan': 'فیروزی',
      'Pink': 'گلابی',
      'Violet': 'بنفشی',
      'Orange': 'نارنجی',
      'Yellow': 'پیلا',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => 'اسے کیسے ناپیں گے؟';

  @override
  String get howOften => 'کتنی بار؟';

  @override
  String get unitHeader => 'اکائی';

  @override
  String get customUnit => 'اپنی اکائی';

  @override
  String get customUnitHint => 'مثلاً چکر';

  @override
  String get custom => 'اپنی';

  @override
  String get dailyTargetHeader => 'روزانہ کا ٹارگٹ (اختیاری)';

  @override
  String get noTargetHint =>
      'خالی چھوڑیں تو کوئی بھی درج مقدار مکمل مانی جائے گی۔';

  @override
  String get goalHeader => 'ہدف';

  @override
  String get everyDay => 'ہر دن';

  @override
  String get weekly => 'ہفتہ وار';

  @override
  String get monthly => 'ماہانہ';

  @override
  String get fewerDaysWeek => 'ہفتے میں کم دن';

  @override
  String get fewerDaysMonth => 'مہینے میں کم دن';

  @override
  String get moreDaysWeek => 'ہفتے میں زیادہ دن';

  @override
  String get moreDaysMonth => 'مہینے میں زیادہ دن';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'دن فی ہفتہ',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'دن فی مہینہ',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ہفتے میں $count دن ٹک کریں۔ چھٹی کے دنوں سے اسٹریک نہیں ٹوٹتی۔',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مہینے میں $count دن ٹک کریں۔ چھٹی کے دنوں سے اسٹریک نہیں ٹوٹتی۔',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ہفتے میں $count دن ٹارگٹ پورا کریں۔ چھٹی کے دنوں سے اسٹریک نہیں ٹوٹتی۔',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'مہینے میں $count دن ٹارگٹ پورا کریں۔ چھٹی کے دنوں سے اسٹریک نہیں ٹوٹتی۔',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => 'یہ کہاں فٹ ہوتی ہے؟';

  @override
  String get categoryHeader => 'کیٹیگری';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'فٹنس',
      'Health': 'صحت',
      'Nutrition': 'غذائیت',
      'Study': 'پڑھائی',
      'Work': 'کام',
      'Music': 'موسیقی',
      'Art': 'آرٹ',
      'Finances': 'پیسے',
      'Social': 'میل جول',
      'Morning': 'صبح',
      'Evening': 'شام',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => 'نئی کیٹیگری';

  @override
  String get newCategoryHint => 'مثلاً ذہنی سکون';

  @override
  String get remindMe => 'مجھے یاد دلائیں';

  @override
  String get remindMeBody => 'آپ کے چنے ہوئے وقت پر یاد دہانی';

  @override
  String get reminder => 'یاد دہانی';

  @override
  String reminderTime({required Object time}) {
    return 'یاد دہانی کا وقت، $time۔ بدلیں';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'فٹنس',
      'Health': 'صحت',
      'Mind': 'ذہن',
      'Learn': 'سیکھنا',
      'Work': 'کام',
      'Money': 'پیسے',
      'Food': 'کھانا',
      'Home': 'گھر',
      'Social': 'میل جول',
      'Travel': 'سفر',
      'Hobbies': 'مشغلے',
      'Quit': 'چھوڑنا',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'دوڑ',
      'Gym': 'جم',
      'Read': 'مطالعہ',
      'Water': 'پانی',
      'Music': 'موسیقی',
      'Sleep': 'نیند',
      'Heart': 'دل',
      'Energy': 'توانائی',
      'Focus': 'فوکس',
      'Fire': 'آگ',
      'Quit': 'چھوڑنا',
      'Money': 'پیسے',
      'Walk': 'چہل قدمی',
      'Cycle': 'سائیکل',
      'Swim': 'تیراکی',
      'Yoga': 'یوگا',
      'Hike': 'ہائیکنگ',
      'Sports': 'کھیل',
      'Tennis': 'ٹینس',
      'Basketball': 'باسکٹ بال',
      'Martialarts': 'مارشل آرٹس',
      'Stretch': 'اسٹریچنگ',
      'Meds': 'دوائیں',
      'Vitamins': 'وٹامن',
      'Weighin': 'وزن چیک',
      'Hygiene': 'صفائی ستھرائی',
      'Sunlight': 'دھوپ',
      'Checkup': 'چیک اپ',
      'Skincare': 'جلد کی دیکھ بھال',
      'Rest': 'آرام',
      'Meditate': 'مراقبہ',
      'Journal': 'ڈائری',
      'Gratitude': 'شکرگزاری',
      'Mood': 'موڈ',
      'Breathe': 'سانس',
      'Pray': 'عبادت',
      'Study': 'پڑھائی',
      'Language': 'زبان',
      'Code': 'کوڈنگ',
      'Podcast': 'پوڈکاسٹ',
      'Idea': 'آئیڈیا',
      'Science': 'سائنس',
      'Write': 'لکھنا',
      'Work': 'کام',
      'Tasks': 'ٹاسک',
      'Inbox': 'ان باکس',
      'Plan': 'پلان',
      'Timer': 'ٹائمر',
      'Desk': 'ڈیسک',
      'Goal': 'ہدف',
      'Save': 'بچت',
      'Budget': 'بجٹ',
      'Invest': 'سرمایہ کاری',
      'Nospend': 'بغیر خرچ',
      'Bills': 'بل',
      'Eatwell': 'اچھی غذا',
      'Cook': 'کھانا پکانا',
      'Veggies': 'سبزیاں',
      'Fruit': 'پھل',
      'Breakfast': 'ناشتہ',
      'Coffee': 'کافی',
      'Tea': 'چائے',
      'Mealprep': 'کھانے کی تیاری',
      'Clean': 'صفائی',
      'Laundry': 'کپڑے دھونا',
      'Dishes': 'برتن',
      'Makebed': 'بستر ٹھیک کرنا',
      'Plants': 'پودے',
      'Pet': 'پالتو جانور',
      'Chores': 'گھر کے کام',
      'Recycle': 'ری سائیکل',
      'Family': 'خاندان',
      'Friends': 'دوست',
      'Call': 'کال',
      'Message': 'میسج',
      'Kids': 'بچے',
      'Datenight': 'ڈیٹ نائٹ',
      'Gift': 'تحفہ',
      'Volunteer': 'رضاکاری',
      'Travel': 'سفر',
      'Drive': 'ڈرائیونگ',
      'Train': 'ٹرین',
      'Commute': 'آنا جانا',
      'Explore': 'گھومنا پھرنا',
      'Luggage': 'سامان',
      'Map': 'نقشہ',
      'Beach': 'ساحل',
      'Outdoors': 'کھلی فضا',
      'Camp': 'کیمپنگ',
      'City': 'شہر',
      'Sail': 'کشتی رانی',
      'Art': 'آرٹ',
      'Photo': 'فوٹو',
      'Games': 'گیمز',
      'Piano': 'پیانو',
      'Garden': 'باغبانی',
      'Movies': 'فلمیں',
      'Craft': 'دستکاری',
      'Dance': 'ڈانس',
      'Sing': 'گانا',
      'Puzzle': 'پہیلی',
      'Nosmoking': 'سگریٹ نہیں',
      'Noalcohol': 'شراب نہیں',
      'Lessphone': 'کم فون',
      'Nojunkfood': 'جنک فوڈ نہیں',
      'Nosugar': 'چینی نہیں',
      'LessTV': 'کم ٹی وی',
      'Nosnooze': 'اسنوز نہیں',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => 'سیٹنگز';

  @override
  String get lookHeader => 'انداز';

  @override
  String get theme => 'تھیم';

  @override
  String get themeNeonDark => 'نیون ڈارک';

  @override
  String get glowColor => 'چمک کا رنگ';

  @override
  String get preferencesHeader => 'ترجیحات';

  @override
  String get language => 'زبان';

  @override
  String get languageSystem => 'فون والی';

  @override
  String get weekStartsOn => 'ہفتے کا آغاز';

  @override
  String get reminders => 'یاد دہانیاں';

  @override
  String get remindersOff => 'سب عادتوں کے لیے بند';

  @override
  String get remindersBlocked =>
      'نوٹیفکیشن بلاک ہیں۔ اجازت دینے کے لیے ٹیپ کریں۔';

  @override
  String get remindersInexact =>
      'ایک گھنٹے تک دیر ہو سکتی ہے۔ وقت پر بجانے کے لیے ٹیپ کریں۔';

  @override
  String get remindersOn => 'ہر عادت کے وقت پر اس فون پر بجتی ہیں';

  @override
  String get celebrations => 'جشن';

  @override
  String get celebrationsBody => 'سب عادتیں مکمل ہونے پر شاباش';

  @override
  String get yourDataHeader => 'آپ کا ڈیٹا';

  @override
  String get archivedHabits => 'آرکائیو کی گئی عادتیں';

  @override
  String addCount({required int count}) {
    return '$count شامل کریں';
  }

  @override
  String get eraseAll => 'سب عادتیں مٹائیں';

  @override
  String get eraseAllTitle => 'سب عادتیں مٹائیں؟';

  @override
  String get eraseAllBody =>
      'ہر عادت اور اس کی ہسٹری اس ڈیوائس سے حذف ہو جائے گی۔';

  @override
  String get erase => 'مٹائیں';

  @override
  String get archivedEmpty =>
      'آرکائیو میں کچھ نہیں۔ ہسٹری کھوئے بغیر کسی عادت کو روکنے کے لیے اسے اس کے اختیارات سے آرکائیو کریں۔';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit، آرکائیو شدہ۔ اختیارات';
  }

  @override
  String get aboutHeader => 'ایپ کے بارے میں';

  @override
  String get version => 'ورژن';

  @override
  String get backupHeader => 'بیک اپ';

  @override
  String get cloudBackup => 'کلاؤڈ بیک اپ';

  @override
  String get backupUnsupported => 'Android اور iPhone ایپ میں دستیاب';

  @override
  String get connected => 'کنیکٹڈ';

  @override
  String get backupOff => 'بند ہے۔ آپ کی عادتیں اسی فون میں رہتی ہیں۔';

  @override
  String get connecting => 'کنیکٹ ہو رہا ہے…';

  @override
  String get connect => 'کنیکٹ کریں';

  @override
  String get disconnect => 'ڈس کنیکٹ کریں';

  @override
  String disconnectTitle({required Object provider}) {
    return '$provider کو ڈس کنیکٹ کریں؟';
  }

  @override
  String disconnectBody({required Object provider}) {
    return 'خودکار بیک اپ رک جائیں گے۔ آپ کا آخری بیک اپ $provider میں رہے گا، تاکہ اسے بعد میں بحال کیا جا سکے۔';
  }

  @override
  String get autoBackup => 'خودکار بیک اپ';

  @override
  String get autoBackupOff => 'صرف ”ابھی بیک اپ لیں“ پر ٹیپ کرنے سے';

  @override
  String get autoBackupDaily =>
      'ایپ کھولنے پر، اگر آخری بیک اپ ایک دن سے پرانا ہو';

  @override
  String get autoBackupWeekly =>
      'ایپ کھولنے پر، اگر آخری بیک اپ ایک ہفتے سے پرانا ہو';

  @override
  String get frequencyOff => 'بند';

  @override
  String get frequencyDaily => 'روزانہ';

  @override
  String get frequencyWeekly => 'ہفتہ وار';

  @override
  String get backUpNow => 'ابھی بیک اپ لیں';

  @override
  String get backingUp => 'بیک اپ ہو رہا ہے…';

  @override
  String get noBackupYet => 'ابھی کوئی بیک اپ نہیں';

  @override
  String lastBackup({required Object when}) {
    return 'آخری بیک اپ: $when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date، $time';
  }

  @override
  String get restoreFromBackup => 'بیک اپ سے بحال کریں';

  @override
  String get restoreFromBackupBody => 'اس فون کی عادتوں کی جگہ لے لیتا ہے';

  @override
  String get restoreTitle => 'بیک اپ بحال کریں؟';

  @override
  String restoreBody({required Object when}) {
    return 'اس فون کی ہر عادت اور سیٹنگ کی جگہ یہ بیک اپ آ جائے گا: $when۔';
  }

  @override
  String connectedTo({required Object provider}) {
    return '$provider سے کنیکٹ ہو گیا۔';
  }

  @override
  String get disconnectedNotice =>
      'ڈس کنیکٹ ہو گیا۔ آپ کا بیک اپ اب بھی وہیں ہے۔';

  @override
  String backedUpTo({required Object provider}) {
    return '$provider میں بیک اپ ہو گیا۔';
  }

  @override
  String noBackupIn({required Object provider}) {
    return '$provider میں ابھی کوئی بیک اپ نہیں ہے۔';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بیک اپ سے $count عادتیں بحال ہو گئیں۔',
      one: 'بیک اپ سے $count عادت بحال ہو گئی۔',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed => 'بیک اپ میں کچھ گڑبڑ ہوئی۔ دوبارہ کوشش کریں۔';

  @override
  String get backupAccessDenied => 'Google Drive تک رسائی کی اجازت نہیں ملی۔';

  @override
  String get backupSignInCancelled => 'Google سائن اِن منسوخ ہو گیا۔';

  @override
  String get backupSignInFailed => 'Google میں سائن اِن نہیں ہو سکا۔';

  @override
  String get backupSignInAgain =>
      'Google Drive کے لیے دوبارہ سائن اِن کرنا ہو گا۔ ”سیٹنگز“ کھولیں اور ”ابھی بیک اپ لیں“ پر ٹیپ کریں۔';

  @override
  String get backupOffline =>
      'Google Drive سے رابطہ نہیں ہو سکا۔ اپنا انٹرنیٹ کنکشن دیکھیں اور دوبارہ کوشش کریں۔';

  @override
  String get backupStorageFull => 'آپ کی Google اسٹوریج بھر گئی ہے۔';

  @override
  String get backupRefused =>
      'Google Drive نے رسائی نہیں دی۔ ”سیٹنگز“ میں ڈس کنیکٹ کر کے دوبارہ کنیکٹ کریں۔';

  @override
  String get backupServerProblem =>
      'Google Drive میں مسئلہ آیا۔ بعد میں دوبارہ کوشش کریں۔';

  @override
  String get backupICloudOff =>
      'iCloud بند ہے۔ iPhone کی سیٹنگز ایپ میں iCloud میں سائن اِن کریں اور iCloud Drive آن کریں۔';

  @override
  String get backupICloudProblem =>
      'iCloud میں مسئلہ آیا۔ بعد میں دوبارہ کوشش کریں۔';

  @override
  String get backupNotOurs => 'یہ Neon ایپ کا بیک اپ نہیں ہے۔';

  @override
  String get backupNewerVersion =>
      'یہ بیک اپ ایپ کے نئے ورژن سے بنا ہے۔ اسے بحال کرنے کے لیے ایپ اپ ڈیٹ کریں۔';

  @override
  String get backupDamaged => 'بیک اپ فائل خراب ہے۔';

  @override
  String get ringOnTimeTitle => 'ٹھیک وقت پر بجائیں؟';

  @override
  String get ringOnTimeBody =>
      'آپ کے چنے ہوئے منٹ پر ہی بجنے کے لیے، Android میں Neon کو الارم اور یاد دہانیوں کی اجازت دینی ہو گی۔ اس کے بغیر یاد دہانیاں ایک گھنٹے تک دیر سے آ سکتی ہیں۔';

  @override
  String get notNow => 'ابھی نہیں';

  @override
  String get allow => 'اجازت دیں';

  @override
  String get channelName => 'عادتوں کی یاد دہانیاں';

  @override
  String get channelDescription =>
      'ہر عادت کے لیے آپ کے مقرر کردہ وقت پر یاد دہانی';

  @override
  String get reminderQuit => 'اپنے ارادے پر قائم رہیں۔ آج کا چیک اِن کریں۔';

  @override
  String reminderAmount({required Object amount}) {
    return '$amount کا وقت ہو گیا۔ درج کرنے کے لیے ٹیپ کریں۔';
  }

  @override
  String get reminderCheckIn =>
      'چیک اِن کا وقت ہو گیا۔ اپنی اسٹریک جاری رکھیں۔';

  @override
  String get updateTapToCheck => 'اپ ڈیٹ دیکھنے کے لیے ٹیپ کریں';

  @override
  String get updateChecking => 'اپ ڈیٹ دیکھی جا رہی ہے…';

  @override
  String get updateLatest => 'آپ کے پاس تازہ ترین ورژن ہے';

  @override
  String get updateAvailable =>
      'اپ ڈیٹ دستیاب ہے۔ اپ ڈیٹ کرنے کے لیے ٹیپ کریں۔';

  @override
  String updateVersionOut({required Object version}) {
    return 'ورژن $version آ گیا ہے۔ اپ ڈیٹ کرنے کے لیے ٹیپ کریں۔';
  }

  @override
  String get updateDownloading => 'اپ ڈیٹ ڈاؤن لوڈ ہو رہی ہے…';

  @override
  String get updateDownloaded =>
      'اپ ڈیٹ ڈاؤن لوڈ ہو گئی۔ ری اسٹارٹ کرنے کے لیے ٹیپ کریں۔';

  @override
  String get updateFailed =>
      'اپ ڈیٹ مکمل نہیں ہوئی۔ دوبارہ کوشش کے لیے ٹیپ کریں۔';

  @override
  String get updateFailedSnack =>
      'اپ ڈیٹ مکمل نہیں ہوئی۔ ”سیٹنگز“ میں دوبارہ کوشش کریں۔';

  @override
  String get updateReadyTitle => 'اپ ڈیٹ تیار ہے';

  @override
  String get updateReadyBody =>
      'Neon کا نیا ورژن ڈاؤن لوڈ ہو گیا ہے۔ انسٹال مکمل کرنے کے لیے ری اسٹارٹ کریں۔ آپ کی عادتیں جیسی ہیں ویسی ہی رہیں گی۔';

  @override
  String get restartNow => 'ابھی ری اسٹارٹ کریں';

  @override
  String get updateNeededTitle => 'اپ ڈیٹ ضروری ہے';

  @override
  String get updateNeededBody =>
      'Neon کے اس ورژن میں ایک اہم اصلاح درکار ہے۔ عادتیں ٹریک کرتے رہنے کے لیے اپ ڈیٹ کریں۔ آپ کی عادتیں جیسی ہیں ویسی ہی رہیں گی۔';

  @override
  String get update => 'اپ ڈیٹ کریں';

  @override
  String get newVersionTitle => 'نیا ورژن دستیاب ہے';

  @override
  String get newVersionBody =>
      'Neon کا نیا ورژن اصلاحات اور بہتری کے ساتھ آ گیا ہے۔ ابھی اپ ڈیٹ کریں، یا جاری رکھیں اور بعد میں اپ ڈیٹ کریں۔';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'Neon $version اصلاحات اور بہتری کے ساتھ آ گیا ہے۔ ابھی اپ ڈیٹ کریں، یا جاری رکھیں اور بعد میں اپ ڈیٹ کریں۔';
  }

  @override
  String get later => 'بعد میں';
}
