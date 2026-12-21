// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get navToday => 'اليوم';

  @override
  String get navWeek => 'الأسبوع';

  @override
  String get navInsights => 'الإحصاءات';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get addHabit => 'إضافة عادة';

  @override
  String get undo => 'تراجع';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get add => 'إضافة';

  @override
  String get back => 'رجوع';

  @override
  String get close => 'إغلاق';

  @override
  String get today => 'اليوم';

  @override
  String get yesterday => 'أمس';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '$count يوم',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أسبوع',
      many: '$count أسبوعًا',
      few: '$count أسابيع',
      two: 'أسبوعان',
      one: 'أسبوع واحد',
      zero: '$count أسبوع',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شهر',
      many: '$count شهرًا',
      few: '$count أشهر',
      two: 'شهران',
      one: 'شهر واحد',
      zero: '$count شهر',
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
      'hr': 'س',
      'min': 'د',
      'km': 'كم',
      'mi': 'ميل',
      'pages': 'صفحة',
      'glasses': 'كوب',
      'reps': 'تكرار',
      'kcal': 'سعرة',
      'words': 'كلمة',
      'steps': 'خطوة',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · تعديل';
  }

  @override
  String get backToToday => 'العودة إلى اليوم';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أطول سلسلة نشطة: $count يوم',
      many: 'أطول سلسلة نشطة: $count يومًا',
      few: 'أطول سلسلة نشطة: $count أيام',
      two: 'أطول سلسلة نشطة: يومان',
      one: 'أطول سلسلة نشطة: يوم واحد',
      zero: 'أطول سلسلة نشطة: $count يوم',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => 'حلقة تقدّم اليوم';

  @override
  String doneOfTotal({required int done, required int total}) {
    return 'أُنجز $done من $total';
  }

  @override
  String get onlyMonthlyHint => 'الأهداف الشهرية تُحتسب ضمن الشهر، في الأسفل.';

  @override
  String get addHabitHint => 'البداية بإضافة عادة.';

  @override
  String get allDone => 'اكتمل كل شيء. كل السلاسل في أمان الليلة.';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count عادة لتظل السلاسل مشتعلة.',
      many: 'بقيت $count عادة لتظل السلاسل مشتعلة.',
      few: 'بقيت $count عادات لتظل السلاسل مشتعلة.',
      two: 'بقيت عادتان لتظل السلاسل مشتعلة.',
      one: 'بقيت عادة واحدة لتظل السلاسل مشتعلة.',
      zero: 'لم تبقَ أي عادة، وكل السلاسل مشتعلة.',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'الكل';

  @override
  String get filterQuitting => 'إقلاع';

  @override
  String thisMonthHeader({required Object month}) {
    return 'هذا الشهر · $month';
  }

  @override
  String get monthlyNotToday => 'الأهداف الشهرية لا تُحتسب ضمن تقدّم اليوم.';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return '$done من $goal هذا الأسبوع';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return '$done من $goal هذا الشهر';
  }

  @override
  String get quittingStart => 'إقلاع · البداية اليوم';

  @override
  String quittingDay({required int count}) {
    return 'إقلاع · اليوم $count بلا انتكاس';
  }

  @override
  String get startStreak => 'سلسلة جديدة تبدأ اليوم';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سلسلة من $count يوم',
      many: 'سلسلة من $count يومًا',
      few: 'سلسلة من $count أيام',
      two: 'سلسلة من يومين',
      one: 'سلسلة من يوم واحد',
      zero: 'سلسلة من $count يوم',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '$habit: اكتمل هدف شهر $month';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return 'إضافة $amount إلى $habit';
  }

  @override
  String markHabitDone({required Object habit}) {
    return 'تحديد كمنجزة: $habit';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return 'تحديد كغير منجزة: $habit';
  }

  @override
  String get openInsights => 'فتح الإحصاءات';

  @override
  String get logAmount => 'تسجيل مقدار';

  @override
  String get habitOptions => 'خيارات العادة';

  @override
  String doneHeader({required int count}) {
    return 'المنجزة · $count';
  }

  @override
  String get hide => 'إخفاء';

  @override
  String get show => 'إظهار';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return 'اكتمل هدف $month · سُجّل في $date';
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
      other: 'اكتمل هدف $month · $done من $goal يوم',
      many: 'اكتمل هدف $month · $done من $goal يومًا',
      few: 'اكتمل هدف $month · $done من $goal أيام',
      two: 'اكتمل هدف $month · $done من يومين',
      one: 'اكتمل هدف $month · $done من يوم واحد',
      zero: 'اكتمل هدف $month · $done من $goal يوم',
    );
    return '$_temp0';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '$habit: اكتمل هدف شهر $month. تاريخ التسجيل: $date.';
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
      other: '$habit: اكتمل هدف شهر $month. سُجّل $done من $goal يوم.',
      many: '$habit: اكتمل هدف شهر $month. سُجّل $done من $goal يومًا.',
      few: '$habit: اكتمل هدف شهر $month. سُجّل $done من $goal أيام.',
      two: '$habit: اكتمل هدف شهر $month. سُجّل $done من يومين.',
      one: '$habit: اكتمل هدف شهر $month. سُجّل $done من يوم واحد.',
      zero: '$habit: اكتمل هدف شهر $month. سُجّل $done من $goal يوم.',
    );
    return '$_temp0';
  }

  @override
  String showDate({required Object date}) {
    return 'عرض $date';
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
    return '$habit: $amount في $date';
  }

  @override
  String cleanLogged({required Object habit}) {
    return '$habit: سُجّل يوم بلا انتكاس';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit: سُجّل يوم بلا انتكاس في $date';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit: أُزيل اليوم بلا انتكاس';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit: أُزيل اليوم بلا انتكاس في $date';
  }

  @override
  String markedDone({required Object habit}) {
    return '$habit: تم الإنجاز';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '$habit: تم الإنجاز في $date';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '$habit: أُلغي الإنجاز';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '$habit: أُلغي الإنجاز في $date';
  }

  @override
  String get noHabits => 'لا عادات بعد';

  @override
  String get noHabitsBody =>
      'بناء روتين أو الإقلاع عن سلوك: علامة إنجاز أو رقم كل يوم، وتبقى السلسلة مشتعلة.';

  @override
  String get createAHabit => 'إنشاء عادة';

  @override
  String get loadSamples => 'تحميل عادات نموذجية';

  @override
  String get days => 'الأيام';

  @override
  String get thisWeek => 'هذا الأسبوع';

  @override
  String get lastWeek => 'الأسبوع الماضي';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count أسبوع',
      many: 'قبل $count أسبوعًا',
      few: 'قبل $count أسابيع',
      two: 'قبل أسبوعين',
      one: 'قبل أسبوع',
      zero: 'هذا الأسبوع',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => 'الأسبوع السابق';

  @override
  String get nextWeek => 'الأسبوع التالي';

  @override
  String get weekScoreSoFar => 'نتيجة الأسبوع حتى الآن';

  @override
  String get weekScore => 'نتيجة الأسبوع';

  @override
  String checkInsHit({required int hits, required int total}) {
    return 'التسجيلات المكتملة: $hits من $total';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقي $count يوم',
      many: 'بقي $count يومًا',
      few: 'بقيت $count أيام',
      two: 'بقي يومان',
      one: 'بقي يوم واحد',
      zero: 'لم تبقَ أيام',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty => 'تظهر العادات هنا، عادة في كل صف.';

  @override
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  }) {
    return '$done من $goal في $month';
  }

  @override
  String doneOfWeeklyGoal({required int done, required int goal}) {
    return '$done من $goal · هدف أسبوعي';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '$done من 7 أيام';
  }

  @override
  String get legendDone => 'منجز';

  @override
  String get legendPartial => 'جزئي';

  @override
  String get legendMissed => 'فائت';

  @override
  String get legendUpcoming => 'قادم';

  @override
  String get legendMonthDone => 'اكتمل هدف الشهر';

  @override
  String get stateDone => 'منجز';

  @override
  String get stateNotDone => 'غير منجز';

  @override
  String get statePartlyDone => 'منجز جزئيًا';

  @override
  String get stateUpcoming => 'قادم';

  @override
  String stateDoneForMonth({required Object month}) {
    return 'اكتمل هدف $month';
  }

  @override
  String get stateHasNote => 'به ملاحظة';

  @override
  String get tapToClear => 'اضغط للمسح';

  @override
  String get tapToLog => 'اضغط للتسجيل';

  @override
  String get insightsHeader => 'الإحصاءات';

  @override
  String get insightsEmpty => 'لا شيء لعرضه بعد';

  @override
  String get insightsEmptyBody =>
      'تظهر السلاسل والاتجاهات وأفضل الأيام عند بدء تتبّع عادة.';

  @override
  String get openTimeline => 'فتح السجل الزمني';

  @override
  String get streakUnitDay => 'سلسلة\nأيام';

  @override
  String get streakUnitWeek => 'سلسلة\nأسابيع';

  @override
  String get streakUnitMonth => 'سلسلة\nأشهر';

  @override
  String get bestStreak => 'أفضل سلسلة';

  @override
  String get runningSince => 'مستمرة منذ';

  @override
  String get completion => 'الإنجاز';

  @override
  String get thisMonth => 'هذا الشهر';

  @override
  String get allTime => 'كل الأوقات';

  @override
  String get completionTrend => 'اتجاه الإنجاز';

  @override
  String rangeDays({required int count}) {
    return '$count ي';
  }

  @override
  String trendLabel({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اتجاه الإنجاز خلال آخر $count يوم',
      many: 'اتجاه الإنجاز خلال آخر $count يومًا',
      few: 'اتجاه الإنجاز خلال آخر $count أيام',
      two: 'اتجاه الإنجاز خلال آخر يومين',
      one: 'اتجاه الإنجاز خلال آخر يوم',
      zero: 'اتجاه الإنجاز خلال آخر $count يوم',
    );
    return '$_temp0';
  }

  @override
  String get last20Weeks => 'آخر 20 أسبوعًا';

  @override
  String get tapDayToEdit => 'اضغط على يوم لتعديله';

  @override
  String get heatmapLabel => 'خريطة الإنجاز لآخر 20 أسبوعًا';

  @override
  String get bestDays => 'أفضل الأيام';

  @override
  String bestDayWins({required Object weekday}) {
    return 'الأفضل: $weekday';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday، $percent بالمئة';
  }

  @override
  String get streakHistory => 'سجل السلاسل';

  @override
  String get noStreaks => 'لا سلاسل بعد. يوم واحد يكفي للبداية.';

  @override
  String sinceToday({required Object date}) {
    return '$date – اليوم';
  }

  @override
  String shortDays({required int count}) {
    return '$count ي';
  }

  @override
  String shortWeeks({required int count}) {
    return '$count أ';
  }

  @override
  String shortMonths({required int count}) {
    return '$count ش';
  }

  @override
  String get timeline => 'السجل الزمني';

  @override
  String get logValue => 'تسجيل قيمة';

  @override
  String get editHabit => 'تعديل العادة';

  @override
  String get restore => 'استعادة';

  @override
  String get archive => 'أرشفة';

  @override
  String get delete => 'حذف';

  @override
  String deleteTitle({required Object habit}) {
    return 'حذف $habit؟';
  }

  @override
  String get deleteBody =>
      'سيُحذف معها سجلها بالكامل. أما الأرشفة فتحتفظ بالسجل.';

  @override
  String get timelineHeader => 'السجل الزمني';

  @override
  String noteFor({required Object date}) {
    return 'ملاحظة ليوم $date';
  }

  @override
  String editNoteFor({required Object date}) {
    return 'تعديل ملاحظة يوم $date';
  }

  @override
  String get howDidItGo => 'كيف سار الأمر؟';

  @override
  String get markDone => 'تحديد كمنجز';

  @override
  String get markNotDone => 'تحديد كغير منجز';

  @override
  String get editNote => 'تعديل الملاحظة';

  @override
  String get addNote => 'إضافة ملاحظة';

  @override
  String get removeNote => 'إزالة الملاحظة';

  @override
  String get habitNotFound => 'العادة غير موجودة';

  @override
  String get showEarlier => 'عرض الأشهر السابقة';

  @override
  String get addNoteToday => 'إضافة ملاحظة لليوم';

  @override
  String get note => 'ملاحظة';

  @override
  String noteLabel({required Object note}) {
    return 'ملاحظة: $note';
  }

  @override
  String get streak => 'السلسلة';

  @override
  String get daysDone => 'الأيام المنجزة';

  @override
  String get timelineHint =>
      'اضغط على يوم لتحديده كمنجز أو للتراجع، واضغط مطولًا للملاحظات.';

  @override
  String get timelineHintValues =>
      'اضغط على يوم لتحديده كمنجز أو للتراجع، واضغط مطولًا للملاحظات والقيم.';

  @override
  String monthDoneCount({required int count}) {
    return 'المنجز: $count';
  }

  @override
  String get habitStarted => 'بداية العادة';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سلسلة $count يوم!',
      many: 'سلسلة $count يومًا!',
      few: 'سلسلة $count أيام!',
      two: 'سلسلة يومين!',
      one: 'سلسلة يوم واحد!',
      zero: 'سلسلة $count يوم!',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سلسلة $count أسبوع!',
      many: 'سلسلة $count أسبوعًا!',
      few: 'سلسلة $count أسابيع!',
      two: 'سلسلة أسبوعين!',
      one: 'سلسلة أسبوع واحد!',
      zero: 'سلسلة $count أسبوع!',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سلسلة $count شهر!',
      many: 'سلسلة $count شهرًا!',
      few: 'سلسلة $count أشهر!',
      two: 'سلسلة شهرين!',
      one: 'سلسلة شهر واحد!',
      zero: 'سلسلة $count شهر!',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone إلى الأمام.';
  }

  @override
  String targetLine({required Object amount}) {
    return 'الهدف اليومي $amount';
  }

  @override
  String get enterValue => 'إدخال قيمة';

  @override
  String get liveTimer => 'مؤقّت مباشر';

  @override
  String get quickAdd => 'إضافة سريعة';

  @override
  String get hitTarget => 'بلوغ الهدف';

  @override
  String get noteHeader => 'ملاحظة';

  @override
  String get noteHint => 'كيف سار الأمر؟ (اختياري)';

  @override
  String get monthlyGoal => 'هدف شهري';

  @override
  String get weeklyGoal => 'هدف أسبوعي';

  @override
  String get currentStreak => 'السلسلة الحالية';

  @override
  String doneOfDays({required int done, required int goal}) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$done من $goal يوم',
      many: '$done من $goal يومًا',
      few: '$done من $goal أيام',
      two: '$done من يومين',
      one: '$done من يوم واحد',
      zero: '$done من $goal يوم',
    );
    return '$_temp0';
  }

  @override
  String saveAmount({required Object amount}) {
    return 'حفظ $amount';
  }

  @override
  String subtractAmount({required Object amount}) {
    return 'طرح $amount';
  }

  @override
  String addAmount({required Object amount}) {
    return 'إضافة $amount';
  }

  @override
  String get noTarget => 'لا هدف يومي';

  @override
  String percentOfTarget({required Object percent}) {
    return '$percent% من هدف اليوم';
  }

  @override
  String amountToGo({required Object amount}) {
    return 'المتبقي $amount';
  }

  @override
  String get targetReached => 'تم بلوغ الهدف';

  @override
  String get timerOnlyTime =>
      'المؤقّت المباشر مخصص للعادات التي تُقاس بالدقائق أو الساعات.';

  @override
  String get pause => 'إيقاف مؤقت';

  @override
  String get start => 'بدء';

  @override
  String get resume => 'استئناف';

  @override
  String get addToLog => 'إضافة إلى السجل';

  @override
  String quickAddAmount({required Object amount}) {
    return 'إضافة سريعة: $amount';
  }

  @override
  String get target => 'الهدف';

  @override
  String fillToTarget({required Object amount}) {
    return 'إكمال حتى الهدف، $amount';
  }

  @override
  String get clear => 'مسح';

  @override
  String get clearToZero => 'مسح وإعادة إلى الصفر';

  @override
  String typeAmount({required Object unit}) {
    return 'كتابة المقدار ($unit)';
  }

  @override
  String get noteOptional => 'ملاحظة (اختياري)';

  @override
  String get timerAndMore => 'المؤقّت والمزيد';

  @override
  String get options => 'خيارات';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'الخطوة $step من $total';
  }

  @override
  String get continueButton => 'متابعة';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get createHabit => 'إنشاء العادة';

  @override
  String get whatTracking => 'ماذا سنتتبّع؟';

  @override
  String get whatTrackingBody =>
      'متى يُحتسب اليوم منجزًا؟ يمكن تغيير هذا لاحقًا.';

  @override
  String get typeTick => 'علامة إنجاز';

  @override
  String get typeTickBody => 'منجز أو غير منجز، مرة في اليوم';

  @override
  String get typeMeasurable => 'قابلة للقياس';

  @override
  String get typeMeasurableBody => 'تسجيل رقم: وقت، مسافة، صفحات، تكرارات';

  @override
  String get direction => 'نوع العادة';

  @override
  String get buildIt => 'اكتساب';

  @override
  String get quitIt => 'إقلاع';

  @override
  String get buildBody => 'روتين إيجابي. كل يوم مكتمل يُضاف إلى السلسلة.';

  @override
  String get quitBody =>
      'سلوك حان وقت تركه. كل يوم من المقاومة يُضاف إلى السلسلة، والانتكاس يعيدها إلى الصفر.';

  @override
  String get makeItYours => 'اللمسة الشخصية';

  @override
  String get makeItYoursBody => 'اسم وأيقونة وتوهّج يسهل تمييزها بلمحة.';

  @override
  String get nameHeader => 'الاسم';

  @override
  String get nameHint => 'مثال: جري الصباح';

  @override
  String get iconHeader => 'الأيقونة';

  @override
  String iconLabel({required Object icon}) {
    return 'أيقونة $icon';
  }

  @override
  String get glowHeader => 'التوهّج';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'ليموني',
      'Cyan': 'سماوي',
      'Pink': 'وردي',
      'Violet': 'بنفسجي',
      'Orange': 'برتقالي',
      'Yellow': 'أصفر',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => 'كيف تُقاس؟';

  @override
  String get howOften => 'كم مرة؟';

  @override
  String get unitHeader => 'الوحدة';

  @override
  String get customUnit => 'وحدة مخصصة';

  @override
  String get customUnitHint => 'مثال: لفّات';

  @override
  String get custom => 'مخصص';

  @override
  String get dailyTargetHeader => 'الهدف اليومي (اختياري)';

  @override
  String get noTargetHint => 'إذا تُرك فارغًا، تُحتسب أي قيمة مسجلة إنجازًا.';

  @override
  String get goalHeader => 'الهدف';

  @override
  String get everyDay => 'كل يوم';

  @override
  String get weekly => 'أسبوعي';

  @override
  String get monthly => 'شهري';

  @override
  String get fewerDaysWeek => 'أيام أقل في الأسبوع';

  @override
  String get fewerDaysMonth => 'أيام أقل في الشهر';

  @override
  String get moreDaysWeek => 'أيام أكثر في الأسبوع';

  @override
  String get moreDaysMonth => 'أيام أكثر في الشهر';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يوم في الأسبوع',
      many: 'يومًا في الأسبوع',
      few: 'أيام في الأسبوع',
      two: 'أيام في الأسبوع',
      one: 'يوم في الأسبوع',
      zero: 'يوم في الأسبوع',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يوم في الشهر',
      many: 'يومًا في الشهر',
      few: 'أيام في الشهر',
      two: 'أيام في الشهر',
      one: 'يوم في الشهر',
      zero: 'يوم في الشهر',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'علامة إنجاز في $count يوم أسبوعيًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      many:
          'علامة إنجاز في $count يومًا أسبوعيًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      few:
          'علامة إنجاز في $count أيام أسبوعيًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      two: 'علامة إنجاز في يومين أسبوعيًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      one: 'علامة إنجاز في يوم واحد أسبوعيًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      zero:
          'علامة إنجاز في $count يوم أسبوعيًا. أيام الراحة لا تقطع السلسلة أبدًا.',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'علامة إنجاز في $count يوم شهريًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      many:
          'علامة إنجاز في $count يومًا شهريًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      few:
          'علامة إنجاز في $count أيام شهريًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      two: 'علامة إنجاز في يومين شهريًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      one: 'علامة إنجاز في يوم واحد شهريًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      zero:
          'علامة إنجاز في $count يوم شهريًا. أيام الراحة لا تقطع السلسلة أبدًا.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'بلوغ الهدف اليومي في $count يوم أسبوعيًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      many:
          'بلوغ الهدف اليومي في $count يومًا أسبوعيًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      few:
          'بلوغ الهدف اليومي في $count أيام أسبوعيًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      two: 'بلوغ الهدف اليومي في يومين أسبوعيًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      one: 'بلوغ الهدف اليومي في يوم واحد أسبوعيًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      zero:
          'بلوغ الهدف اليومي في $count يوم أسبوعيًا. أيام الراحة لا تقطع السلسلة أبدًا.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'بلوغ الهدف اليومي في $count يوم شهريًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      many:
          'بلوغ الهدف اليومي في $count يومًا شهريًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      few:
          'بلوغ الهدف اليومي في $count أيام شهريًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      two: 'بلوغ الهدف اليومي في يومين شهريًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      one: 'بلوغ الهدف اليومي في يوم واحد شهريًا. أيام الراحة لا تقطع السلسلة أبدًا.',
      zero:
          'بلوغ الهدف اليومي في $count يوم شهريًا. أيام الراحة لا تقطع السلسلة أبدًا.',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => 'ما مكانها في اليوم؟';

  @override
  String get categoryHeader => 'الفئة';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'لياقة',
      'Health': 'صحة',
      'Nutrition': 'تغذية',
      'Study': 'دراسة',
      'Work': 'عمل',
      'Music': 'موسيقى',
      'Art': 'فن',
      'Finances': 'مالية',
      'Social': 'اجتماعي',
      'Morning': 'الصباح',
      'Evening': 'المساء',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => 'فئة جديدة';

  @override
  String get newCategoryHint => 'مثال: اليقظة الذهنية';

  @override
  String get remindMe => 'تذكيري';

  @override
  String get remindMeBody => 'تنبيه لطيف في الوقت المختار';

  @override
  String get reminder => 'تذكير';

  @override
  String reminderTime({required Object time}) {
    return 'وقت التذكير، $time. تغيير';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'لياقة',
      'Health': 'صحة',
      'Mind': 'ذهن',
      'Learn': 'تعلّم',
      'Work': 'عمل',
      'Money': 'مال',
      'Food': 'طعام',
      'Home': 'منزل',
      'Social': 'اجتماعي',
      'Travel': 'سفر',
      'Hobbies': 'هوايات',
      'Quit': 'إقلاع',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'جري',
      'Gym': 'نادٍ رياضي',
      'Read': 'قراءة',
      'Water': 'ماء',
      'Music': 'موسيقى',
      'Sleep': 'نوم',
      'Heart': 'قلب',
      'Energy': 'طاقة',
      'Focus': 'تركيز',
      'Fire': 'نار',
      'Quit': 'إقلاع',
      'Money': 'مال',
      'Walk': 'مشي',
      'Cycle': 'دراجة',
      'Swim': 'سباحة',
      'Yoga': 'يوغا',
      'Hike': 'مشي جبلي',
      'Sports': 'رياضة',
      'Tennis': 'تنس',
      'Basketball': 'كرة سلة',
      'Martialarts': 'فنون قتالية',
      'Stretch': 'تمدد',
      'Meds': 'أدوية',
      'Vitamins': 'فيتامينات',
      'Weighin': 'قياس الوزن',
      'Hygiene': 'نظافة شخصية',
      'Sunlight': 'ضوء الشمس',
      'Checkup': 'فحص طبي',
      'Skincare': 'عناية بالبشرة',
      'Rest': 'راحة',
      'Meditate': 'تأمل',
      'Journal': 'يوميات',
      'Gratitude': 'امتنان',
      'Mood': 'مزاج',
      'Breathe': 'تنفس',
      'Pray': 'صلاة',
      'Study': 'دراسة',
      'Language': 'لغة',
      'Code': 'برمجة',
      'Podcast': 'بودكاست',
      'Idea': 'فكرة',
      'Science': 'علوم',
      'Write': 'كتابة',
      'Work': 'عمل',
      'Tasks': 'مهام',
      'Inbox': 'بريد وارد',
      'Plan': 'تخطيط',
      'Timer': 'مؤقّت',
      'Desk': 'عمل مكتبي',
      'Goal': 'هدف',
      'Save': 'ادخار',
      'Budget': 'ميزانية',
      'Invest': 'استثمار',
      'Nospend': 'يوم بلا إنفاق',
      'Bills': 'فواتير',
      'Eatwell': 'أكل صحي',
      'Cook': 'طبخ',
      'Veggies': 'خضار',
      'Fruit': 'فاكهة',
      'Breakfast': 'فطور',
      'Coffee': 'قهوة',
      'Tea': 'شاي',
      'Mealprep': 'تحضير الوجبات',
      'Clean': 'تنظيف',
      'Laundry': 'غسيل',
      'Dishes': 'غسل الأطباق',
      'Makebed': 'ترتيب السرير',
      'Plants': 'نباتات',
      'Pet': 'حيوان أليف',
      'Chores': 'أعمال منزلية',
      'Recycle': 'إعادة تدوير',
      'Family': 'عائلة',
      'Friends': 'أصدقاء',
      'Call': 'مكالمة',
      'Message': 'رسالة',
      'Kids': 'أطفال',
      'Datenight': 'موعد غرامي',
      'Gift': 'هدية',
      'Volunteer': 'تطوع',
      'Travel': 'سفر',
      'Drive': 'قيادة',
      'Train': 'قطار',
      'Commute': 'تنقل يومي',
      'Explore': 'استكشاف',
      'Luggage': 'أمتعة',
      'Map': 'خريطة',
      'Beach': 'شاطئ',
      'Outdoors': 'الطبيعة',
      'Camp': 'تخييم',
      'City': 'مدينة',
      'Sail': 'إبحار',
      'Art': 'فن',
      'Photo': 'تصوير',
      'Games': 'ألعاب',
      'Piano': 'بيانو',
      'Garden': 'حديقة',
      'Movies': 'أفلام',
      'Craft': 'حرف يدوية',
      'Dance': 'رقص',
      'Sing': 'غناء',
      'Puzzle': 'ألغاز',
      'Nosmoking': 'بلا تدخين',
      'Noalcohol': 'بلا كحول',
      'Lessphone': 'تقليل الهاتف',
      'Nojunkfood': 'بلا وجبات سريعة',
      'Nosugar': 'بلا سكر',
      'LessTV': 'تقليل التلفاز',
      'Nosnooze': 'بلا غفوة',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => 'الإعدادات';

  @override
  String get lookHeader => 'المظهر';

  @override
  String get theme => 'السمة';

  @override
  String get themeNeonDark => 'نيون داكن';

  @override
  String get glowColor => 'لون التوهّج';

  @override
  String get preferencesHeader => 'التفضيلات';

  @override
  String get language => 'اللغة';

  @override
  String get languageSystem => 'لغة الهاتف';

  @override
  String get weekStartsOn => 'بداية الأسبوع';

  @override
  String get reminders => 'التذكيرات';

  @override
  String get remindersOff => 'متوقفة لكل العادات';

  @override
  String get remindersBlocked => 'الإشعارات محظورة. اضغط للسماح بها.';

  @override
  String get remindersInexact => 'قد تتأخر حتى ساعة. اضغط لتصل في وقتها.';

  @override
  String get remindersOn => 'ترنّ على هذا الهاتف في وقت كل عادة';

  @override
  String get celebrations => 'الاحتفالات';

  @override
  String get celebrationsBody => 'تحية تشجيع عند إنجاز كل العادات';

  @override
  String get yourDataHeader => 'البيانات';

  @override
  String get archivedHabits => 'العادات المؤرشفة';

  @override
  String addCount({required int count}) {
    return 'إضافة $count';
  }

  @override
  String get eraseAll => 'مسح كل العادات';

  @override
  String get eraseAllTitle => 'مسح كل العادات؟';

  @override
  String get eraseAllBody => 'ستُحذف كل العادات وسجلاتها من هذا الجهاز.';

  @override
  String get erase => 'مسح';

  @override
  String get archivedEmpty =>
      'لا شيء في الأرشيف. أرشفة العادة من خياراتها توقفها مؤقتًا دون فقدان سجلها.';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit، مؤرشفة. خيارات';
  }

  @override
  String get aboutHeader => 'حول التطبيق';

  @override
  String get version => 'الإصدار';

  @override
  String get backupHeader => 'النسخ الاحتياطي';

  @override
  String get cloudBackup => 'نسخ احتياطي سحابي';

  @override
  String get backupUnsupported => 'متاح في تطبيقي Android وiPhone';

  @override
  String get connected => 'متصل';

  @override
  String get backupOff => 'متوقف. تبقى العادات على هذا الهاتف.';

  @override
  String get connecting => 'جارٍ الاتصال…';

  @override
  String get connect => 'ربط';

  @override
  String get disconnect => 'إلغاء الربط';

  @override
  String disconnectTitle({required Object provider}) {
    return 'إلغاء ربط $provider؟';
  }

  @override
  String disconnectBody({required Object provider}) {
    return 'سيتوقف النسخ الاحتياطي التلقائي. تبقى آخر نسخة احتياطية في $provider، ويمكن استعادتها لاحقًا.';
  }

  @override
  String get autoBackup => 'نسخ احتياطي تلقائي';

  @override
  String get autoBackupOff => 'فقط عند الضغط على «نسخ احتياطي الآن»';

  @override
  String get autoBackupDaily =>
      'عند فتح التطبيق، إذا مضى أكثر من يوم على آخر نسخة احتياطية';

  @override
  String get autoBackupWeekly =>
      'عند فتح التطبيق، إذا مضى أكثر من أسبوع على آخر نسخة احتياطية';

  @override
  String get frequencyOff => 'متوقف';

  @override
  String get frequencyDaily => 'يوميًا';

  @override
  String get frequencyWeekly => 'أسبوعيًا';

  @override
  String get backUpNow => 'نسخ احتياطي الآن';

  @override
  String get backingUp => 'جارٍ النسخ الاحتياطي…';

  @override
  String get noBackupYet => 'لا نسخة احتياطية بعد';

  @override
  String lastBackup({required Object when}) {
    return 'آخر نسخة احتياطية: $when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date، $time';
  }

  @override
  String get restoreFromBackup => 'استعادة من نسخة احتياطية';

  @override
  String get restoreFromBackupBody => 'تحلّ محل العادات على هذا الهاتف';

  @override
  String get restoreTitle => 'استعادة النسخة الاحتياطية؟';

  @override
  String restoreBody({required Object when}) {
    return 'ستحلّ النسخة الاحتياطية ($when) محل كل العادات والإعدادات على هذا الهاتف.';
  }

  @override
  String connectedTo({required Object provider}) {
    return 'تم الربط مع $provider.';
  }

  @override
  String get disconnectedNotice =>
      'أُلغي الربط. النسخة الاحتياطية ما زالت محفوظة.';

  @override
  String backedUpTo({required Object provider}) {
    return 'تم النسخ الاحتياطي إلى $provider.';
  }

  @override
  String noBackupIn({required Object provider}) {
    return 'لا توجد نسخة احتياطية في $provider بعد.';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'استُعيدت $count عادة من النسخة الاحتياطية.',
      many: 'استُعيدت $count عادة من النسخة الاحتياطية.',
      few: 'استُعيدت $count عادات من النسخة الاحتياطية.',
      two: 'استُعيدت عادتان من النسخة الاحتياطية.',
      one: 'استُعيدت عادة واحدة من النسخة الاحتياطية.',
      zero: 'لم تُستعد أي عادة من النسخة الاحتياطية.',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed =>
      'حدث خطأ في النسخ الاحتياطي. تُرجى المحاولة مرة أخرى.';

  @override
  String get backupAccessDenied => 'لم يُسمح بالوصول إلى Google Drive.';

  @override
  String get backupSignInCancelled => 'أُلغي تسجيل الدخول إلى Google.';

  @override
  String get backupSignInFailed => 'تعذّر تسجيل الدخول إلى Google.';

  @override
  String get backupSignInAgain =>
      'يتطلب Google Drive تسجيل الدخول من جديد. افتح «الإعدادات» واضغط على «نسخ احتياطي الآن».';

  @override
  String get backupOffline =>
      'تعذّر الوصول إلى Google Drive. يُرجى التحقق من الاتصال والمحاولة مرة أخرى.';

  @override
  String get backupStorageFull => 'مساحة تخزين Google ممتلئة.';

  @override
  String get backupRefused =>
      'رفض Google Drive الوصول. يُرجى إلغاء الربط ثم الربط من جديد في «الإعدادات».';

  @override
  String get backupServerProblem =>
      'حدثت مشكلة في Google Drive. تُرجى المحاولة لاحقًا.';

  @override
  String get backupICloudOff =>
      'خدمة iCloud متوقفة. يُرجى تسجيل الدخول إلى iCloud وتفعيل iCloud Drive في تطبيق «الإعدادات» على iPhone.';

  @override
  String get backupICloudProblem =>
      'حدثت مشكلة في iCloud. تُرجى المحاولة لاحقًا.';

  @override
  String get backupNotOurs => 'هذه ليست نسخة احتياطية من Neon Habit Tracker.';

  @override
  String get backupNewerVersion =>
      'أُنشئت هذه النسخة الاحتياطية بإصدار أحدث من التطبيق. يلزم تحديث التطبيق لاستعادتها.';

  @override
  String get backupDamaged => 'ملف النسخة الاحتياطية تالف.';

  @override
  String get ringOnTimeTitle => 'الرنين في الوقت المحدد؟';

  @override
  String get ringOnTimeBody =>
      'ليرنّ التذكير في الدقيقة المختارة تمامًا، يتطلب Android السماح بالمنبّهات والتذكيرات لتطبيق Neon. من دون ذلك قد تتأخر التذكيرات حتى ساعة.';

  @override
  String get notNow => 'ليس الآن';

  @override
  String get allow => 'سماح';

  @override
  String get channelName => 'تذكيرات العادات';

  @override
  String get channelDescription => 'تنبيه لطيف في الوقت المحدد لكل عادة';

  @override
  String get reminderQuit => 'الثبات مستمر. حان وقت تسجيل اليوم.';

  @override
  String reminderAmount({required Object amount}) {
    return 'حان وقت $amount. اضغط للتسجيل.';
  }

  @override
  String get reminderCheckIn => 'حان وقت التسجيل. لتستمر السلسلة.';

  @override
  String get updateTapToCheck => 'اضغط للبحث عن تحديثات';

  @override
  String get updateChecking => 'جارٍ البحث عن تحديثات…';

  @override
  String get updateLatest => 'هذا أحدث إصدار';

  @override
  String get updateAvailable => 'يتوفر تحديث. اضغط للتحديث.';

  @override
  String updateVersionOut({required Object version}) {
    return 'صدر الإصدار $version. اضغط للتحديث.';
  }

  @override
  String get updateDownloading => 'جارٍ تنزيل التحديث…';

  @override
  String get updateDownloaded => 'تم تنزيل التحديث. اضغط لإعادة التشغيل.';

  @override
  String get updateFailed => 'لم يكتمل التحديث. اضغط لإعادة المحاولة.';

  @override
  String get updateFailedSnack =>
      'لم يكتمل التحديث. يمكن إعادة المحاولة من «الإعدادات».';

  @override
  String get updateReadyTitle => 'التحديث جاهز';

  @override
  String get updateReadyBody =>
      'تم تنزيل الإصدار الجديد من Neon. يكتمل التثبيت بعد إعادة التشغيل، وتبقى العادات كما هي.';

  @override
  String get restartNow => 'إعادة التشغيل الآن';

  @override
  String get updateNeededTitle => 'التحديث مطلوب';

  @override
  String get updateNeededBody =>
      'يحتاج هذا الإصدار من Neon إلى إصلاح مهم. يلزم التحديث لمواصلة تتبّع العادات، وستبقى العادات كما هي.';

  @override
  String get update => 'تحديث';

  @override
  String get newVersionTitle => 'يتوفر إصدار جديد';

  @override
  String get newVersionBody =>
      'صدر إصدار جديد من Neon مع إصلاحات وتحسينات. يمكن التحديث الآن، أو المتابعة والتحديث لاحقًا.';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'صدر Neon $version مع إصلاحات وتحسينات. يمكن التحديث الآن، أو المتابعة والتحديث لاحقًا.';
  }

  @override
  String get later => 'لاحقًا';
}
