// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get navToday => 'Ngayon';

  @override
  String get navWeek => 'Linggo';

  @override
  String get navInsights => 'Insights';

  @override
  String get navSettings => 'Settings';

  @override
  String get addHabit => 'Magdagdag ng habit';

  @override
  String get undo => 'I-undo';

  @override
  String get cancel => 'Kanselahin';

  @override
  String get save => 'I-save';

  @override
  String get add => 'Idagdag';

  @override
  String get back => 'Bumalik';

  @override
  String get close => 'Isara';

  @override
  String get today => 'Ngayon';

  @override
  String get yesterday => 'Kahapon';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count araw',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linggo',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count buwan',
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
      'hr': 'oras',
      'min': 'min',
      'km': 'km',
      'mi': 'milya',
      'pages': 'pahina',
      'glasses': 'baso',
      'reps': 'reps',
      'kcal': 'kcal',
      'words': 'salita',
      'steps': 'hakbang',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · INE-EDIT';
  }

  @override
  String get backToToday => 'Bumalik sa ngayon';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pinakamahabang aktibong streak, $count araw',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => 'Progress ring ngayong araw';

  @override
  String doneOfTotal({required int done, required int total}) {
    return '$done sa $total tapos na';
  }

  @override
  String get onlyMonthlyHint =>
      'Binibilang sa buwan ang mga buwanang goal, sa ibaba.';

  @override
  String get addHabitHint => 'Magdagdag ng habit para makapagsimula.';

  @override
  String get allDone => 'Tapos na lahat. Ligtas ang bawat streak ngayong gabi.';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count habit na lang para manatiling buhay ang mga streak mo.',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Lahat';

  @override
  String get filterQuitting => 'Itinitigil';

  @override
  String thisMonthHeader({required Object month}) {
    return 'NGAYONG BUWAN · $month';
  }

  @override
  String get monthlyNotToday =>
      'Hindi kasama sa progress ngayong araw ang mga buwanang goal.';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return '$done sa $goal ngayong linggo';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return '$done sa $goal ngayong buwan';
  }

  @override
  String get quittingStart => 'Itinitigil · simulan ngayon';

  @override
  String quittingDay({required int count}) {
    return 'Itinitigil · $count araw nang nakaiwas';
  }

  @override
  String get startStreak => 'Magsimula ng streak ngayon';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count araw na streak',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return 'Tapos na ang $habit para sa $month';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return 'Magdagdag ng $amount sa $habit';
  }

  @override
  String markHabitDone({required Object habit}) {
    return 'Markahang tapos ang $habit';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return 'Markahang hindi tapos ang $habit';
  }

  @override
  String get openInsights => 'Buksan ang insights';

  @override
  String get logAmount => 'Mag-log ng dami';

  @override
  String get habitOptions => 'Mga opsyon sa habit';

  @override
  String doneHeader({required int count}) {
    return 'TAPOS NA · $count';
  }

  @override
  String get hide => 'Itago';

  @override
  String get show => 'Ipakita';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return 'Tapos na para sa $month · na-log: $date';
  }

  @override
  String monthMetaDays({
    required Object month,
    required int done,
    required int goal,
  }) {
    return 'Tapos na para sa $month · $done sa $goal araw';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return 'Tapos na ang $habit para sa $month. Na-log: $date.';
  }

  @override
  String monthDoneDays({
    required Object habit,
    required Object month,
    required int done,
    required int goal,
  }) {
    return 'Tapos na ang $habit para sa $month. $done sa $goal araw ang na-log.';
  }

  @override
  String showDate({required Object date}) {
    return 'Ipakita ang $date';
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
    return '$habit: $amount para sa $date';
  }

  @override
  String cleanLogged({required Object habit}) {
    return '$habit: na-log ang araw ng pag-iwas';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit: na-log ang araw ng pag-iwas para sa $date';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit: inalis ang araw ng pag-iwas';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit: inalis ang araw ng pag-iwas para sa $date';
  }

  @override
  String markedDone({required Object habit}) {
    return 'Minarkahang tapos ang $habit';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return 'Minarkahang tapos ang $habit para sa $date';
  }

  @override
  String markedNotDone({required Object habit}) {
    return 'Minarkahang hindi tapos ang $habit';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return 'Minarkahang hindi tapos ang $habit para sa $date';
  }

  @override
  String get noHabits => 'Wala pang habit';

  @override
  String get noHabitsBody =>
      'Bumuo ng routine o itigil ang masamang habit. I-tsek ito o mag-log ng numero, at panatilihing buhay ang streak.';

  @override
  String get createAHabit => 'Gumawa ng habit';

  @override
  String get loadSamples => 'Mag-load ng sample habits';

  @override
  String get days => 'Mga araw';

  @override
  String get thisWeek => 'NGAYONG LINGGO';

  @override
  String get lastWeek => 'NAKARAANG LINGGO';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count LINGGO ANG NAKALIPAS',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => 'Nakaraang linggo';

  @override
  String get nextWeek => 'Susunod na linggo';

  @override
  String get weekScoreSoFar => 'Score ng linggo sa ngayon';

  @override
  String get weekScore => 'Score ng linggo';

  @override
  String checkInsHit({required int hits, required int total}) {
    return '$hits sa $total check-in ang nagawa';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count araw na lang',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty =>
      'Dito lalabas ang mga habit mo, isang row bawat habit.';

  @override
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  }) {
    return '$month: $done sa $goal';
  }

  @override
  String doneOfWeeklyGoal({required int done, required int goal}) {
    return '$done sa $goal · lingguhang goal';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '$done sa 7 araw';
  }

  @override
  String get legendDone => 'Tapos';

  @override
  String get legendPartial => 'Bahagya';

  @override
  String get legendMissed => 'Nakaligtaan';

  @override
  String get legendUpcoming => 'Paparating';

  @override
  String get legendMonthDone => 'Tapos ang buwan';

  @override
  String get stateDone => 'tapos na';

  @override
  String get stateNotDone => 'hindi tapos';

  @override
  String get statePartlyDone => 'bahagyang tapos';

  @override
  String get stateUpcoming => 'paparating';

  @override
  String stateDoneForMonth({required Object month}) {
    return 'tapos na para sa $month';
  }

  @override
  String get stateHasNote => 'may note';

  @override
  String get tapToClear => 'I-tap para i-clear';

  @override
  String get tapToLog => 'I-tap para mag-log';

  @override
  String get insightsHeader => 'INSIGHTS';

  @override
  String get insightsEmpty => 'Wala pang maipapakita';

  @override
  String get insightsEmptyBody =>
      'Lalabas ang mga streak, trend, at pinakamagaganda mong araw kapag nag-track ka na ng habit.';

  @override
  String get openTimeline => 'Buksan ang timeline';

  @override
  String get streakUnitDay => 'araw na\nstreak';

  @override
  String get streakUnitWeek => 'linggong\nstreak';

  @override
  String get streakUnitMonth => 'buwang\nstreak';

  @override
  String get bestStreak => 'Best na streak';

  @override
  String get runningSince => 'Tuloy-tuloy mula';

  @override
  String get completion => 'Nakumpleto';

  @override
  String get thisMonth => 'Ngayong buwan';

  @override
  String get allTime => 'Simula\'t sapul';

  @override
  String get completionTrend => 'Trend ng pagkumpleto';

  @override
  String rangeDays({required int count}) {
    return '${count}d';
  }

  @override
  String trendLabel({required int count}) {
    return 'Trend ng pagkumpleto sa nakaraang $count araw';
  }

  @override
  String get last20Weeks => 'Nakaraang 20 linggo';

  @override
  String get tapDayToEdit => 'I-tap ang araw para i-edit';

  @override
  String get heatmapLabel => 'Heatmap ng pagkumpleto sa nakaraang 20 linggo';

  @override
  String get bestDays => 'Mga best na araw';

  @override
  String bestDayWins({required Object weekday}) {
    return 'Panalo ang $weekday';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday, $percent porsiyento';
  }

  @override
  String get streakHistory => 'History ng streak';

  @override
  String get noStreaks =>
      'Wala pang streak. Isang araw lang ang kailangan para magsimula.';

  @override
  String sinceToday({required Object date}) {
    return '$date – ngayon';
  }

  @override
  String shortDays({required int count}) {
    return '${count}d';
  }

  @override
  String shortWeeks({required int count}) {
    return '${count}w';
  }

  @override
  String shortMonths({required int count}) {
    return '${count}mo';
  }

  @override
  String get timeline => 'Timeline';

  @override
  String get logValue => 'Mag-log ng value';

  @override
  String get editHabit => 'I-edit ang habit';

  @override
  String get restore => 'I-restore';

  @override
  String get archive => 'I-archive';

  @override
  String get delete => 'I-delete';

  @override
  String deleteTitle({required Object habit}) {
    return 'I-delete ang $habit?';
  }

  @override
  String get deleteBody =>
      'Kasamang mabubura ang buong history nito. Kung i-archive, mananatili ang history.';

  @override
  String get timelineHeader => 'TIMELINE';

  @override
  String noteFor({required Object date}) {
    return 'Note para sa $date';
  }

  @override
  String editNoteFor({required Object date}) {
    return 'I-edit ang note para sa $date';
  }

  @override
  String get howDidItGo => 'Kumusta ito?';

  @override
  String get markDone => 'Markahang tapos';

  @override
  String get markNotDone => 'Markahang hindi tapos';

  @override
  String get editNote => 'I-edit ang note';

  @override
  String get addNote => 'Magdagdag ng note';

  @override
  String get removeNote => 'Alisin ang note';

  @override
  String get habitNotFound => 'Hindi nahanap ang habit';

  @override
  String get showEarlier => 'Ipakita ang mga naunang buwan';

  @override
  String get addNoteToday => 'Magdagdag ng note para ngayon';

  @override
  String get note => 'Note';

  @override
  String noteLabel({required Object note}) {
    return 'Note: $note';
  }

  @override
  String get streak => 'Streak';

  @override
  String get daysDone => 'Araw na tapos';

  @override
  String get timelineHint =>
      'I-tap ang araw para markahang tapos o i-undo ito. Pindutin nang matagal para sa mga note.';

  @override
  String get timelineHintValues =>
      'I-tap ang araw para markahang tapos o i-undo ito. Pindutin nang matagal para sa mga note at value.';

  @override
  String monthDoneCount({required int count}) {
    return '$count tapos';
  }

  @override
  String get habitStarted => 'Sinimulan ang habit';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Araw na Streak!',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Linggong Streak!',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Buwang Streak!',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone Ituloy mo lang.';
  }

  @override
  String targetLine({required Object amount}) {
    return 'target $amount';
  }

  @override
  String get enterValue => 'Ilagay ang value';

  @override
  String get liveTimer => 'Live timer';

  @override
  String get quickAdd => 'MABILIS NA DAGDAG';

  @override
  String get hitTarget => 'Hanggang target';

  @override
  String get noteHeader => 'NOTE';

  @override
  String get noteHint => 'Kumusta ito? (opsyonal)';

  @override
  String get monthlyGoal => 'Buwanang goal';

  @override
  String get weeklyGoal => 'Lingguhang goal';

  @override
  String get currentStreak => 'Kasalukuyang streak';

  @override
  String doneOfDays({required int done, required int goal}) {
    return '$done sa $goal araw';
  }

  @override
  String saveAmount({required Object amount}) {
    return 'I-save ang $amount';
  }

  @override
  String subtractAmount({required Object amount}) {
    return 'Magbawas ng $amount';
  }

  @override
  String addAmount({required Object amount}) {
    return 'Magdagdag ng $amount';
  }

  @override
  String get noTarget => 'Walang daily target';

  @override
  String percentOfTarget({required Object percent}) {
    return '$percent% ng target ngayong araw';
  }

  @override
  String amountToGo({required Object amount}) {
    return '$amount na lang';
  }

  @override
  String get targetReached => 'Naabot ang target';

  @override
  String get timerOnlyTime =>
      'Para sa mga habit na sinusukat sa minuto o oras ang live timer.';

  @override
  String get pause => 'I-pause';

  @override
  String get start => 'Simulan';

  @override
  String get resume => 'Ituloy';

  @override
  String get addToLog => 'Idagdag sa log';

  @override
  String quickAddAmount({required Object amount}) {
    return 'Mabilis na magdagdag ng $amount';
  }

  @override
  String get target => 'Target';

  @override
  String fillToTarget({required Object amount}) {
    return 'Punan hanggang target, $amount';
  }

  @override
  String get clear => 'I-clear';

  @override
  String get clearToZero => 'Ibalik sa zero';

  @override
  String typeAmount({required Object unit}) {
    return 'Mag-type ng dami ($unit)';
  }

  @override
  String get noteOptional => 'Note (opsyonal)';

  @override
  String get timerAndMore => 'Timer at iba pa';

  @override
  String get options => 'Mga opsyon';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'Hakbang $step sa $total';
  }

  @override
  String get continueButton => 'Magpatuloy';

  @override
  String get saveChanges => 'I-save ang mga binago';

  @override
  String get createHabit => 'Gumawa ng habit';

  @override
  String get whatTracking => 'Ano ang ita-track mo?';

  @override
  String get whatTrackingBody =>
      'Piliin kung kailan maituturing na tapos ang araw. Puwede mo itong baguhin mamaya.';

  @override
  String get typeTick => 'Tsek';

  @override
  String get typeTickBody => 'Tapos o hindi, isang beses sa isang araw';

  @override
  String get typeMeasurable => 'Nasusukat';

  @override
  String get typeMeasurableBody =>
      'Mag-log ng numero: oras, layo, pahina, reps';

  @override
  String get direction => 'URI NG HABIT';

  @override
  String get buildIt => 'Buuin';

  @override
  String get quitIt => 'Itigil';

  @override
  String get buildBody =>
      'Isang positibong routine. Bawat araw na natapos ay dagdag sa streak mo.';

  @override
  String get quitBody =>
      'Habit na gusto mong itigil. Bawat araw na nakaiwas ka ay dagdag sa streak mo; kapag naulit, balik sa zero.';

  @override
  String get makeItYours => 'Gawin itong sa iyo';

  @override
  String get makeItYoursBody =>
      'Pangalan, icon, at kulay neon na agad mong makikilala.';

  @override
  String get nameHeader => 'PANGALAN';

  @override
  String get nameHint => 'hal. Takbo sa umaga';

  @override
  String get iconHeader => 'ICON';

  @override
  String iconLabel({required Object icon}) {
    return 'Icon na $icon';
  }

  @override
  String get glowHeader => 'KULAY NEON';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'Lime',
      'Cyan': 'Cyan',
      'Pink': 'Pink',
      'Violet': 'Lila',
      'Orange': 'Kahel',
      'Yellow': 'Dilaw',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => 'Paano mo ito sinusukat?';

  @override
  String get howOften => 'Gaano kadalas?';

  @override
  String get unitHeader => 'UNIT';

  @override
  String get customUnit => 'Custom na unit';

  @override
  String get customUnitHint => 'hal. ikot';

  @override
  String get custom => 'Custom';

  @override
  String get dailyTargetHeader => 'DAILY TARGET (OPSYONAL)';

  @override
  String get noTargetHint =>
      'Iwanang blangko at maituturing na tapos ang anumang value na na-log.';

  @override
  String get goalHeader => 'GOAL';

  @override
  String get everyDay => 'Araw-araw';

  @override
  String get weekly => 'Lingguhan';

  @override
  String get monthly => 'Buwanan';

  @override
  String get fewerDaysWeek => 'Bawasan ang araw kada linggo';

  @override
  String get fewerDaysMonth => 'Bawasan ang araw kada buwan';

  @override
  String get moreDaysWeek => 'Dagdagan ang araw kada linggo';

  @override
  String get moreDaysMonth => 'Dagdagan ang araw kada buwan';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'araw kada linggo',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'araw kada buwan',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'I-tsek ito nang $count araw kada linggo. Hindi mapuputol ng mga araw ng pahinga ang streak.',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'I-tsek ito nang $count araw kada buwan. Hindi mapuputol ng mga araw ng pahinga ang streak.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Abutin ang target nang $count araw kada linggo. Hindi mapuputol ng mga araw ng pahinga ang streak.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Abutin ang target nang $count araw kada buwan. Hindi mapuputol ng mga araw ng pahinga ang streak.',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => 'Saan ito babagay?';

  @override
  String get categoryHeader => 'KATEGORYA';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'Fitness',
      'Health': 'Kalusugan',
      'Nutrition': 'Nutrisyon',
      'Study': 'Pag-aaral',
      'Work': 'Trabaho',
      'Music': 'Musika',
      'Art': 'Sining',
      'Finances': 'Pananalapi',
      'Social': 'Social',
      'Morning': 'Umaga',
      'Evening': 'Gabi',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => 'Bagong kategorya';

  @override
  String get newCategoryHint => 'hal. Mindfulness';

  @override
  String get remindMe => 'Paalalahanan ako';

  @override
  String get remindMeBody => 'Paalala sa oras na pipiliin mo';

  @override
  String get reminder => 'Paalala';

  @override
  String reminderTime({required Object time}) {
    return 'Oras ng paalala, $time. Baguhin';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'Fitness',
      'Health': 'Kalusugan',
      'Mind': 'Isip',
      'Learn': 'Matuto',
      'Work': 'Trabaho',
      'Money': 'Pera',
      'Food': 'Pagkain',
      'Home': 'Bahay',
      'Social': 'Social',
      'Travel': 'Biyahe',
      'Hobbies': 'Libangan',
      'Quit': 'Itigil',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'Takbo',
      'Gym': 'Gym',
      'Read': 'Magbasa',
      'Water': 'Tubig',
      'Music': 'Musika',
      'Sleep': 'Tulog',
      'Heart': 'Puso',
      'Energy': 'Enerhiya',
      'Focus': 'Focus',
      'Fire': 'Apoy',
      'Quit': 'Itigil',
      'Money': 'Pera',
      'Walk': 'Maglakad',
      'Cycle': 'Magbisikleta',
      'Swim': 'Lumangoy',
      'Yoga': 'Yoga',
      'Hike': 'Mag-hike',
      'Sports': 'Sports',
      'Tennis': 'Tennis',
      'Basketball': 'Basketball',
      'Martialarts': 'Martial arts',
      'Stretch': 'Mag-stretch',
      'Meds': 'Gamot',
      'Vitamins': 'Bitamina',
      'Weighin': 'Magtimbang',
      'Hygiene': 'Kalinisan sa katawan',
      'Sunlight': 'Sikat ng araw',
      'Checkup': 'Check-up',
      'Skincare': 'Skincare',
      'Rest': 'Pahinga',
      'Meditate': 'Mag-meditate',
      'Journal': 'Journal',
      'Gratitude': 'Pasasalamat',
      'Mood': 'Mood',
      'Breathe': 'Huminga',
      'Pray': 'Magdasal',
      'Study': 'Mag-aral',
      'Language': 'Wika',
      'Code': 'Mag-code',
      'Podcast': 'Podcast',
      'Idea': 'Ideya',
      'Science': 'Agham',
      'Write': 'Magsulat',
      'Work': 'Trabaho',
      'Tasks': 'Mga gawain',
      'Inbox': 'Inbox',
      'Plan': 'Plano',
      'Timer': 'Timer',
      'Desk': 'Trabaho sa computer',
      'Goal': 'Goal',
      'Save': 'Mag-ipon',
      'Budget': 'Budget',
      'Invest': 'Mag-invest',
      'Nospend': 'Walang gastos',
      'Bills': 'Mga bayarin',
      'Eatwell': 'Kumain nang tama',
      'Cook': 'Magluto',
      'Veggies': 'Gulay',
      'Fruit': 'Prutas',
      'Breakfast': 'Almusal',
      'Coffee': 'Kape',
      'Tea': 'Tsaa',
      'Mealprep': 'Meal prep',
      'Clean': 'Maglinis',
      'Laundry': 'Maglaba',
      'Dishes': 'Maghugas ng pinggan',
      'Makebed': 'Ayusin ang kama',
      'Plants': 'Halaman',
      'Pet': 'Alagang hayop',
      'Chores': 'Gawaing-bahay',
      'Recycle': 'Mag-recycle',
      'Family': 'Pamilya',
      'Friends': 'Mga kaibigan',
      'Call': 'Tumawag',
      'Message': 'Mag-message',
      'Kids': 'Mga bata',
      'Datenight': 'Date night',
      'Gift': 'Regalo',
      'Volunteer': 'Mag-volunteer',
      'Travel': 'Biyahe',
      'Drive': 'Magmaneho',
      'Train': 'Tren',
      'Commute': 'Commute',
      'Explore': 'Mag-explore',
      'Luggage': 'Bagahe',
      'Map': 'Mapa',
      'Beach': 'Beach',
      'Outdoors': 'Sa labas',
      'Camp': 'Mag-camping',
      'City': 'Lungsod',
      'Sail': 'Maglayag',
      'Art': 'Sining',
      'Photo': 'Litrato',
      'Games': 'Mga laro',
      'Piano': 'Piano',
      'Garden': 'Maghardin',
      'Movies': 'Mga pelikula',
      'Craft': 'Paggawa ng craft',
      'Dance': 'Sumayaw',
      'Sing': 'Kumanta',
      'Puzzle': 'Puzzle',
      'Nosmoking': 'Walang yosi',
      'Noalcohol': 'Walang alak',
      'Lessphone': 'Bawas cellphone',
      'Nojunkfood': 'Walang junk food',
      'Nosugar': 'Walang asukal',
      'LessTV': 'Bawas TV',
      'Nosnooze': 'Walang snooze',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => 'Settings';

  @override
  String get lookHeader => 'HITSURA';

  @override
  String get theme => 'Tema';

  @override
  String get themeNeonDark => 'Neon dark';

  @override
  String get glowColor => 'Kulay neon';

  @override
  String get preferencesHeader => 'MGA KAGUSTUHAN';

  @override
  String get language => 'Wika';

  @override
  String get languageSystem => 'Kapareho ng phone';

  @override
  String get weekStartsOn => 'Simula ng linggo';

  @override
  String get reminders => 'Mga paalala';

  @override
  String get remindersOff => 'Naka-off sa lahat ng habit';

  @override
  String get remindersBlocked =>
      'Naka-block ang mga notification. I-tap para payagan.';

  @override
  String get remindersInexact =>
      'Posibleng mahuli nang hanggang isang oras. I-tap para tumunog sa oras.';

  @override
  String get remindersOn => 'Tutunog sa phone na ito sa oras ng bawat habit';

  @override
  String get celebrations => 'Mga pagdiriwang';

  @override
  String get celebrationsBody =>
      'Masayang pagbati kapag tapos na ang lahat ng habit';

  @override
  String get yourDataHeader => 'DATA MO';

  @override
  String get archivedHabits => 'Mga naka-archive na habit';

  @override
  String addCount({required int count}) {
    return 'Magdagdag ng $count';
  }

  @override
  String get eraseAll => 'Burahin ang lahat ng habit';

  @override
  String get eraseAllTitle => 'Burahin ang lahat ng habit?';

  @override
  String get eraseAllBody =>
      'Mabubura sa device na ito ang bawat habit at ang history nito.';

  @override
  String get erase => 'Burahin';

  @override
  String get archivedEmpty =>
      'Walang naka-archive. Mag-archive ng habit mula sa mga opsyon nito para i-pause ito nang hindi nawawala ang history.';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit, naka-archive. Mga opsyon';
  }

  @override
  String get aboutHeader => 'TUNGKOL SA APP';

  @override
  String get version => 'Bersyon';

  @override
  String get backupHeader => 'BACKUP';

  @override
  String get cloudBackup => 'Cloud backup';

  @override
  String get backupUnsupported => 'Available sa Android at iPhone app';

  @override
  String get connected => 'Nakakonekta';

  @override
  String get backupOff => 'Naka-off. Nasa phone na ito lang ang mga habit mo.';

  @override
  String get connecting => 'Kumokonekta…';

  @override
  String get connect => 'Ikonekta';

  @override
  String get disconnect => 'Idiskonekta';

  @override
  String disconnectTitle({required Object provider}) {
    return 'Idiskonekta ang $provider?';
  }

  @override
  String disconnectBody({required Object provider}) {
    return 'Hihinto ang awtomatikong backup. Mananatili sa $provider ang huli mong backup, kaya mare-restore mo pa ito.';
  }

  @override
  String get autoBackup => 'Awtomatikong backup';

  @override
  String get autoBackupOff => 'Kapag tinap mo lang ang Mag-back up ngayon';

  @override
  String get autoBackupDaily =>
      'Pagbukas mo ng app, kung mahigit isang araw na ang huling backup';

  @override
  String get autoBackupWeekly =>
      'Pagbukas mo ng app, kung mahigit isang linggo na ang huling backup';

  @override
  String get frequencyOff => 'Naka-off';

  @override
  String get frequencyDaily => 'Araw-araw';

  @override
  String get frequencyWeekly => 'Lingguhan';

  @override
  String get backUpNow => 'Mag-back up ngayon';

  @override
  String get backingUp => 'Nagba-back up…';

  @override
  String get noBackupYet => 'Wala pang backup';

  @override
  String lastBackup({required Object when}) {
    return 'Huling backup: $when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date, $time';
  }

  @override
  String get restoreFromBackup => 'I-restore mula sa backup';

  @override
  String get restoreFromBackupBody => 'Papalitan ang mga habit sa phone na ito';

  @override
  String get restoreTitle => 'I-restore ang backup?';

  @override
  String restoreBody({required Object when}) {
    return 'Papalitan ng backup ($when) ang lahat ng habit at setting sa phone na ito.';
  }

  @override
  String connectedTo({required Object provider}) {
    return 'Nakakonekta sa $provider.';
  }

  @override
  String get disconnectedNotice =>
      'Nadiskonekta na. Nandoon pa rin ang backup mo.';

  @override
  String backedUpTo({required Object provider}) {
    return 'Na-back up sa $provider.';
  }

  @override
  String noBackupIn({required Object provider}) {
    return 'Wala pang backup sa $provider.';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Na-restore ang $count habit mula sa backup mo.',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed => 'Nagkaproblema sa backup. Subukan ulit.';

  @override
  String get backupAccessDenied =>
      'Hindi pinayagan ang access sa Google Drive.';

  @override
  String get backupSignInCancelled => 'Nakansela ang pag-sign in sa Google.';

  @override
  String get backupSignInFailed => 'Hindi makapag-sign in sa Google.';

  @override
  String get backupSignInAgain =>
      'Kailangan mong mag-sign in ulit sa Google Drive. Buksan ang Settings at i-tap ang Mag-back up ngayon.';

  @override
  String get backupOffline =>
      'Hindi maabot ang Google Drive. Tingnan ang koneksyon mo at subukan ulit.';

  @override
  String get backupStorageFull => 'Puno na ang Google storage mo.';

  @override
  String get backupRefused =>
      'Tinanggihan ng Google Drive ang access. Idiskonekta at ikonekta ulit sa Settings.';

  @override
  String get backupServerProblem =>
      'Nagkaproblema ang Google Drive. Subukan ulit mamaya.';

  @override
  String get backupICloudOff =>
      'Naka-off ang iCloud. Mag-sign in sa iCloud at i-on ang iCloud Drive sa Settings app ng iPhone.';

  @override
  String get backupICloudProblem =>
      'Nagkaproblema ang iCloud. Subukan ulit mamaya.';

  @override
  String get backupNotOurs => 'Hindi ito backup ng Neon Habit Tracker.';

  @override
  String get backupNewerVersion =>
      'Ginawa ang backup na ito sa mas bagong bersyon ng app. I-update ang app para ma-restore ito.';

  @override
  String get backupDamaged => 'Sira ang backup file.';

  @override
  String get ringOnTimeTitle => 'Tumunog sa tamang oras?';

  @override
  String get ringOnTimeBody =>
      'Para tumunog sa eksaktong minutong pinili mo, kailangan ng Android na payagan mo ang mga alarm at paalala para sa Neon. Kung hindi, posibleng mahuli ang mga paalala nang hanggang isang oras.';

  @override
  String get notNow => 'Hindi muna';

  @override
  String get allow => 'Payagan';

  @override
  String get channelName => 'Mga paalala sa habit';

  @override
  String get channelDescription =>
      'Paalala sa oras na itinakda mo para sa bawat habit';

  @override
  String get reminderQuit => 'Kaya mo \'yan. Mag-check in para sa araw na ito.';

  @override
  String reminderAmount({required Object amount}) {
    return 'Oras na para sa $amount. I-tap para i-log.';
  }

  @override
  String get reminderCheckIn =>
      'Oras na para mag-check in. Ituloy ang streak mo.';

  @override
  String get updateTapToCheck => 'I-tap para tingnan kung may update';

  @override
  String get updateChecking => 'Tinitingnan kung may update…';

  @override
  String get updateLatest => 'Nasa iyo na ang pinakabagong bersyon';

  @override
  String get updateAvailable => 'May update. I-tap para mag-update.';

  @override
  String updateVersionOut({required Object version}) {
    return 'Labas na ang bersyon $version. I-tap para mag-update.';
  }

  @override
  String get updateDownloading => 'Dina-download ang update…';

  @override
  String get updateDownloaded =>
      'Na-download na ang update. I-tap para mag-restart.';

  @override
  String get updateFailed =>
      'Hindi natapos ang update. I-tap para subukan ulit.';

  @override
  String get updateFailedSnack =>
      'Hindi natapos ang update. Puwede mong subukan ulit sa Settings.';

  @override
  String get updateReadyTitle => 'Handa na ang update';

  @override
  String get updateReadyBody =>
      'Na-download na ang bagong bersyon ng Neon. Mag-restart para matapos ang pag-install. Walang magbabago sa mga habit mo.';

  @override
  String get restartNow => 'Mag-restart ngayon';

  @override
  String get updateNeededTitle => 'Kailangang mag-update';

  @override
  String get updateNeededBody =>
      'May mahalagang pag-aayos na kailangan ang bersyong ito ng Neon. Mag-update para patuloy na ma-track ang mga habit mo. Walang magbabago sa mga habit mo.';

  @override
  String get update => 'I-update';

  @override
  String get newVersionTitle => 'May bagong bersyon';

  @override
  String get newVersionBody =>
      'Labas na ang bagong bersyon ng Neon na may mga pag-aayos at pagpapahusay. Mag-update ngayon, o magpatuloy muna at mag-update mamaya.';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'Labas na ang Neon $version na may mga pag-aayos at pagpapahusay. Mag-update ngayon, o magpatuloy muna at mag-update mamaya.';
  }

  @override
  String get later => 'Mamaya';
}
