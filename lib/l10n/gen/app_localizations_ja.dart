// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get navToday => '今日';

  @override
  String get navWeek => '週間';

  @override
  String get navInsights => '分析';

  @override
  String get navSettings => '設定';

  @override
  String get addHabit => '習慣を追加';

  @override
  String get undo => '元に戻す';

  @override
  String get cancel => 'キャンセル';

  @override
  String get save => '保存';

  @override
  String get add => '追加';

  @override
  String get back => '戻る';

  @override
  String get close => '閉じる';

  @override
  String get today => '今日';

  @override
  String get yesterday => '昨日';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count週間',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countか月',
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
      'hr': '時間',
      'min': '分',
      'km': 'km',
      'mi': 'マイル',
      'pages': 'ページ',
      'glasses': '杯',
      'reps': '回',
      'kcal': 'kcal',
      'words': '語',
      'steps': '歩',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · 編集中';
  }

  @override
  String get backToToday => '今日に戻る';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '継続中の最長連続記録、$count日',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => '今日の進捗リング';

  @override
  String doneOfTotal({required int done, required int total}) {
    return '$done/$total 完了';
  }

  @override
  String get onlyMonthlyHint => '月間目標は、下の今月の進捗に反映されます。';

  @override
  String get addHabitHint => '習慣を追加して始めましょう。';

  @override
  String get allDone => 'すべて完了。今夜も連続記録は安泰です。';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'あと$count件で、連続記録の灯を守れます。',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'すべて';

  @override
  String get filterQuitting => 'やめる習慣';

  @override
  String thisMonthHeader({required Object month}) {
    return '今月 · $month';
  }

  @override
  String get monthlyNotToday => '月間目標は今日の進捗に含まれません。';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return '今週 $done/$goal';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return '今月 $done/$goal';
  }

  @override
  String get quittingStart => 'やめる習慣 · 今日から開始';

  @override
  String quittingDay({required int count}) {
    return 'やめる習慣 · $count日継続中';
  }

  @override
  String get startStreak => '今日から連続記録を始めよう';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日連続',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '「$habit」$month分は完了';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return '「$habit」に$amountを追加';
  }

  @override
  String markHabitDone({required Object habit}) {
    return '「$habit」を完了にする';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return '「$habit」を未完了にする';
  }

  @override
  String get openInsights => '分析を開く';

  @override
  String get logAmount => '数値を記録';

  @override
  String get habitOptions => '習慣のオプション';

  @override
  String doneHeader({required int count}) {
    return '完了 · $count';
  }

  @override
  String get hide => '隠す';

  @override
  String get show => '表示';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return '$month分は完了 · 記録日：$date';
  }

  @override
  String monthMetaDays({
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$month分は完了 · $done/$goal日';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '「$habit」の$month分は完了です。記録日：$date。';
  }

  @override
  String monthDoneDays({
    required Object habit,
    required Object month,
    required int done,
    required int goal,
  }) {
    return '「$habit」の$month分は完了です。$done/$goal日を記録しました。';
  }

  @override
  String showDate({required Object date}) {
    return '$dateを表示';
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
    return '$habit：我慢できた日として記録しました';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit：我慢できた日として記録しました（$date）';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit：我慢できた日の記録を取り消しました';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit：我慢できた日の記録を取り消しました（$date）';
  }

  @override
  String markedDone({required Object habit}) {
    return '「$habit」を完了にしました';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '「$habit」を完了にしました（$date）';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '「$habit」を未完了にしました';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '「$habit」を未完了にしました（$date）';
  }

  @override
  String get noHabits => '習慣はまだありません';

  @override
  String get noHabitsBody =>
      '良い習慣を身につける。悪い習慣をやめる。チェックや数値で記録して、連続記録の灯をともし続けましょう。';

  @override
  String get createAHabit => '習慣を作成';

  @override
  String get loadSamples => 'サンプルの習慣を読み込む';

  @override
  String get days => '日付';

  @override
  String get thisWeek => '今週';

  @override
  String get lastWeek => '先週';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count週間前',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => '前の週';

  @override
  String get nextWeek => '次の週';

  @override
  String get weekScoreSoFar => '今週のここまでのスコア';

  @override
  String get weekScore => '週間スコア';

  @override
  String checkInsHit({required int hits, required int total}) {
    return 'チェックイン $hits/$total 達成';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り$count日',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty => '習慣がここに1行ずつ表示されます。';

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
    return '$done/$goal · 週間目標';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '$done/7日';
  }

  @override
  String get legendDone => '完了';

  @override
  String get legendPartial => '一部完了';

  @override
  String get legendMissed => '未達成';

  @override
  String get legendUpcoming => '予定';

  @override
  String get legendMonthDone => '月間達成';

  @override
  String get stateDone => '完了';

  @override
  String get stateNotDone => '未完了';

  @override
  String get statePartlyDone => '一部完了';

  @override
  String get stateUpcoming => '予定';

  @override
  String stateDoneForMonth({required Object month}) {
    return '$month分は完了';
  }

  @override
  String get stateHasNote => 'メモあり';

  @override
  String get tapToClear => 'タップして消去';

  @override
  String get tapToLog => 'タップして記録';

  @override
  String get insightsHeader => '分析';

  @override
  String get insightsEmpty => 'まだ表示する内容がありません';

  @override
  String get insightsEmptyBody => '習慣を記録すると、連続記録や傾向、調子の良い曜日が表示されます。';

  @override
  String get openTimeline => 'タイムラインを開く';

  @override
  String get streakUnitDay => '日\n連続';

  @override
  String get streakUnitWeek => '週\n連続';

  @override
  String get streakUnitMonth => 'か月\n連続';

  @override
  String get bestStreak => '最長連続記録';

  @override
  String get runningSince => '開始日';

  @override
  String get completion => '達成率';

  @override
  String get thisMonth => '今月';

  @override
  String get allTime => '全期間';

  @override
  String get completionTrend => '達成率の推移';

  @override
  String rangeDays({required int count}) {
    return '$count日';
  }

  @override
  String trendLabel({required int count}) {
    return '過去$count日間の達成率の推移';
  }

  @override
  String get last20Weeks => '過去20週間';

  @override
  String get tapDayToEdit => '日をタップして編集';

  @override
  String get heatmapLabel => '過去20週間の達成ヒートマップ';

  @override
  String get bestDays => '調子の良い曜日';

  @override
  String bestDayWins({required Object weekday}) {
    return '$weekdayが絶好調';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday、$percentパーセント';
  }

  @override
  String get streakHistory => '連続記録の履歴';

  @override
  String get noStreaks => '連続記録はまだありません。まずは1日から始めましょう。';

  @override
  String sinceToday({required Object date}) {
    return '$date – 今日';
  }

  @override
  String shortDays({required int count}) {
    return '$count日';
  }

  @override
  String shortWeeks({required int count}) {
    return '$count週';
  }

  @override
  String shortMonths({required int count}) {
    return '$countか月';
  }

  @override
  String get timeline => 'タイムライン';

  @override
  String get logValue => '数値を記録';

  @override
  String get editHabit => '習慣を編集';

  @override
  String get restore => '復元';

  @override
  String get archive => 'アーカイブ';

  @override
  String get delete => '削除';

  @override
  String deleteTitle({required Object habit}) {
    return '「$habit」を削除しますか？';
  }

  @override
  String get deleteBody => '履歴もすべて削除されます。アーカイブなら履歴は残ります。';

  @override
  String get timelineHeader => 'タイムライン';

  @override
  String noteFor({required Object date}) {
    return '$dateのメモ';
  }

  @override
  String editNoteFor({required Object date}) {
    return '$dateのメモを編集';
  }

  @override
  String get howDidItGo => 'どうでしたか？';

  @override
  String get markDone => '完了にする';

  @override
  String get markNotDone => '未完了にする';

  @override
  String get editNote => 'メモを編集';

  @override
  String get addNote => 'メモを追加';

  @override
  String get removeNote => 'メモを削除';

  @override
  String get habitNotFound => '習慣が見つかりません';

  @override
  String get showEarlier => '以前の月を表示';

  @override
  String get addNoteToday => '今日のメモを追加';

  @override
  String get note => 'メモ';

  @override
  String noteLabel({required Object note}) {
    return 'メモ：$note';
  }

  @override
  String get streak => '連続記録';

  @override
  String get daysDone => '完了日数';

  @override
  String get timelineHint => '日をタップすると完了・取り消しができます。長押しでメモを追加できます。';

  @override
  String get timelineHintValues => '日をタップすると完了・取り消しができます。長押しでメモと数値を追加できます。';

  @override
  String monthDoneCount({required int count}) {
    return '$count日完了';
  }

  @override
  String get habitStarted => '習慣を開始';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日連続達成！',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count週連続達成！',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countか月連続達成！',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestoneこの調子で続けましょう。';
  }

  @override
  String targetLine({required Object amount}) {
    return '目標 $amount';
  }

  @override
  String get enterValue => '数値を入力';

  @override
  String get liveTimer => 'ライブタイマー';

  @override
  String get quickAdd => 'クイック追加';

  @override
  String get hitTarget => '目標まで追加';

  @override
  String get noteHeader => 'メモ';

  @override
  String get noteHint => 'どうでしたか？（任意）';

  @override
  String get monthlyGoal => '月間目標';

  @override
  String get weeklyGoal => '週間目標';

  @override
  String get currentStreak => '現在の連続記録';

  @override
  String doneOfDays({required int done, required int goal}) {
    return '$done/$goal日';
  }

  @override
  String saveAmount({required Object amount}) {
    return '$amountを保存';
  }

  @override
  String subtractAmount({required Object amount}) {
    return '$amount減らす';
  }

  @override
  String addAmount({required Object amount}) {
    return '$amountを追加';
  }

  @override
  String get noTarget => '1日の目標なし';

  @override
  String percentOfTarget({required Object percent}) {
    return '今日の目標の$percent%';
  }

  @override
  String amountToGo({required Object amount}) {
    return 'あと$amount';
  }

  @override
  String get targetReached => '目標達成';

  @override
  String get timerOnlyTime => 'ライブタイマーは、分または時間で測る習慣に使えます。';

  @override
  String get pause => '一時停止';

  @override
  String get start => '開始';

  @override
  String get resume => '再開';

  @override
  String get addToLog => '記録に追加';

  @override
  String quickAddAmount({required Object amount}) {
    return '$amountをクイック追加';
  }

  @override
  String get target => '目標';

  @override
  String fillToTarget({required Object amount}) {
    return '目標まで追加、$amount';
  }

  @override
  String get clear => '消去';

  @override
  String get clearToZero => 'ゼロに戻す';

  @override
  String typeAmount({required Object unit}) {
    return '数値を入力（$unit）';
  }

  @override
  String get noteOptional => 'メモ（任意）';

  @override
  String get timerAndMore => 'タイマーなど';

  @override
  String get options => 'オプション';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'ステップ $step/$total';
  }

  @override
  String get continueButton => '続ける';

  @override
  String get saveChanges => '変更を保存';

  @override
  String get createHabit => '習慣を作成';

  @override
  String get whatTracking => '何を記録しますか？';

  @override
  String get whatTrackingBody => '何をもって1日の完了とするかを選びます。あとで変更できます。';

  @override
  String get typeTick => 'チェック';

  @override
  String get typeTickBody => 'できたかどうかを1日1回';

  @override
  String get typeMeasurable => '数値';

  @override
  String get typeMeasurableBody => '時間、距離、ページ数、回数などの数値を記録';

  @override
  String get direction => '習慣のタイプ';

  @override
  String get buildIt => '身につける';

  @override
  String get quitIt => 'やめる';

  @override
  String get buildBody => '続けたい良い習慣。完了した日ごとに連続記録が伸びます。';

  @override
  String get quitBody => 'やめたい習慣。我慢できた日ごとに連続記録が伸び、またやってしまうとリセットされます。';

  @override
  String get makeItYours => '自分らしくアレンジ';

  @override
  String get makeItYoursBody => 'ひと目でわかる名前、アイコン、ネオンカラーを選びましょう。';

  @override
  String get nameHeader => '名前';

  @override
  String get nameHint => '例：朝ラン';

  @override
  String get iconHeader => 'アイコン';

  @override
  String iconLabel({required Object icon}) {
    return '$iconのアイコン';
  }

  @override
  String get glowHeader => 'ネオンカラー';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'ライム',
      'Cyan': 'シアン',
      'Pink': 'ピンク',
      'Violet': 'バイオレット',
      'Orange': 'オレンジ',
      'Yellow': 'イエロー',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => 'どうやって測りますか？';

  @override
  String get howOften => '頻度は？';

  @override
  String get unitHeader => '単位';

  @override
  String get customUnit => 'カスタム単位';

  @override
  String get customUnitHint => '例：周';

  @override
  String get custom => 'カスタム';

  @override
  String get dailyTargetHeader => '1日の目標（任意）';

  @override
  String get noTargetHint => '空欄の場合、数値を記録すれば完了になります。';

  @override
  String get goalHeader => '目標';

  @override
  String get everyDay => '毎日';

  @override
  String get weekly => '毎週';

  @override
  String get monthly => '毎月';

  @override
  String get fewerDaysWeek => '週の日数を減らす';

  @override
  String get fewerDaysMonth => '月の日数を減らす';

  @override
  String get moreDaysWeek => '週の日数を増やす';

  @override
  String get moreDaysMonth => '月の日数を増やす';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '日 / 週',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '日 / 月',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '週に$count日チェックします。休みの日があっても連続記録は途切れません。',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '月に$count日チェックします。休みの日があっても連続記録は途切れません。',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '週に$count日、目標を達成します。休みの日があっても連続記録は途切れません。',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '月に$count日、目標を達成します。休みの日があっても連続記録は途切れません。',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => '生活にどう取り入れますか？';

  @override
  String get categoryHeader => 'カテゴリ';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'フィットネス',
      'Health': '健康',
      'Nutrition': '栄養',
      'Study': '勉強',
      'Work': '仕事',
      'Music': '音楽',
      'Art': 'アート',
      'Finances': 'お金',
      'Social': '交流',
      'Morning': '朝',
      'Evening': '夜',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => '新しいカテゴリ';

  @override
  String get newCategoryHint => '例：マインドフルネス';

  @override
  String get remindMe => 'リマインドする';

  @override
  String get remindMeBody => '選んだ時刻にお知らせします';

  @override
  String get reminder => 'リマインダー';

  @override
  String reminderTime({required Object time}) {
    return 'リマインダーの時刻、$time。変更';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'フィットネス',
      'Health': '健康',
      'Mind': 'こころ',
      'Learn': '学び',
      'Work': '仕事',
      'Money': 'お金',
      'Food': '食事',
      'Home': '家',
      'Social': '交流',
      'Travel': '旅行',
      'Hobbies': '趣味',
      'Quit': 'やめる',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'ランニング',
      'Gym': 'ジム',
      'Read': '読書',
      'Water': '水',
      'Music': '音楽',
      'Sleep': '睡眠',
      'Heart': 'ハート',
      'Energy': 'エネルギー',
      'Focus': '集中',
      'Fire': '炎',
      'Quit': 'やめる',
      'Money': 'お金',
      'Walk': 'ウォーキング',
      'Cycle': 'サイクリング',
      'Swim': '水泳',
      'Yoga': 'ヨガ',
      'Hike': 'ハイキング',
      'Sports': 'スポーツ',
      'Tennis': 'テニス',
      'Basketball': 'バスケットボール',
      'Martialarts': '武道',
      'Stretch': 'ストレッチ',
      'Meds': '薬',
      'Vitamins': 'ビタミン',
      'Weighin': '体重測定',
      'Hygiene': '衛生',
      'Sunlight': '日光浴',
      'Checkup': '健康診断',
      'Skincare': 'スキンケア',
      'Rest': '休息',
      'Meditate': '瞑想',
      'Journal': '日記',
      'Gratitude': '感謝',
      'Mood': '気分',
      'Breathe': '呼吸',
      'Pray': '祈り',
      'Study': '勉強',
      'Language': '語学',
      'Code': 'プログラミング',
      'Podcast': 'ポッドキャスト',
      'Idea': 'アイデア',
      'Science': '科学',
      'Write': '執筆',
      'Work': '仕事',
      'Tasks': 'タスク',
      'Inbox': '受信トレイ',
      'Plan': '計画',
      'Timer': 'タイマー',
      'Desk': 'デスクワーク',
      'Goal': '目標',
      'Save': '貯金',
      'Budget': '予算',
      'Invest': '投資',
      'Nospend': 'お金を使わない',
      'Bills': '支払い',
      'Eatwell': '健康的な食事',
      'Cook': '料理',
      'Veggies': '野菜',
      'Fruit': '果物',
      'Breakfast': '朝食',
      'Coffee': 'コーヒー',
      'Tea': 'お茶',
      'Mealprep': '作り置き',
      'Clean': '掃除',
      'Laundry': '洗濯',
      'Dishes': '皿洗い',
      'Makebed': 'ベッドメイク',
      'Plants': '植物',
      'Pet': 'ペット',
      'Chores': '家事',
      'Recycle': 'リサイクル',
      'Family': '家族',
      'Friends': '友達',
      'Call': '電話',
      'Message': 'メッセージ',
      'Kids': '子ども',
      'Datenight': 'デート',
      'Gift': 'プレゼント',
      'Volunteer': 'ボランティア',
      'Travel': '旅行',
      'Drive': '運転',
      'Train': '電車',
      'Commute': '通勤',
      'Explore': '探検',
      'Luggage': '荷物',
      'Map': '地図',
      'Beach': 'ビーチ',
      'Outdoors': 'アウトドア',
      'Camp': 'キャンプ',
      'City': '街',
      'Sail': 'ヨット',
      'Art': 'アート',
      'Photo': '写真',
      'Games': 'ゲーム',
      'Piano': 'ピアノ',
      'Garden': 'ガーデニング',
      'Movies': '映画',
      'Craft': 'ハンドメイド',
      'Dance': 'ダンス',
      'Sing': '歌',
      'Puzzle': 'パズル',
      'Nosmoking': '禁煙',
      'Noalcohol': '禁酒',
      'Lessphone': 'スマホを減らす',
      'Nojunkfood': 'ジャンクフードなし',
      'Nosugar': '砂糖なし',
      'LessTV': 'テレビを減らす',
      'Nosnooze': '二度寝しない',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => '設定';

  @override
  String get lookHeader => '外観';

  @override
  String get theme => 'テーマ';

  @override
  String get themeNeonDark => 'ネオンダーク';

  @override
  String get glowColor => 'ネオンカラー';

  @override
  String get preferencesHeader => '環境設定';

  @override
  String get language => '言語';

  @override
  String get languageSystem => '端末と同じ';

  @override
  String get weekStartsOn => '週の始まり';

  @override
  String get reminders => 'リマインダー';

  @override
  String get remindersOff => 'すべての習慣でオフ';

  @override
  String get remindersBlocked => '通知がブロックされています。タップして許可。';

  @override
  String get remindersInexact => '最大1時間遅れることがあります。タップして時刻どおりに。';

  @override
  String get remindersOn => '習慣ごとの時刻にこの端末でお知らせ';

  @override
  String get celebrations => 'お祝い演出';

  @override
  String get celebrationsBody => 'すべての習慣が完了するとお祝いします';

  @override
  String get yourDataHeader => 'データ';

  @override
  String get archivedHabits => 'アーカイブした習慣';

  @override
  String addCount({required int count}) {
    return '$count件追加';
  }

  @override
  String get eraseAll => 'すべての習慣を消去';

  @override
  String get eraseAllTitle => 'すべての習慣を消去しますか？';

  @override
  String get eraseAllBody => 'すべての習慣と履歴がこの端末から削除されます。';

  @override
  String get erase => '消去';

  @override
  String get archivedEmpty =>
      'アーカイブした習慣はありません。習慣のオプションからアーカイブすると、履歴を残したまま休止できます。';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit、アーカイブ済み。オプション';
  }

  @override
  String get aboutHeader => 'このアプリについて';

  @override
  String get version => 'バージョン';

  @override
  String get backupHeader => 'バックアップ';

  @override
  String get cloudBackup => 'クラウドバックアップ';

  @override
  String get backupUnsupported => 'AndroidとiPhoneのアプリで利用できます';

  @override
  String get connected => '接続済み';

  @override
  String get backupOff => 'オフ。習慣はこの端末だけに保存されます。';

  @override
  String get connecting => '接続中…';

  @override
  String get connect => '接続';

  @override
  String get disconnect => '接続を解除';

  @override
  String disconnectTitle({required Object provider}) {
    return '$providerとの接続を解除しますか？';
  }

  @override
  String disconnectBody({required Object provider}) {
    return '自動バックアップが停止します。最後のバックアップは$providerに残るため、あとで復元できます。';
  }

  @override
  String get autoBackup => '自動バックアップ';

  @override
  String get autoBackupOff => '「今すぐバックアップ」をタップしたときのみ';

  @override
  String get autoBackupDaily => 'アプリを開いたとき、前回のバックアップから1日以上経っていれば実行';

  @override
  String get autoBackupWeekly => 'アプリを開いたとき、前回のバックアップから1週間以上経っていれば実行';

  @override
  String get frequencyOff => 'オフ';

  @override
  String get frequencyDaily => '毎日';

  @override
  String get frequencyWeekly => '毎週';

  @override
  String get backUpNow => '今すぐバックアップ';

  @override
  String get backingUp => 'バックアップ中…';

  @override
  String get noBackupYet => 'バックアップはまだありません';

  @override
  String lastBackup({required Object when}) {
    return '前回のバックアップ：$when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date $time';
  }

  @override
  String get restoreFromBackup => 'バックアップから復元';

  @override
  String get restoreFromBackupBody => 'この端末の習慣を置き換えます';

  @override
  String get restoreTitle => 'バックアップを復元しますか？';

  @override
  String restoreBody({required Object when}) {
    return 'この端末のすべての習慣と設定が、$whenのバックアップに置き換わります。';
  }

  @override
  String connectedTo({required Object provider}) {
    return '$providerに接続しました。';
  }

  @override
  String get disconnectedNotice => '接続を解除しました。バックアップは残っています。';

  @override
  String backedUpTo({required Object provider}) {
    return '$providerにバックアップしました。';
  }

  @override
  String noBackupIn({required Object provider}) {
    return '$providerにはまだバックアップがありません。';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'バックアップから$count件の習慣を復元しました。',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed => 'バックアップで問題が発生しました。もう一度お試しください。';

  @override
  String get backupAccessDenied => 'Google Driveへのアクセスが許可されませんでした。';

  @override
  String get backupSignInCancelled => 'Googleへのログインがキャンセルされました。';

  @override
  String get backupSignInFailed => 'Googleにログインできませんでした。';

  @override
  String get backupSignInAgain =>
      'Google Driveへの再ログインが必要です。「設定」を開いて「今すぐバックアップ」をタップしてください。';

  @override
  String get backupOffline => 'Google Driveに接続できませんでした。通信状況を確認して、もう一度お試しください。';

  @override
  String get backupStorageFull => 'Googleの保存容量がいっぱいです。';

  @override
  String get backupRefused =>
      'Google Driveへのアクセスが拒否されました。「設定」で接続を解除し、もう一度接続してください。';

  @override
  String get backupServerProblem => 'Google Driveで問題が発生しました。しばらくしてからお試しください。';

  @override
  String get backupICloudOff =>
      'iCloudがオフです。iPhoneの「設定」アプリでiCloudにサインインし、iCloud Driveをオンにしてください。';

  @override
  String get backupICloudProblem => 'iCloudで問題が発生しました。しばらくしてからお試しください。';

  @override
  String get backupNotOurs => 'これはNeon Habit Trackerのバックアップではありません。';

  @override
  String get backupNewerVersion =>
      'このバックアップは新しいバージョンのアプリで作成されています。復元するにはアプリを更新してください。';

  @override
  String get backupDamaged => 'バックアップファイルが破損しています。';

  @override
  String get ringOnTimeTitle => '時刻どおりに通知しますか？';

  @override
  String get ringOnTimeBody =>
      '選んだ時刻ちょうどに通知するには、AndroidでNeonに「アラームとリマインダー」を許可する必要があります。許可しない場合、最大1時間遅れることがあります。';

  @override
  String get notNow => '今はしない';

  @override
  String get allow => '許可';

  @override
  String get channelName => '習慣のリマインダー';

  @override
  String get channelDescription => '習慣ごとに設定した時刻にお知らせします';

  @override
  String get reminderQuit => 'その調子です。今日のチェックインをしましょう。';

  @override
  String reminderAmount({required Object amount}) {
    return '$amountの時間です。タップして記録しましょう。';
  }

  @override
  String get reminderCheckIn => 'チェックインの時間です。連続記録を伸ばしましょう。';

  @override
  String get updateTapToCheck => 'タップしてアップデートを確認';

  @override
  String get updateChecking => 'アップデートを確認中…';

  @override
  String get updateLatest => '最新バージョンです';

  @override
  String get updateAvailable => 'アップデートがあります。タップして更新。';

  @override
  String updateVersionOut({required Object version}) {
    return 'バージョン$versionが公開されました。タップして更新。';
  }

  @override
  String get updateDownloading => 'アップデートをダウンロード中…';

  @override
  String get updateDownloaded => 'ダウンロードが完了しました。タップして再起動。';

  @override
  String get updateFailed => 'アップデートが完了しませんでした。タップして再試行。';

  @override
  String get updateFailedSnack => 'アップデートが完了しませんでした。「設定」からもう一度お試しください。';

  @override
  String get updateReadyTitle => 'アップデートの準備完了';

  @override
  String get updateReadyBody =>
      'Neonの新しいバージョンをダウンロードしました。再起動するとインストールが完了します。習慣はそのまま残ります。';

  @override
  String get restartNow => '今すぐ再起動';

  @override
  String get updateNeededTitle => 'アップデートが必要です';

  @override
  String get updateNeededBody =>
      'このバージョンのNeonには重要な修正が必要です。習慣の記録を続けるには更新してください。習慣はそのまま残ります。';

  @override
  String get update => '更新';

  @override
  String get newVersionTitle => '新しいバージョンがあります';

  @override
  String get newVersionBody =>
      '修正と改善を加えたNeonの新しいバージョンが公開されました。今すぐ更新するか、このまま使ってあとで更新できます。';

  @override
  String newVersionNamedBody({required Object version}) {
    return '修正と改善を加えたNeon $versionが公開されました。今すぐ更新するか、このまま使ってあとで更新できます。';
  }

  @override
  String get later => 'あとで';
}
