// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get navToday => '今天';

  @override
  String get navWeek => '本周';

  @override
  String get navInsights => '统计';

  @override
  String get navSettings => '设置';

  @override
  String get addHabit => '添加习惯';

  @override
  String get undo => '撤销';

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String get add => '添加';

  @override
  String get back => '返回';

  @override
  String get close => '关闭';

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 周',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个月',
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
      'hr': '小时',
      'min': '分钟',
      'km': '公里',
      'mi': '英里',
      'pages': '页',
      'glasses': '杯',
      'reps': '次',
      'kcal': '千卡',
      'words': '字',
      'steps': '步',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · 编辑中';
  }

  @override
  String get backToToday => '回到今天';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '当前最长连续打卡，$count 天',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => '今日进度环';

  @override
  String doneOfTotal({required int done, required int total}) {
    return '已完成 $done/$total';
  }

  @override
  String get onlyMonthlyHint => '每月目标计入当月进度，见下方。';

  @override
  String get addHabitHint => '添加一个习惯，开始吧。';

  @override
  String get allDone => '全部完成！今晚所有连续打卡都保住了。';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '还剩 $count 个习惯，别让连续打卡中断。',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => '全部';

  @override
  String get filterQuitting => '戒除中';

  @override
  String thisMonthHeader({required Object month}) {
    return '本月 · $month';
  }

  @override
  String get monthlyNotToday => '每月目标不计入今天的进度。';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return '本周 $done/$goal';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return '本月 $done/$goal';
  }

  @override
  String get quittingStart => '戒除中 · 从今天开始';

  @override
  String quittingDay({required int count}) {
    return '戒除中 · 已坚持 $count 天';
  }

  @override
  String get startStreak => '今天开始连续打卡';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '连续打卡 $count 天',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '“$habit”$month已完成';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return '为“$habit”添加 $amount';
  }

  @override
  String markHabitDone({required Object habit}) {
    return '将“$habit”标记为已完成';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return '将“$habit”标记为未完成';
  }

  @override
  String get openInsights => '打开统计';

  @override
  String get logAmount => '记录数值';

  @override
  String get habitOptions => '习惯选项';

  @override
  String doneHeader({required int count}) {
    return '已完成 · $count';
  }

  @override
  String get hide => '隐藏';

  @override
  String get show => '显示';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return '$month已完成 · 记录于 $date';
  }

  @override
  String monthMetaDays({
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$month已完成 · $done/$goal 天';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '“$habit”$month已完成。记录于 $date。';
  }

  @override
  String monthDoneDays({
    required Object habit,
    required Object month,
    required int done,
    required int goal,
  }) {
    return '“$habit”$month已完成。已记录 $done/$goal 天。';
  }

  @override
  String showDate({required Object date}) {
    return '查看 $date';
  }

  @override
  String loggedAmount({required Object amount, required Object habit}) {
    return '$habit：$amount';
  }

  @override
  String loggedAmountOn({
    required Object amount,
    required Object date,
    required Object habit,
  }) {
    return '$habit：$amount（$date）';
  }

  @override
  String cleanLogged({required Object habit}) {
    return '$habit：已记录成功戒除一天';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit：已记录成功戒除一天（$date）';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit：已取消戒除记录';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit：已取消戒除记录（$date）';
  }

  @override
  String markedDone({required Object habit}) {
    return '“$habit”已标记为完成';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '“$habit”已标记为完成（$date）';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '“$habit”已标记为未完成';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '“$habit”已标记为未完成（$date）';
  }

  @override
  String get noHabits => '还没有习惯';

  @override
  String get noHabitsBody => '养成好习惯，或戒掉坏习惯。打个勾或记个数，让连续打卡不中断。';

  @override
  String get createAHabit => '创建习惯';

  @override
  String get loadSamples => '加载示例习惯';

  @override
  String get days => '日期';

  @override
  String get thisWeek => '本周';

  @override
  String get lastWeek => '上周';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 周前',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => '上一周';

  @override
  String get nextWeek => '下一周';

  @override
  String get weekScoreSoFar => '本周目前得分';

  @override
  String get weekScore => '周得分';

  @override
  String checkInsHit({required int hits, required int total}) {
    return '已打卡 $hits/$total 次';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '还剩 $count 天',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty => '你的习惯会显示在这里，每个习惯一行。';

  @override
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  }) {
    return '$month $done/$goal';
  }

  @override
  String doneOfWeeklyGoal({required int done, required int goal}) {
    return '$done/$goal · 每周目标';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '$done/7 天';
  }

  @override
  String get legendDone => '完成';

  @override
  String get legendPartial => '部分完成';

  @override
  String get legendMissed => '错过';

  @override
  String get legendUpcoming => '未到';

  @override
  String get legendMonthDone => '当月完成';

  @override
  String get stateDone => '已完成';

  @override
  String get stateNotDone => '未完成';

  @override
  String get statePartlyDone => '部分完成';

  @override
  String get stateUpcoming => '未到';

  @override
  String stateDoneForMonth({required Object month}) {
    return '$month已完成';
  }

  @override
  String get stateHasNote => '有备注';

  @override
  String get tapToClear => '点按清除';

  @override
  String get tapToLog => '点按记录';

  @override
  String get insightsHeader => '统计';

  @override
  String get insightsEmpty => '暂无内容';

  @override
  String get insightsEmptyBody => '开始记录习惯后，这里会显示连续打卡、趋势和你的最佳日子。';

  @override
  String get openTimeline => '打开时间线';

  @override
  String get streakUnitDay => '天\n连续打卡';

  @override
  String get streakUnitWeek => '周\n连续打卡';

  @override
  String get streakUnitMonth => '个月\n连续打卡';

  @override
  String get bestStreak => '最长连续打卡';

  @override
  String get runningSince => '开始于';

  @override
  String get completion => '完成率';

  @override
  String get thisMonth => '本月';

  @override
  String get allTime => '全部时间';

  @override
  String get completionTrend => '完成率趋势';

  @override
  String rangeDays({required int count}) {
    return '$count天';
  }

  @override
  String trendLabel({required int count}) {
    return '最近 $count 天的完成率趋势';
  }

  @override
  String get last20Weeks => '最近 20 周';

  @override
  String get tapDayToEdit => '点按某天即可编辑';

  @override
  String get heatmapLabel => '最近 20 周的完成情况热力图';

  @override
  String get bestDays => '最佳日子';

  @override
  String bestDayWins({required Object weekday}) {
    return '$weekday表现最佳';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday，百分之 $percent';
  }

  @override
  String get streakHistory => '连续打卡历史';

  @override
  String get noStreaks => '还没有连续打卡。只需一天，就能开始。';

  @override
  String sinceToday({required Object date}) {
    return '$date – 今天';
  }

  @override
  String shortDays({required int count}) {
    return '$count天';
  }

  @override
  String shortWeeks({required int count}) {
    return '$count周';
  }

  @override
  String shortMonths({required int count}) {
    return '$count个月';
  }

  @override
  String get timeline => '时间线';

  @override
  String get logValue => '记录数值';

  @override
  String get editHabit => '编辑习惯';

  @override
  String get restore => '恢复';

  @override
  String get archive => '归档';

  @override
  String get delete => '删除';

  @override
  String deleteTitle({required Object habit}) {
    return '删除“$habit”？';
  }

  @override
  String get deleteBody => '全部历史记录也会一并删除。归档则会保留历史记录。';

  @override
  String get timelineHeader => '时间线';

  @override
  String noteFor({required Object date}) {
    return '$date的备注';
  }

  @override
  String editNoteFor({required Object date}) {
    return '编辑$date的备注';
  }

  @override
  String get howDidItGo => '感觉怎么样？';

  @override
  String get markDone => '标记为完成';

  @override
  String get markNotDone => '标记为未完成';

  @override
  String get editNote => '编辑备注';

  @override
  String get addNote => '添加备注';

  @override
  String get removeNote => '删除备注';

  @override
  String get habitNotFound => '找不到该习惯';

  @override
  String get showEarlier => '显示更早的月份';

  @override
  String get addNoteToday => '为今天添加备注';

  @override
  String get note => '备注';

  @override
  String noteLabel({required Object note}) {
    return '备注：$note';
  }

  @override
  String get streak => '连续打卡';

  @override
  String get daysDone => '完成天数';

  @override
  String get timelineHint => '点按某天可标记完成或撤销。长按可添加备注。';

  @override
  String get timelineHintValues => '点按某天可标记完成或撤销。长按可添加备注和数值。';

  @override
  String monthDoneCount({required int count}) {
    return '完成 $count 天';
  }

  @override
  String get habitStarted => '习惯开始';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '连续打卡 $count 天！',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '连续打卡 $count 周！',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '连续打卡 $count 个月！',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone继续保持。';
  }

  @override
  String targetLine({required Object amount}) {
    return '目标 $amount';
  }

  @override
  String get enterValue => '输入数值';

  @override
  String get liveTimer => '实时计时';

  @override
  String get quickAdd => '快速添加';

  @override
  String get hitTarget => '直接达标';

  @override
  String get noteHeader => '备注';

  @override
  String get noteHint => '感觉怎么样？（选填）';

  @override
  String get monthlyGoal => '每月目标';

  @override
  String get weeklyGoal => '每周目标';

  @override
  String get currentStreak => '当前连续打卡';

  @override
  String doneOfDays({required int done, required int goal}) {
    return '$done/$goal 天';
  }

  @override
  String saveAmount({required Object amount}) {
    return '保存 $amount';
  }

  @override
  String subtractAmount({required Object amount}) {
    return '减少 $amount';
  }

  @override
  String addAmount({required Object amount}) {
    return '添加 $amount';
  }

  @override
  String get noTarget => '无每日目标';

  @override
  String percentOfTarget({required Object percent}) {
    return '今日目标的 $percent%';
  }

  @override
  String amountToGo({required Object amount}) {
    return '还差 $amount';
  }

  @override
  String get targetReached => '已达标';

  @override
  String get timerOnlyTime => '实时计时仅适用于以分钟或小时计量的习惯。';

  @override
  String get pause => '暂停';

  @override
  String get start => '开始';

  @override
  String get resume => '继续';

  @override
  String get addToLog => '添加到记录';

  @override
  String quickAddAmount({required Object amount}) {
    return '快速添加 $amount';
  }

  @override
  String get target => '目标';

  @override
  String fillToTarget({required Object amount}) {
    return '补足到目标，$amount';
  }

  @override
  String get clear => '清除';

  @override
  String get clearToZero => '清零';

  @override
  String typeAmount({required Object unit}) {
    return '输入数值（$unit）';
  }

  @override
  String get noteOptional => '备注（选填）';

  @override
  String get timerAndMore => '计时器及更多';

  @override
  String get options => '选项';

  @override
  String stepOf({required Object step, required Object total}) {
    return '第 $step 步，共 $total 步';
  }

  @override
  String get continueButton => '继续';

  @override
  String get saveChanges => '保存更改';

  @override
  String get createHabit => '创建习惯';

  @override
  String get whatTracking => '你想记录什么？';

  @override
  String get whatTrackingBody => '选择怎样才算完成一天。之后可以更改。';

  @override
  String get typeTick => '打勾';

  @override
  String get typeTickBody => '完成或未完成，每天一次';

  @override
  String get typeMeasurable => '数值';

  @override
  String get typeMeasurableBody => '记录数字：时间、距离、页数、次数';

  @override
  String get direction => '习惯类型';

  @override
  String get buildIt => '养成';

  @override
  String get quitIt => '戒除';

  @override
  String get buildBody => '积极的日常习惯。每完成一天，连续打卡就会增加。';

  @override
  String get quitBody => '你想戒掉的习惯。每忍住一天，连续打卡就会增加；一旦破戒就会重置。';

  @override
  String get makeItYours => '打造你的专属习惯';

  @override
  String get makeItYoursBody => '起个名字，选个图标和霓虹色，一眼就能认出来。';

  @override
  String get nameHeader => '名称';

  @override
  String get nameHint => '例如：晨跑';

  @override
  String get iconHeader => '图标';

  @override
  String iconLabel({required Object icon}) {
    return '$icon图标';
  }

  @override
  String get glowHeader => '霓虹色';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': '青柠',
      'Cyan': '青色',
      'Pink': '粉色',
      'Violet': '紫色',
      'Orange': '橙色',
      'Yellow': '黄色',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => '如何计量？';

  @override
  String get howOften => '多久一次？';

  @override
  String get unitHeader => '单位';

  @override
  String get customUnit => '自定义单位';

  @override
  String get customUnitHint => '例如：圈';

  @override
  String get custom => '自定义';

  @override
  String get dailyTargetHeader => '每日目标（选填）';

  @override
  String get noTargetHint => '留空则记录任意数值都算完成。';

  @override
  String get goalHeader => '目标';

  @override
  String get everyDay => '每天';

  @override
  String get weekly => '每周';

  @override
  String get monthly => '每月';

  @override
  String get fewerDaysWeek => '减少每周天数';

  @override
  String get fewerDaysMonth => '减少每月天数';

  @override
  String get moreDaysWeek => '增加每周天数';

  @override
  String get moreDaysMonth => '增加每月天数';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '天/周',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '天/月',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每周打勾 $count 天。休息日不会中断连续打卡。',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每月打勾 $count 天。休息日不会中断连续打卡。',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每周达标 $count 天。休息日不会中断连续打卡。',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '每月达标 $count 天。休息日不会中断连续打卡。',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => '怎么安排它？';

  @override
  String get categoryHeader => '分类';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': '健身',
      'Health': '健康',
      'Nutrition': '营养',
      'Study': '学习',
      'Work': '工作',
      'Music': '音乐',
      'Art': '艺术',
      'Finances': '财务',
      'Social': '社交',
      'Morning': '早晨',
      'Evening': '晚上',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => '新建分类';

  @override
  String get newCategoryHint => '例如：正念';

  @override
  String get remindMe => '提醒我';

  @override
  String get remindMeBody => '在你选择的时间轻轻提醒';

  @override
  String get reminder => '提醒';

  @override
  String reminderTime({required Object time}) {
    return '提醒时间，$time。更改';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': '健身',
      'Health': '健康',
      'Mind': '心灵',
      'Learn': '学习',
      'Work': '工作',
      'Money': '理财',
      'Food': '饮食',
      'Home': '居家',
      'Social': '社交',
      'Travel': '旅行',
      'Hobbies': '爱好',
      'Quit': '戒除',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': '跑步',
      'Gym': '健身房',
      'Read': '阅读',
      'Water': '喝水',
      'Music': '音乐',
      'Sleep': '睡眠',
      'Heart': '爱心',
      'Energy': '能量',
      'Focus': '专注',
      'Fire': '火焰',
      'Quit': '戒除',
      'Money': '金钱',
      'Walk': '步行',
      'Cycle': '骑行',
      'Swim': '游泳',
      'Yoga': '瑜伽',
      'Hike': '徒步',
      'Sports': '运动',
      'Tennis': '网球',
      'Basketball': '篮球',
      'Martialarts': '武术',
      'Stretch': '拉伸',
      'Meds': '服药',
      'Vitamins': '维生素',
      'Weighin': '称体重',
      'Hygiene': '个人卫生',
      'Sunlight': '晒太阳',
      'Checkup': '体检',
      'Skincare': '护肤',
      'Rest': '休息',
      'Meditate': '冥想',
      'Journal': '写日记',
      'Gratitude': '感恩',
      'Mood': '心情',
      'Breathe': '呼吸',
      'Pray': '祈祷',
      'Study': '学习',
      'Language': '语言',
      'Code': '编程',
      'Podcast': '播客',
      'Idea': '灵感',
      'Science': '科学',
      'Write': '写作',
      'Work': '工作',
      'Tasks': '任务',
      'Inbox': '收件箱',
      'Plan': '计划',
      'Timer': '计时器',
      'Desk': '电脑办公',
      'Goal': '目标',
      'Save': '存钱',
      'Budget': '预算',
      'Invest': '投资',
      'Nospend': '不花钱',
      'Bills': '账单',
      'Eatwell': '健康饮食',
      'Cook': '做饭',
      'Veggies': '蔬菜',
      'Fruit': '水果',
      'Breakfast': '早餐',
      'Coffee': '咖啡',
      'Tea': '茶',
      'Mealprep': '备餐',
      'Clean': '打扫',
      'Laundry': '洗衣',
      'Dishes': '洗碗',
      'Makebed': '铺床',
      'Plants': '植物',
      'Pet': '宠物',
      'Chores': '家务',
      'Recycle': '回收',
      'Family': '家人',
      'Friends': '朋友',
      'Call': '打电话',
      'Message': '发消息',
      'Kids': '孩子',
      'Datenight': '约会之夜',
      'Gift': '礼物',
      'Volunteer': '志愿服务',
      'Travel': '旅行',
      'Drive': '开车',
      'Train': '火车',
      'Commute': '通勤',
      'Explore': '探索',
      'Luggage': '行李',
      'Map': '地图',
      'Beach': '海滩',
      'Outdoors': '户外',
      'Camp': '露营',
      'City': '城市',
      'Sail': '帆船',
      'Art': '艺术',
      'Photo': '摄影',
      'Games': '游戏',
      'Piano': '钢琴',
      'Garden': '园艺',
      'Movies': '电影',
      'Craft': '手工',
      'Dance': '跳舞',
      'Sing': '唱歌',
      'Puzzle': '拼图',
      'Nosmoking': '戒烟',
      'Noalcohol': '戒酒',
      'Lessphone': '少玩手机',
      'Nojunkfood': '不吃垃圾食品',
      'Nosugar': '戒糖',
      'LessTV': '少看电视',
      'Nosnooze': '不赖床',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => '设置';

  @override
  String get lookHeader => '外观';

  @override
  String get theme => '主题';

  @override
  String get themeNeonDark => '霓虹深色';

  @override
  String get glowColor => '霓虹色';

  @override
  String get preferencesHeader => '偏好设置';

  @override
  String get language => '语言';

  @override
  String get languageSystem => '跟随手机';

  @override
  String get weekStartsOn => '每周起始日';

  @override
  String get reminders => '提醒';

  @override
  String get remindersOff => '所有习惯均已关闭';

  @override
  String get remindersBlocked => '通知已被阻止。点按以允许。';

  @override
  String get remindersInexact => '最多可能晚一小时。点按以准时提醒。';

  @override
  String get remindersOn => '按每个习惯的时间在这部手机上提醒';

  @override
  String get celebrations => '庆祝效果';

  @override
  String get celebrationsBody => '完成所有习惯时为你喝彩';

  @override
  String get yourDataHeader => '你的数据';

  @override
  String get archivedHabits => '已归档的习惯';

  @override
  String addCount({required int count}) {
    return '添加 $count 个';
  }

  @override
  String get eraseAll => '清除所有习惯';

  @override
  String get eraseAllTitle => '清除所有习惯？';

  @override
  String get eraseAllBody => '所有习惯及其历史记录都将从此设备上删除。';

  @override
  String get erase => '清除';

  @override
  String get archivedEmpty => '暂无归档。在习惯选项中归档，即可暂停习惯而不丢失历史记录。';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit，已归档。选项';
  }

  @override
  String get aboutHeader => '关于';

  @override
  String get version => '版本';

  @override
  String get backupHeader => '备份';

  @override
  String get cloudBackup => '云备份';

  @override
  String get backupUnsupported => '可在 Android 和 iPhone 应用中使用';

  @override
  String get connected => '已连接';

  @override
  String get backupOff => '已关闭。你的习惯仅保存在这部手机上。';

  @override
  String get connecting => '正在连接…';

  @override
  String get connect => '连接';

  @override
  String get disconnect => '断开连接';

  @override
  String disconnectTitle({required Object provider}) {
    return '断开与 $provider 的连接？';
  }

  @override
  String disconnectBody({required Object provider}) {
    return '自动备份将停止。上次的备份会保留在 $provider 中，之后仍可恢复。';
  }

  @override
  String get autoBackup => '自动备份';

  @override
  String get autoBackupOff => '仅在你点按“立即备份”时';

  @override
  String get autoBackupDaily => '打开应用时，若上次备份已超过一天';

  @override
  String get autoBackupWeekly => '打开应用时，若上次备份已超过一周';

  @override
  String get frequencyOff => '关闭';

  @override
  String get frequencyDaily => '每天';

  @override
  String get frequencyWeekly => '每周';

  @override
  String get backUpNow => '立即备份';

  @override
  String get backingUp => '正在备份…';

  @override
  String get noBackupYet => '尚无备份';

  @override
  String lastBackup({required Object when}) {
    return '上次备份：$when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date $time';
  }

  @override
  String get restoreFromBackup => '从备份恢复';

  @override
  String get restoreFromBackupBody => '将替换这部手机上的习惯';

  @override
  String get restoreTitle => '恢复备份？';

  @override
  String restoreBody({required Object when}) {
    return '$when 的备份将替换这部手机上的所有习惯和设置。';
  }

  @override
  String connectedTo({required Object provider}) {
    return '已连接到 $provider。';
  }

  @override
  String get disconnectedNotice => '已断开连接。你的备份仍然保留。';

  @override
  String backedUpTo({required Object provider}) {
    return '已备份到 $provider。';
  }

  @override
  String noBackupIn({required Object provider}) {
    return '$provider 中还没有备份。';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已从备份恢复 $count 个习惯。',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed => '备份出了点问题。请重试。';

  @override
  String get backupAccessDenied => '未获得 Google Drive 的访问权限。';

  @override
  String get backupSignInCancelled => '已取消登录 Google。';

  @override
  String get backupSignInFailed => '无法登录 Google。';

  @override
  String get backupSignInAgain => 'Google Drive 需要你重新登录。请打开“设置”，然后点按“立即备份”。';

  @override
  String get backupOffline => '无法连接到 Google Drive。请检查网络后重试。';

  @override
  String get backupStorageFull => '你的 Google 存储空间已满。';

  @override
  String get backupRefused => 'Google Drive 拒绝了访问。请在“设置”中断开连接，然后重新连接。';

  @override
  String get backupServerProblem => 'Google Drive 出现问题。请稍后再试。';

  @override
  String get backupICloudOff =>
      'iCloud 已关闭。请在 iPhone 的“设置”App 中登录 iCloud 并打开 iCloud 云盘。';

  @override
  String get backupICloudProblem => 'iCloud 出现问题。请稍后再试。';

  @override
  String get backupNotOurs => '这不是 Neon Habit Tracker 的备份。';

  @override
  String get backupNewerVersion => '此备份由更新版本的应用创建。请更新应用后再恢复。';

  @override
  String get backupDamaged => '备份文件已损坏。';

  @override
  String get ringOnTimeTitle => '准时提醒？';

  @override
  String get ringOnTimeBody =>
      '要在你选择的那一分钟准时提醒，Android 需要你允许 Neon 设置闹钟和提醒。否则提醒最多可能晚一小时。';

  @override
  String get notNow => '暂不';

  @override
  String get allow => '允许';

  @override
  String get channelName => '习惯提醒';

  @override
  String get channelDescription => '在你为每个习惯设定的时间提醒';

  @override
  String get reminderQuit => '继续坚持。完成今天的打卡吧。';

  @override
  String reminderAmount({required Object amount}) {
    return '该完成 $amount 了。点按记录。';
  }

  @override
  String get reminderCheckIn => '该打卡了。别让连续打卡中断。';

  @override
  String get updateTapToCheck => '点按检查更新';

  @override
  String get updateChecking => '正在检查更新…';

  @override
  String get updateLatest => '已是最新版本';

  @override
  String get updateAvailable => '有可用更新。点按更新。';

  @override
  String updateVersionOut({required Object version}) {
    return '$version 版已发布。点按更新。';
  }

  @override
  String get updateDownloading => '正在下载更新…';

  @override
  String get updateDownloaded => '更新已下载。点按重启。';

  @override
  String get updateFailed => '更新未完成。点按重试。';

  @override
  String get updateFailedSnack => '更新未完成。你可以在“设置”中重试。';

  @override
  String get updateReadyTitle => '更新已就绪';

  @override
  String get updateReadyBody => 'Neon 新版本已下载。重启即可完成安装。你的习惯不会受到任何影响。';

  @override
  String get restartNow => '立即重启';

  @override
  String get updateNeededTitle => '需要更新';

  @override
  String get updateNeededBody => '此版本的 Neon 需要一项重要修复。请更新以继续记录习惯。你的习惯不会受到任何影响。';

  @override
  String get update => '更新';

  @override
  String get newVersionTitle => '有新版本';

  @override
  String get newVersionBody => 'Neon 新版本已发布，包含修复和改进。现在更新，或先继续使用，稍后再更新。';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'Neon $version 已发布，包含修复和改进。现在更新，或先继续使用，稍后再更新。';
  }

  @override
  String get later => '稍后';
}
