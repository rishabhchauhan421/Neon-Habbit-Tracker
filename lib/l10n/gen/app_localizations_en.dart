// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navToday => 'Today';

  @override
  String get navWeek => 'Week';

  @override
  String get navInsights => 'Insights';

  @override
  String get navSettings => 'Settings';

  @override
  String get addHabit => 'Add a habit';

  @override
  String get undo => 'Undo';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get add => 'Add';

  @override
  String get back => 'Back';

  @override
  String get close => 'Close';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks',
      one: '1 week',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
      one: '1 month',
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
      'hr': 'hr',
      'min': 'min',
      'km': 'km',
      'mi': 'mi',
      'pages': 'pages',
      'glasses': 'glasses',
      'reps': 'reps',
      'kcal': 'kcal',
      'words': 'words',
      'steps': 'steps',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · EDITING';
  }

  @override
  String get backToToday => 'Back to today';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Longest active streak, $count days',
      one: 'Longest active streak, 1 day',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => 'Today\'s progress ring';

  @override
  String doneOfTotal({required int done, required int total}) {
    return '$done of $total done';
  }

  @override
  String get onlyMonthlyHint => 'Monthly goals count toward the month, below.';

  @override
  String get addHabitHint => 'Add a habit to get started.';

  @override
  String get allDone => 'All done. Every streak is safe tonight.';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count habits left to keep your streaks lit.',
      one: '1 habit left to keep your streaks lit.',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'All';

  @override
  String get filterQuitting => 'Quitting';

  @override
  String thisMonthHeader({required Object month}) {
    return 'THIS MONTH · $month';
  }

  @override
  String get monthlyNotToday =>
      'Monthly goals don\'t count toward today\'s progress.';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return '$done of $goal this week';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return '$done of $goal this month';
  }

  @override
  String get quittingStart => 'Quitting · start today';

  @override
  String quittingDay({required int count}) {
    return 'Quitting · day $count clean';
  }

  @override
  String get startStreak => 'Start a streak today';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-day streak',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '$habit is done for $month';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return 'Add $amount to $habit';
  }

  @override
  String markHabitDone({required Object habit}) {
    return 'Mark $habit done';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return 'Mark $habit not done';
  }

  @override
  String get openInsights => 'Open insights';

  @override
  String get logAmount => 'Log an amount';

  @override
  String get habitOptions => 'Habit options';

  @override
  String doneHeader({required int count}) {
    return 'DONE · $count';
  }

  @override
  String get hide => 'Hide';

  @override
  String get show => 'Show';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return 'Done for $month · logged $date';
  }

  @override
  String monthMetaDays({
    required Object month,
    required int done,
    required int goal,
  }) {
    return 'Done for $month · $done of $goal days';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '$habit is done for $month. Logged $date.';
  }

  @override
  String monthDoneDays({
    required Object habit,
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$habit is done for $month. $done of $goal days logged.';
  }

  @override
  String showDate({required Object date}) {
    return 'Show $date';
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
    return '$habit: $amount for $date';
  }

  @override
  String cleanLogged({required Object habit}) {
    return '$habit: clean day logged';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit: clean day logged for $date';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit: clean day removed';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit: clean day removed for $date';
  }

  @override
  String markedDone({required Object habit}) {
    return '$habit marked done';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '$habit marked done for $date';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '$habit marked not done';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '$habit marked not done for $date';
  }

  @override
  String get noHabits => 'No habits yet';

  @override
  String get noHabitsBody =>
      'Build a routine or quit a pattern. Tick it off or log a number, and keep the streak lit.';

  @override
  String get createAHabit => 'Create a habit';

  @override
  String get loadSamples => 'Load sample habits';

  @override
  String get days => 'Days';

  @override
  String get thisWeek => 'THIS WEEK';

  @override
  String get lastWeek => 'LAST WEEK';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count WEEKS AGO',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => 'Previous week';

  @override
  String get nextWeek => 'Next week';

  @override
  String get weekScoreSoFar => 'Week score so far';

  @override
  String get weekScore => 'Week score';

  @override
  String checkInsHit({required int hits, required int total}) {
    return '$hits of $total check-ins hit';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty => 'Your habits show up here, one row per habit.';

  @override
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  }) {
    return '$done of $goal in $month';
  }

  @override
  String doneOfWeeklyGoal({required int done, required int goal}) {
    return '$done of $goal · weekly goal';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '$done of 7 days';
  }

  @override
  String get legendDone => 'Done';

  @override
  String get legendPartial => 'Partial';

  @override
  String get legendMissed => 'Missed';

  @override
  String get legendUpcoming => 'Upcoming';

  @override
  String get legendMonthDone => 'Month done';

  @override
  String get stateDone => 'done';

  @override
  String get stateNotDone => 'not done';

  @override
  String get statePartlyDone => 'partly done';

  @override
  String get stateUpcoming => 'upcoming';

  @override
  String stateDoneForMonth({required Object month}) {
    return 'done for $month';
  }

  @override
  String get stateHasNote => 'has a note';

  @override
  String get tapToClear => 'Tap to clear';

  @override
  String get tapToLog => 'Tap to log';

  @override
  String get insightsHeader => 'INSIGHTS';

  @override
  String get insightsEmpty => 'Nothing to show yet';

  @override
  String get insightsEmptyBody =>
      'Streaks, trends and your best days appear once you track a habit.';

  @override
  String get openTimeline => 'Open timeline';

  @override
  String get streakUnitDay => 'day\nstreak';

  @override
  String get streakUnitWeek => 'week\nstreak';

  @override
  String get streakUnitMonth => 'month\nstreak';

  @override
  String get bestStreak => 'Best streak';

  @override
  String get runningSince => 'Running since';

  @override
  String get completion => 'Completion';

  @override
  String get thisMonth => 'This month';

  @override
  String get allTime => 'All time';

  @override
  String get completionTrend => 'Completion trend';

  @override
  String rangeDays({required int count}) {
    return '${count}d';
  }

  @override
  String trendLabel({required int count}) {
    return 'Completion trend over the last $count days';
  }

  @override
  String get last20Weeks => 'Last 20 weeks';

  @override
  String get tapDayToEdit => 'Tap a day to edit';

  @override
  String get heatmapLabel => 'Completion heatmap for the last 20 weeks';

  @override
  String get bestDays => 'Best days';

  @override
  String bestDayWins({required Object weekday}) {
    return '$weekday wins';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday, $percent percent';
  }

  @override
  String get streakHistory => 'Streak history';

  @override
  String get noStreaks => 'No streaks yet. One day is all it takes to start.';

  @override
  String sinceToday({required Object date}) {
    return '$date – today';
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
  String get logValue => 'Log a value';

  @override
  String get editHabit => 'Edit habit';

  @override
  String get restore => 'Restore';

  @override
  String get archive => 'Archive';

  @override
  String get delete => 'Delete';

  @override
  String deleteTitle({required Object habit}) {
    return 'Delete $habit?';
  }

  @override
  String get deleteBody =>
      'Its whole history goes with it. Archive keeps the history.';

  @override
  String get timelineHeader => 'TIMELINE';

  @override
  String noteFor({required Object date}) {
    return 'Note for $date';
  }

  @override
  String editNoteFor({required Object date}) {
    return 'Edit note for $date';
  }

  @override
  String get howDidItGo => 'How did it go?';

  @override
  String get markDone => 'Mark done';

  @override
  String get markNotDone => 'Mark not done';

  @override
  String get editNote => 'Edit note';

  @override
  String get addNote => 'Add note';

  @override
  String get removeNote => 'Remove note';

  @override
  String get habitNotFound => 'Habit not found';

  @override
  String get showEarlier => 'Show earlier months';

  @override
  String get addNoteToday => 'Add note for today';

  @override
  String get note => 'Note';

  @override
  String noteLabel({required Object note}) {
    return 'Note: $note';
  }

  @override
  String get streak => 'Streak';

  @override
  String get daysDone => 'Days done';

  @override
  String get timelineHint =>
      'Tap a day to mark it done or undo it. Long-press for notes.';

  @override
  String get timelineHintValues =>
      'Tap a day to mark it done or undo it. Long-press for notes and values.';

  @override
  String monthDoneCount({required int count}) {
    return '$count done';
  }

  @override
  String get habitStarted => 'Habit started';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-Day Streak!',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-Week Streak!',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-Month Streak!',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone Keep it going.';
  }

  @override
  String targetLine({required Object amount}) {
    return 'target $amount';
  }

  @override
  String get enterValue => 'Enter value';

  @override
  String get liveTimer => 'Live timer';

  @override
  String get quickAdd => 'QUICK ADD';

  @override
  String get hitTarget => 'Hit target';

  @override
  String get noteHeader => 'NOTE';

  @override
  String get noteHint => 'How did it go? (optional)';

  @override
  String get monthlyGoal => 'Monthly goal';

  @override
  String get weeklyGoal => 'Weekly goal';

  @override
  String get currentStreak => 'Current streak';

  @override
  String doneOfDays({required int done, required int goal}) {
    return '$done of $goal days';
  }

  @override
  String saveAmount({required Object amount}) {
    return 'Save $amount';
  }

  @override
  String subtractAmount({required Object amount}) {
    return 'Subtract $amount';
  }

  @override
  String addAmount({required Object amount}) {
    return 'Add $amount';
  }

  @override
  String get noTarget => 'No daily target';

  @override
  String percentOfTarget({required Object percent}) {
    return '$percent% of today\'s target';
  }

  @override
  String amountToGo({required Object amount}) {
    return '$amount to go';
  }

  @override
  String get targetReached => 'Target reached';

  @override
  String get timerOnlyTime =>
      'The live timer is for habits measured in minutes or hours.';

  @override
  String get pause => 'Pause';

  @override
  String get start => 'Start';

  @override
  String get resume => 'Resume';

  @override
  String get addToLog => 'Add to log';

  @override
  String quickAddAmount({required Object amount}) {
    return 'Add $amount, quick';
  }

  @override
  String get target => 'Target';

  @override
  String fillToTarget({required Object amount}) {
    return 'Fill to target, $amount';
  }

  @override
  String get clear => 'Clear';

  @override
  String get clearToZero => 'Clear to zero';

  @override
  String typeAmount({required Object unit}) {
    return 'Type an amount in $unit';
  }

  @override
  String get noteOptional => 'Note (optional)';

  @override
  String get timerAndMore => 'Timer & more';

  @override
  String get options => 'Options';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'Step $step of $total';
  }

  @override
  String get continueButton => 'Continue';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get createHabit => 'Create habit';

  @override
  String get whatTracking => 'What are you tracking?';

  @override
  String get whatTrackingBody =>
      'Pick how a day counts as done. You can change this later.';

  @override
  String get typeTick => 'Tick';

  @override
  String get typeTickBody => 'Done or not done, once a day';

  @override
  String get typeMeasurable => 'Measurable';

  @override
  String get typeMeasurableBody => 'Log a number: time, distance, pages, reps';

  @override
  String get direction => 'DIRECTION';

  @override
  String get buildIt => 'Build it';

  @override
  String get quitIt => 'Quit it';

  @override
  String get buildBody =>
      'A positive routine. Every completed day adds to your streak.';

  @override
  String get quitBody =>
      'A pattern you want to stop. Each day you resist adds to your streak; a relapse resets it.';

  @override
  String get makeItYours => 'Make it yours';

  @override
  String get makeItYoursBody =>
      'A name, an icon and a glow you will spot at a glance.';

  @override
  String get nameHeader => 'NAME';

  @override
  String get nameHint => 'e.g. Morning run';

  @override
  String get iconHeader => 'ICON';

  @override
  String iconLabel({required Object icon}) {
    return '$icon icon';
  }

  @override
  String get glowHeader => 'GLOW';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'Lime',
      'Cyan': 'Cyan',
      'Pink': 'Pink',
      'Violet': 'Violet',
      'Orange': 'Orange',
      'Yellow': 'Yellow',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => 'How do you measure it?';

  @override
  String get howOften => 'How often?';

  @override
  String get unitHeader => 'UNIT';

  @override
  String get customUnit => 'Custom unit';

  @override
  String get customUnitHint => 'e.g. laps';

  @override
  String get custom => 'Custom';

  @override
  String get dailyTargetHeader => 'DAILY TARGET (OPTIONAL)';

  @override
  String get noTargetHint => 'Leave empty and any logged value counts as done.';

  @override
  String get goalHeader => 'GOAL';

  @override
  String get everyDay => 'Every day';

  @override
  String get weekly => 'Weekly';

  @override
  String get monthly => 'Monthly';

  @override
  String get fewerDaysWeek => 'Fewer days per week';

  @override
  String get fewerDaysMonth => 'Fewer days per month';

  @override
  String get moreDaysWeek => 'More days per week';

  @override
  String get moreDaysMonth => 'More days per month';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days per week',
      one: 'day per week',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days per month',
      one: 'day per month',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tick it off on $count days a week. Days off never break the streak.',
      one: 'Tick it off on 1 day a week. Days off never break the streak.',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tick it off on $count days a month. Days off never break the streak.',
      one: 'Tick it off on 1 day a month. Days off never break the streak.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Hit your target on $count days a week. Days off never break the streak.',
      one: 'Hit your target on 1 day a week. Days off never break the streak.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Hit your target on $count days a month. Days off never break the streak.',
      one: 'Hit your target on 1 day a month. Days off never break the streak.',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => 'Where does it fit?';

  @override
  String get categoryHeader => 'CATEGORY';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'Fitness',
      'Health': 'Health',
      'Nutrition': 'Nutrition',
      'Study': 'Study',
      'Work': 'Work',
      'Music': 'Music',
      'Art': 'Art',
      'Finances': 'Finances',
      'Social': 'Social',
      'Morning': 'Morning',
      'Evening': 'Evening',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => 'New category';

  @override
  String get newCategoryHint => 'e.g. Mindfulness';

  @override
  String get remindMe => 'Remind me';

  @override
  String get remindMeBody => 'A nudge at the time you choose';

  @override
  String get reminder => 'Reminder';

  @override
  String reminderTime({required Object time}) {
    return 'Reminder time, $time. Change';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'Fitness',
      'Health': 'Health',
      'Mind': 'Mind',
      'Learn': 'Learn',
      'Work': 'Work',
      'Money': 'Money',
      'Food': 'Food',
      'Home': 'Home',
      'Social': 'Social',
      'Travel': 'Travel',
      'Hobbies': 'Hobbies',
      'Quit': 'Quit',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'Run',
      'Gym': 'Gym',
      'Read': 'Read',
      'Water': 'Water',
      'Music': 'Music',
      'Sleep': 'Sleep',
      'Heart': 'Heart',
      'Energy': 'Energy',
      'Focus': 'Focus',
      'Fire': 'Fire',
      'Quit': 'Quit',
      'Money': 'Money',
      'Walk': 'Walk',
      'Cycle': 'Cycle',
      'Swim': 'Swim',
      'Yoga': 'Yoga',
      'Hike': 'Hike',
      'Sports': 'Sports',
      'Tennis': 'Tennis',
      'Basketball': 'Basketball',
      'Martialarts': 'Martial arts',
      'Stretch': 'Stretch',
      'Meds': 'Meds',
      'Vitamins': 'Vitamins',
      'Weighin': 'Weigh in',
      'Hygiene': 'Hygiene',
      'Sunlight': 'Sunlight',
      'Checkup': 'Check-up',
      'Skincare': 'Skincare',
      'Rest': 'Rest',
      'Meditate': 'Meditate',
      'Journal': 'Journal',
      'Gratitude': 'Gratitude',
      'Mood': 'Mood',
      'Breathe': 'Breathe',
      'Pray': 'Pray',
      'Study': 'Study',
      'Language': 'Language',
      'Code': 'Code',
      'Podcast': 'Podcast',
      'Idea': 'Idea',
      'Science': 'Science',
      'Write': 'Write',
      'Work': 'Work',
      'Tasks': 'Tasks',
      'Inbox': 'Inbox',
      'Plan': 'Plan',
      'Timer': 'Timer',
      'Desk': 'Desk',
      'Goal': 'Goal',
      'Save': 'Save',
      'Budget': 'Budget',
      'Invest': 'Invest',
      'Nospend': 'No spend',
      'Bills': 'Bills',
      'Eatwell': 'Eat well',
      'Cook': 'Cook',
      'Veggies': 'Veggies',
      'Fruit': 'Fruit',
      'Breakfast': 'Breakfast',
      'Coffee': 'Coffee',
      'Tea': 'Tea',
      'Mealprep': 'Meal prep',
      'Clean': 'Clean',
      'Laundry': 'Laundry',
      'Dishes': 'Dishes',
      'Makebed': 'Make bed',
      'Plants': 'Plants',
      'Pet': 'Pet',
      'Chores': 'Chores',
      'Recycle': 'Recycle',
      'Family': 'Family',
      'Friends': 'Friends',
      'Call': 'Call',
      'Message': 'Message',
      'Kids': 'Kids',
      'Datenight': 'Date night',
      'Gift': 'Gift',
      'Volunteer': 'Volunteer',
      'Travel': 'Travel',
      'Drive': 'Drive',
      'Train': 'Train',
      'Commute': 'Commute',
      'Explore': 'Explore',
      'Luggage': 'Luggage',
      'Map': 'Map',
      'Beach': 'Beach',
      'Outdoors': 'Outdoors',
      'Camp': 'Camp',
      'City': 'City',
      'Sail': 'Sail',
      'Art': 'Art',
      'Photo': 'Photo',
      'Games': 'Games',
      'Piano': 'Piano',
      'Garden': 'Garden',
      'Movies': 'Movies',
      'Craft': 'Craft',
      'Dance': 'Dance',
      'Sing': 'Sing',
      'Puzzle': 'Puzzle',
      'Nosmoking': 'No smoking',
      'Noalcohol': 'No alcohol',
      'Lessphone': 'Less phone',
      'Nojunkfood': 'No junk food',
      'Nosugar': 'No sugar',
      'LessTV': 'Less TV',
      'Nosnooze': 'No snooze',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => 'Settings';

  @override
  String get lookHeader => 'LOOK';

  @override
  String get theme => 'Theme';

  @override
  String get themeNeonDark => 'Neon dark';

  @override
  String get glowColor => 'Glow color';

  @override
  String get preferencesHeader => 'PREFERENCES';

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'Same as phone';

  @override
  String get weekStartsOn => 'Week starts on';

  @override
  String get reminders => 'Reminders';

  @override
  String get remindersOff => 'Off for every habit';

  @override
  String get remindersBlocked => 'Notifications are blocked. Tap to allow.';

  @override
  String get remindersInexact =>
      'May arrive up to an hour late. Tap to ring on time.';

  @override
  String get remindersOn => 'Rings on this phone at each habit\'s time';

  @override
  String get celebrations => 'Celebrations';

  @override
  String get celebrationsBody => 'A cheer when every habit is done';

  @override
  String get yourDataHeader => 'YOUR DATA';

  @override
  String get archivedHabits => 'Archived habits';

  @override
  String addCount({required int count}) {
    return 'Add $count';
  }

  @override
  String get eraseAll => 'Erase all habits';

  @override
  String get eraseAllTitle => 'Erase all habits?';

  @override
  String get eraseAllBody =>
      'Every habit and its history is deleted from this device.';

  @override
  String get erase => 'Erase';

  @override
  String get archivedEmpty =>
      'Nothing archived. Archive a habit from its options to pause it without losing its history.';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit, archived. Options';
  }

  @override
  String get aboutHeader => 'ABOUT';

  @override
  String get version => 'Version';

  @override
  String get backupHeader => 'BACKUP';

  @override
  String get cloudBackup => 'Cloud backup';

  @override
  String get backupUnsupported => 'Available in the Android and iPhone apps';

  @override
  String get connected => 'Connected';

  @override
  String get backupOff => 'Off. Your habits stay on this phone.';

  @override
  String get connecting => 'Connecting…';

  @override
  String get connect => 'Connect';

  @override
  String get disconnect => 'Disconnect';

  @override
  String disconnectTitle({required Object provider}) {
    return 'Disconnect $provider?';
  }

  @override
  String disconnectBody({required Object provider}) {
    return 'Automatic backups stop. Your last backup stays in $provider, so you can restore it later.';
  }

  @override
  String get autoBackup => 'Automatic backup';

  @override
  String get autoBackupOff => 'Only when you tap Back up now';

  @override
  String get autoBackupDaily =>
      'When you open the app, if the last backup is older than a day';

  @override
  String get autoBackupWeekly =>
      'When you open the app, if the last backup is older than a week';

  @override
  String get frequencyOff => 'Off';

  @override
  String get frequencyDaily => 'Daily';

  @override
  String get frequencyWeekly => 'Weekly';

  @override
  String get backUpNow => 'Back up now';

  @override
  String get backingUp => 'Backing up…';

  @override
  String get noBackupYet => 'No backup yet';

  @override
  String lastBackup({required Object when}) {
    return 'Last backup: $when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date, $time';
  }

  @override
  String get restoreFromBackup => 'Restore from backup';

  @override
  String get restoreFromBackupBody => 'Replaces the habits on this phone';

  @override
  String get restoreTitle => 'Restore backup?';

  @override
  String restoreBody({required Object when}) {
    return 'The backup from $when replaces every habit and setting on this phone.';
  }

  @override
  String connectedTo({required Object provider}) {
    return 'Connected to $provider.';
  }

  @override
  String get disconnectedNotice => 'Disconnected. Your backup is still there.';

  @override
  String backedUpTo({required Object provider}) {
    return 'Backed up to $provider.';
  }

  @override
  String noBackupIn({required Object provider}) {
    return 'There is no backup in $provider yet.';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restored $count habits from your backup.',
      one: 'Restored 1 habit from your backup.',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed => 'Something went wrong with the backup. Try again.';

  @override
  String get backupAccessDenied => 'Google Drive access was not allowed.';

  @override
  String get backupSignInCancelled => 'Google sign-in was cancelled.';

  @override
  String get backupSignInFailed => 'Couldn\'t sign in to Google.';

  @override
  String get backupSignInAgain =>
      'Google Drive needs you to sign in again. Open Settings and tap Back up now.';

  @override
  String get backupOffline =>
      'Couldn\'t reach Google Drive. Check your connection and try again.';

  @override
  String get backupStorageFull => 'Your Google storage is full.';

  @override
  String get backupRefused =>
      'Google Drive refused access. Disconnect and connect again in Settings.';

  @override
  String get backupServerProblem =>
      'Google Drive had a problem. Try again later.';

  @override
  String get backupICloudOff =>
      'iCloud is off. Sign in to iCloud and turn on iCloud Drive in the iPhone Settings app.';

  @override
  String get backupICloudProblem => 'iCloud had a problem. Try again later.';

  @override
  String get backupNotOurs => 'This is not a Neon Habit Tracker backup.';

  @override
  String get backupNewerVersion =>
      'This backup was made by a newer version of the app. Update the app to restore it.';

  @override
  String get backupDamaged => 'The backup file is damaged.';

  @override
  String get ringOnTimeTitle => 'Ring on time?';

  @override
  String get ringOnTimeBody =>
      'To ring at the exact minute you picked, Android needs you to allow alarms and reminders for Neon. Without it, reminders can arrive up to an hour late.';

  @override
  String get notNow => 'Not now';

  @override
  String get allow => 'Allow';

  @override
  String get channelName => 'Habit reminders';

  @override
  String get channelDescription => 'A nudge at the time you set for each habit';

  @override
  String get reminderQuit => 'Stay on track. Check in for today.';

  @override
  String reminderAmount({required Object amount}) {
    return 'Time for $amount. Tap to log it.';
  }

  @override
  String get reminderCheckIn => 'Time to check in. Keep your streak going.';

  @override
  String get updateTapToCheck => 'Tap to check for updates';

  @override
  String get updateChecking => 'Checking for updates…';

  @override
  String get updateLatest => 'You have the latest version';

  @override
  String get updateAvailable => 'Update available. Tap to update.';

  @override
  String updateVersionOut({required Object version}) {
    return 'Version $version is out. Tap to update.';
  }

  @override
  String get updateDownloading => 'Downloading the update…';

  @override
  String get updateDownloaded => 'Update downloaded. Tap to restart.';

  @override
  String get updateFailed => 'The update didn\'t finish. Tap to retry.';

  @override
  String get updateFailedSnack =>
      'The update didn\'t finish. You can try again in Settings.';

  @override
  String get updateReadyTitle => 'Update ready';

  @override
  String get updateReadyBody =>
      'The new version of Neon has downloaded. Restart to finish installing it. Your habits stay just as they are.';

  @override
  String get restartNow => 'Restart now';

  @override
  String get updateNeededTitle => 'Update needed';

  @override
  String get updateNeededBody =>
      'This version of Neon needs an important fix. Update to keep tracking your habits. Your habits stay just as they are.';

  @override
  String get update => 'Update';

  @override
  String get newVersionTitle => 'New version available';

  @override
  String get newVersionBody =>
      'A new version of Neon is out with fixes and improvements. Update now, or keep going and update later.';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'Neon $version is out with fixes and improvements. Update now, or keep going and update later.';
  }

  @override
  String get later => 'Later';
}
