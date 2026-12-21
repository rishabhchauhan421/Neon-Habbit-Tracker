import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sw.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('es'),
    Locale('fil'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('ja'),
    Locale('mr'),
    Locale('pt'),
    Locale('ru'),
    Locale('sw'),
    Locale('ta'),
    Locale('te'),
    Locale('tr'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// No description provided for @navToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// No description provided for @navWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get navWeek;

  /// No description provided for @navInsights.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get navInsights;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @addHabit.
  ///
  /// In en, this message translates to:
  /// **'Add a habit'**
  String get addHabit;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @daysCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String daysCount({required num count});

  /// No description provided for @weeksCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 week} other{{count} weeks}}'**
  String weeksCount({required num count});

  /// No description provided for @monthsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month} other{{count} months}}'**
  String monthsCount({required num count});

  /// A logged amount: '3.5 km', '20 pages'.
  ///
  /// In en, this message translates to:
  /// **'{amount} {unit}'**
  String amountUnit({required Object amount, required Object unit});

  /// No description provided for @amountOfTarget.
  ///
  /// In en, this message translates to:
  /// **'{amount} / {target} {unit}'**
  String amountOfTarget({
    required Object amount,
    required Object target,
    required Object unit,
  });

  /// Shown right after a number of any size, so use a short form that reads well after 1, 5 or 0.5. glasses = glasses of water; reps = exercise repetitions.
  ///
  /// In en, this message translates to:
  /// **'{unit, select, hr{hr} min{min} km{km} mi{mi} pages{pages} glasses{glasses} reps{reps} kcal{kcal} words{words} steps{steps} other{}}'**
  String unitName({required String unit});

  /// Upper-case header when changing a past day. weekday is already upper case.
  ///
  /// In en, this message translates to:
  /// **'{weekday} · EDITING'**
  String editingDay({required Object weekday});

  /// No description provided for @backToToday.
  ///
  /// In en, this message translates to:
  /// **'Back to today'**
  String get backToToday;

  /// No description provided for @longestStreakLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Longest active streak, 1 day} other{Longest active streak, {count} days}}'**
  String longestStreakLabel({required num count});

  /// No description provided for @progressRing.
  ///
  /// In en, this message translates to:
  /// **'Today\'s progress ring'**
  String get progressRing;

  /// Habits done today. Keep {done} and {total} as digits.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String doneOfTotal({required int done, required int total});

  /// No description provided for @onlyMonthlyHint.
  ///
  /// In en, this message translates to:
  /// **'Monthly goals count toward the month, below.'**
  String get onlyMonthlyHint;

  /// No description provided for @addHabitHint.
  ///
  /// In en, this message translates to:
  /// **'Add a habit to get started.'**
  String get addHabitHint;

  /// No description provided for @allDone.
  ///
  /// In en, this message translates to:
  /// **'All done. Every streak is safe tonight.'**
  String get allDone;

  /// No description provided for @habitsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 habit left to keep your streaks lit.} other{{count} habits left to keep your streaks lit.}}'**
  String habitsLeft({required num count});

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// Filter chip: habits the user wants to stop, like smoking.
  ///
  /// In en, this message translates to:
  /// **'Quitting'**
  String get filterQuitting;

  /// Upper case where the script has it. month is a stand-alone (nominative) month name, already upper case.
  ///
  /// In en, this message translates to:
  /// **'THIS MONTH · {month}'**
  String thisMonthHeader({required Object month});

  /// No description provided for @monthlyNotToday.
  ///
  /// In en, this message translates to:
  /// **'Monthly goals don\'t count toward today\'s progress.'**
  String get monthlyNotToday;

  /// No description provided for @goalThisWeek.
  ///
  /// In en, this message translates to:
  /// **'{done} of {goal} this week'**
  String goalThisWeek({required int done, required int goal});

  /// No description provided for @goalThisMonth.
  ///
  /// In en, this message translates to:
  /// **'{done} of {goal} this month'**
  String goalThisMonth({required int done, required int goal});

  /// No description provided for @quittingStart.
  ///
  /// In en, this message translates to:
  /// **'Quitting · start today'**
  String get quittingStart;

  /// The user has gone count days without the bad habit.
  ///
  /// In en, this message translates to:
  /// **'Quitting · day {count} clean'**
  String quittingDay({required int count});

  /// No description provided for @startStreak.
  ///
  /// In en, this message translates to:
  /// **'Start a streak today'**
  String get startStreak;

  /// No description provided for @dayStreak.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count}-day streak}}'**
  String dayStreak({required num count});

  /// month is a stand-alone (nominative) month name in every message; word the sentence so it fits, e.g. with a colon or dash.
  ///
  /// In en, this message translates to:
  /// **'{habit} is done for {month}'**
  String doneForMonthLabel({required Object habit, required Object month});

  /// Screen reader label. amount includes the unit: '0.5 km'.
  ///
  /// In en, this message translates to:
  /// **'Add {amount} to {habit}'**
  String addAmountTo({required Object amount, required Object habit});

  /// No description provided for @markHabitDone.
  ///
  /// In en, this message translates to:
  /// **'Mark {habit} done'**
  String markHabitDone({required Object habit});

  /// No description provided for @markHabitNotDone.
  ///
  /// In en, this message translates to:
  /// **'Mark {habit} not done'**
  String markHabitNotDone({required Object habit});

  /// No description provided for @openInsights.
  ///
  /// In en, this message translates to:
  /// **'Open insights'**
  String get openInsights;

  /// No description provided for @logAmount.
  ///
  /// In en, this message translates to:
  /// **'Log an amount'**
  String get logAmount;

  /// No description provided for @habitOptions.
  ///
  /// In en, this message translates to:
  /// **'Habit options'**
  String get habitOptions;

  /// No description provided for @doneHeader.
  ///
  /// In en, this message translates to:
  /// **'DONE · {count}'**
  String doneHeader({required int count});

  /// No description provided for @hide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hide;

  /// No description provided for @show.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get show;

  /// No description provided for @monthMetaLogged.
  ///
  /// In en, this message translates to:
  /// **'Done for {month} · logged {date}'**
  String monthMetaLogged({required Object date, required Object month});

  /// No description provided for @monthMetaDays.
  ///
  /// In en, this message translates to:
  /// **'Done for {month} · {done} of {goal} days'**
  String monthMetaDays({
    required Object month,
    required int done,
    required int goal,
  });

  /// No description provided for @monthDoneLogged.
  ///
  /// In en, this message translates to:
  /// **'{habit} is done for {month}. Logged {date}.'**
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  });

  /// No description provided for @monthDoneDays.
  ///
  /// In en, this message translates to:
  /// **'{habit} is done for {month}. {done} of {goal} days logged.'**
  String monthDoneDays({
    required Object habit,
    required Object month,
    required int done,
    required int goal,
  });

  /// No description provided for @showDate.
  ///
  /// In en, this message translates to:
  /// **'Show {date}'**
  String showDate({required Object date});

  /// No description provided for @loggedAmount.
  ///
  /// In en, this message translates to:
  /// **'{habit}: {amount}'**
  String loggedAmount({required Object amount, required Object habit});

  /// No description provided for @loggedAmountOn.
  ///
  /// In en, this message translates to:
  /// **'{habit}: {amount} for {date}'**
  String loggedAmountOn({
    required Object amount,
    required Object date,
    required Object habit,
  });

  /// The user resisted a habit they are quitting today.
  ///
  /// In en, this message translates to:
  /// **'{habit}: clean day logged'**
  String cleanLogged({required Object habit});

  /// No description provided for @cleanLoggedOn.
  ///
  /// In en, this message translates to:
  /// **'{habit}: clean day logged for {date}'**
  String cleanLoggedOn({required Object date, required Object habit});

  /// No description provided for @cleanRemoved.
  ///
  /// In en, this message translates to:
  /// **'{habit}: clean day removed'**
  String cleanRemoved({required Object habit});

  /// No description provided for @cleanRemovedOn.
  ///
  /// In en, this message translates to:
  /// **'{habit}: clean day removed for {date}'**
  String cleanRemovedOn({required Object date, required Object habit});

  /// No description provided for @markedDone.
  ///
  /// In en, this message translates to:
  /// **'{habit} marked done'**
  String markedDone({required Object habit});

  /// No description provided for @markedDoneOn.
  ///
  /// In en, this message translates to:
  /// **'{habit} marked done for {date}'**
  String markedDoneOn({required Object date, required Object habit});

  /// No description provided for @markedNotDone.
  ///
  /// In en, this message translates to:
  /// **'{habit} marked not done'**
  String markedNotDone({required Object habit});

  /// No description provided for @markedNotDoneOn.
  ///
  /// In en, this message translates to:
  /// **'{habit} marked not done for {date}'**
  String markedNotDoneOn({required Object date, required Object habit});

  /// No description provided for @noHabits.
  ///
  /// In en, this message translates to:
  /// **'No habits yet'**
  String get noHabits;

  /// No description provided for @noHabitsBody.
  ///
  /// In en, this message translates to:
  /// **'Build a routine or quit a pattern. Tick it off or log a number, and keep the streak lit.'**
  String get noHabitsBody;

  /// No description provided for @createAHabit.
  ///
  /// In en, this message translates to:
  /// **'Create a habit'**
  String get createAHabit;

  /// No description provided for @loadSamples.
  ///
  /// In en, this message translates to:
  /// **'Load sample habits'**
  String get loadSamples;

  /// Screen reader name of the strip of days.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get days;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'THIS WEEK'**
  String get thisWeek;

  /// No description provided for @lastWeek.
  ///
  /// In en, this message translates to:
  /// **'LAST WEEK'**
  String get lastWeek;

  /// Upper case where the script has it. count is 2 or more.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count} WEEKS AGO}}'**
  String weeksAgo({required num count});

  /// No description provided for @previousWeek.
  ///
  /// In en, this message translates to:
  /// **'Previous week'**
  String get previousWeek;

  /// No description provided for @nextWeek.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get nextWeek;

  /// No description provided for @weekScoreSoFar.
  ///
  /// In en, this message translates to:
  /// **'Week score so far'**
  String get weekScoreSoFar;

  /// No description provided for @weekScore.
  ///
  /// In en, this message translates to:
  /// **'Week score'**
  String get weekScore;

  /// No description provided for @checkInsHit.
  ///
  /// In en, this message translates to:
  /// **'{hits} of {total} check-ins hit'**
  String checkInsHit({required int hits, required int total});

  /// No description provided for @daysLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day left} other{{count} days left}}'**
  String daysLeft({required num count});

  /// No description provided for @weekEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your habits show up here, one row per habit.'**
  String get weekEmpty;

  /// month is a short month name: '3 of 10 in Nov'.
  ///
  /// In en, this message translates to:
  /// **'{done} of {goal} in {month}'**
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  });

  /// No description provided for @doneOfWeeklyGoal.
  ///
  /// In en, this message translates to:
  /// **'{done} of {goal} · weekly goal'**
  String doneOfWeeklyGoal({required int done, required int goal});

  /// No description provided for @doneOfSevenDays.
  ///
  /// In en, this message translates to:
  /// **'{done} of 7 days'**
  String doneOfSevenDays({required int done});

  /// No description provided for @legendDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get legendDone;

  /// No description provided for @legendPartial.
  ///
  /// In en, this message translates to:
  /// **'Partial'**
  String get legendPartial;

  /// No description provided for @legendMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get legendMissed;

  /// No description provided for @legendUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get legendUpcoming;

  /// No description provided for @legendMonthDone.
  ///
  /// In en, this message translates to:
  /// **'Month done'**
  String get legendMonthDone;

  /// Screen reader state of one day, after the date. Same for the other state* messages.
  ///
  /// In en, this message translates to:
  /// **'done'**
  String get stateDone;

  /// No description provided for @stateNotDone.
  ///
  /// In en, this message translates to:
  /// **'not done'**
  String get stateNotDone;

  /// No description provided for @statePartlyDone.
  ///
  /// In en, this message translates to:
  /// **'partly done'**
  String get statePartlyDone;

  /// No description provided for @stateUpcoming.
  ///
  /// In en, this message translates to:
  /// **'upcoming'**
  String get stateUpcoming;

  /// No description provided for @stateDoneForMonth.
  ///
  /// In en, this message translates to:
  /// **'done for {month}'**
  String stateDoneForMonth({required Object month});

  /// No description provided for @stateHasNote.
  ///
  /// In en, this message translates to:
  /// **'has a note'**
  String get stateHasNote;

  /// No description provided for @tapToClear.
  ///
  /// In en, this message translates to:
  /// **'Tap to clear'**
  String get tapToClear;

  /// No description provided for @tapToLog.
  ///
  /// In en, this message translates to:
  /// **'Tap to log'**
  String get tapToLog;

  /// No description provided for @insightsHeader.
  ///
  /// In en, this message translates to:
  /// **'INSIGHTS'**
  String get insightsHeader;

  /// No description provided for @insightsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing to show yet'**
  String get insightsEmpty;

  /// No description provided for @insightsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Streaks, trends and your best days appear once you track a habit.'**
  String get insightsEmptyBody;

  /// No description provided for @openTimeline.
  ///
  /// In en, this message translates to:
  /// **'Open timeline'**
  String get openTimeline;

  /// Sits beside a big number: '12 day streak'. Two short lines split by \n. One wording must suit any number.
  ///
  /// In en, this message translates to:
  /// **'day\nstreak'**
  String get streakUnitDay;

  /// No description provided for @streakUnitWeek.
  ///
  /// In en, this message translates to:
  /// **'week\nstreak'**
  String get streakUnitWeek;

  /// No description provided for @streakUnitMonth.
  ///
  /// In en, this message translates to:
  /// **'month\nstreak'**
  String get streakUnitMonth;

  /// No description provided for @bestStreak.
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get bestStreak;

  /// Label above the date the current streak began.
  ///
  /// In en, this message translates to:
  /// **'Running since'**
  String get runningSince;

  /// No description provided for @completion.
  ///
  /// In en, this message translates to:
  /// **'Completion'**
  String get completion;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get thisMonth;

  /// No description provided for @allTime.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get allTime;

  /// No description provided for @completionTrend.
  ///
  /// In en, this message translates to:
  /// **'Completion trend'**
  String get completionTrend;

  /// Very short: 7, 30 or 90 days. At most 2-3 characters after the number.
  ///
  /// In en, this message translates to:
  /// **'{count}d'**
  String rangeDays({required int count});

  /// No description provided for @trendLabel.
  ///
  /// In en, this message translates to:
  /// **'Completion trend over the last {count} days'**
  String trendLabel({required int count});

  /// No description provided for @last20Weeks.
  ///
  /// In en, this message translates to:
  /// **'Last 20 weeks'**
  String get last20Weeks;

  /// No description provided for @tapDayToEdit.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to edit'**
  String get tapDayToEdit;

  /// No description provided for @heatmapLabel.
  ///
  /// In en, this message translates to:
  /// **'Completion heatmap for the last 20 weeks'**
  String get heatmapLabel;

  /// No description provided for @bestDays.
  ///
  /// In en, this message translates to:
  /// **'Best days'**
  String get bestDays;

  /// The weekday with the best completion. weekday is nominative.
  ///
  /// In en, this message translates to:
  /// **'{weekday} wins'**
  String bestDayWins({required Object weekday});

  /// No description provided for @percentLabel.
  ///
  /// In en, this message translates to:
  /// **'{weekday}, {percent} percent'**
  String percentLabel({required Object percent, required Object weekday});

  /// No description provided for @streakHistory.
  ///
  /// In en, this message translates to:
  /// **'Streak history'**
  String get streakHistory;

  /// No description provided for @noStreaks.
  ///
  /// In en, this message translates to:
  /// **'No streaks yet. One day is all it takes to start.'**
  String get noStreaks;

  /// No description provided for @sinceToday.
  ///
  /// In en, this message translates to:
  /// **'{date} – today'**
  String sinceToday({required Object date});

  /// Very short streak length in days. At most 2-3 characters after the number; same for shortWeeks and shortMonths.
  ///
  /// In en, this message translates to:
  /// **'{count}d'**
  String shortDays({required int count});

  /// No description provided for @shortWeeks.
  ///
  /// In en, this message translates to:
  /// **'{count}w'**
  String shortWeeks({required int count});

  /// No description provided for @shortMonths.
  ///
  /// In en, this message translates to:
  /// **'{count}mo'**
  String shortMonths({required int count});

  /// No description provided for @timeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get timeline;

  /// No description provided for @logValue.
  ///
  /// In en, this message translates to:
  /// **'Log a value'**
  String get logValue;

  /// No description provided for @editHabit.
  ///
  /// In en, this message translates to:
  /// **'Edit habit'**
  String get editHabit;

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @archive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get archive;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {habit}?'**
  String deleteTitle({required Object habit});

  /// No description provided for @deleteBody.
  ///
  /// In en, this message translates to:
  /// **'Its whole history goes with it. Archive keeps the history.'**
  String get deleteBody;

  /// No description provided for @timelineHeader.
  ///
  /// In en, this message translates to:
  /// **'TIMELINE'**
  String get timelineHeader;

  /// No description provided for @noteFor.
  ///
  /// In en, this message translates to:
  /// **'Note for {date}'**
  String noteFor({required Object date});

  /// No description provided for @editNoteFor.
  ///
  /// In en, this message translates to:
  /// **'Edit note for {date}'**
  String editNoteFor({required Object date});

  /// No description provided for @howDidItGo.
  ///
  /// In en, this message translates to:
  /// **'How did it go?'**
  String get howDidItGo;

  /// No description provided for @markDone.
  ///
  /// In en, this message translates to:
  /// **'Mark done'**
  String get markDone;

  /// No description provided for @markNotDone.
  ///
  /// In en, this message translates to:
  /// **'Mark not done'**
  String get markNotDone;

  /// No description provided for @editNote.
  ///
  /// In en, this message translates to:
  /// **'Edit note'**
  String get editNote;

  /// No description provided for @addNote.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get addNote;

  /// No description provided for @removeNote.
  ///
  /// In en, this message translates to:
  /// **'Remove note'**
  String get removeNote;

  /// No description provided for @habitNotFound.
  ///
  /// In en, this message translates to:
  /// **'Habit not found'**
  String get habitNotFound;

  /// No description provided for @showEarlier.
  ///
  /// In en, this message translates to:
  /// **'Show earlier months'**
  String get showEarlier;

  /// No description provided for @addNoteToday.
  ///
  /// In en, this message translates to:
  /// **'Add note for today'**
  String get addNoteToday;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note;

  /// No description provided for @noteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note: {note}'**
  String noteLabel({required Object note});

  /// No description provided for @streak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get streak;

  /// No description provided for @daysDone.
  ///
  /// In en, this message translates to:
  /// **'Days done'**
  String get daysDone;

  /// No description provided for @timelineHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to mark it done or undo it. Long-press for notes.'**
  String get timelineHint;

  /// No description provided for @timelineHintValues.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to mark it done or undo it. Long-press for notes and values.'**
  String get timelineHintValues;

  /// Days done in a month.
  ///
  /// In en, this message translates to:
  /// **'{count} done'**
  String monthDoneCount({required int count});

  /// No description provided for @habitStarted.
  ///
  /// In en, this message translates to:
  /// **'Habit started'**
  String get habitStarted;

  /// No description provided for @dayStreakMilestone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count}-Day Streak!}}'**
  String dayStreakMilestone({required num count});

  /// No description provided for @weekStreakMilestone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count}-Week Streak!}}'**
  String weekStreakMilestone({required num count});

  /// No description provided for @monthStreakMilestone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count}-Month Streak!}}'**
  String monthStreakMilestone({required num count});

  /// milestone is one of the *StreakMilestone messages and ends in an exclamation mark.
  ///
  /// In en, this message translates to:
  /// **'{milestone} Keep it going.'**
  String keepItGoing({required Object milestone});

  /// Lower case, after the day: 'Today · target 5 km'.
  ///
  /// In en, this message translates to:
  /// **'target {amount}'**
  String targetLine({required Object amount});

  /// No description provided for @enterValue.
  ///
  /// In en, this message translates to:
  /// **'Enter value'**
  String get enterValue;

  /// No description provided for @liveTimer.
  ///
  /// In en, this message translates to:
  /// **'Live timer'**
  String get liveTimer;

  /// No description provided for @quickAdd.
  ///
  /// In en, this message translates to:
  /// **'QUICK ADD'**
  String get quickAdd;

  /// Button that fills the value up to the target. Keep it short.
  ///
  /// In en, this message translates to:
  /// **'Hit target'**
  String get hitTarget;

  /// No description provided for @noteHeader.
  ///
  /// In en, this message translates to:
  /// **'NOTE'**
  String get noteHeader;

  /// No description provided for @noteHint.
  ///
  /// In en, this message translates to:
  /// **'How did it go? (optional)'**
  String get noteHint;

  /// No description provided for @monthlyGoal.
  ///
  /// In en, this message translates to:
  /// **'Monthly goal'**
  String get monthlyGoal;

  /// No description provided for @weeklyGoal.
  ///
  /// In en, this message translates to:
  /// **'Weekly goal'**
  String get weeklyGoal;

  /// No description provided for @currentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current streak'**
  String get currentStreak;

  /// No description provided for @doneOfDays.
  ///
  /// In en, this message translates to:
  /// **'{done} of {goal} days'**
  String doneOfDays({required int done, required int goal});

  /// No description provided for @saveAmount.
  ///
  /// In en, this message translates to:
  /// **'Save {amount}'**
  String saveAmount({required Object amount});

  /// No description provided for @subtractAmount.
  ///
  /// In en, this message translates to:
  /// **'Subtract {amount}'**
  String subtractAmount({required Object amount});

  /// No description provided for @addAmount.
  ///
  /// In en, this message translates to:
  /// **'Add {amount}'**
  String addAmount({required Object amount});

  /// No description provided for @noTarget.
  ///
  /// In en, this message translates to:
  /// **'No daily target'**
  String get noTarget;

  /// No description provided for @percentOfTarget.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of today\'s target'**
  String percentOfTarget({required Object percent});

  /// No description provided for @amountToGo.
  ///
  /// In en, this message translates to:
  /// **'{amount} to go'**
  String amountToGo({required Object amount});

  /// No description provided for @targetReached.
  ///
  /// In en, this message translates to:
  /// **'Target reached'**
  String get targetReached;

  /// No description provided for @timerOnlyTime.
  ///
  /// In en, this message translates to:
  /// **'The live timer is for habits measured in minutes or hours.'**
  String get timerOnlyTime;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @addToLog.
  ///
  /// In en, this message translates to:
  /// **'Add to log'**
  String get addToLog;

  /// No description provided for @quickAddAmount.
  ///
  /// In en, this message translates to:
  /// **'Add {amount}, quick'**
  String quickAddAmount({required Object amount});

  /// No description provided for @target.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get target;

  /// No description provided for @fillToTarget.
  ///
  /// In en, this message translates to:
  /// **'Fill to target, {amount}'**
  String fillToTarget({required Object amount});

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @clearToZero.
  ///
  /// In en, this message translates to:
  /// **'Clear to zero'**
  String get clearToZero;

  /// unit is a short unit such as km; a colon is fine where grammar needs it.
  ///
  /// In en, this message translates to:
  /// **'Type an amount in {unit}'**
  String typeAmount({required Object unit});

  /// No description provided for @noteOptional.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get noteOptional;

  /// No description provided for @timerAndMore.
  ///
  /// In en, this message translates to:
  /// **'Timer & more'**
  String get timerAndMore;

  /// No description provided for @options.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get options;

  /// No description provided for @stepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String stepOf({required Object step, required Object total});

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @createHabit.
  ///
  /// In en, this message translates to:
  /// **'Create habit'**
  String get createHabit;

  /// No description provided for @whatTracking.
  ///
  /// In en, this message translates to:
  /// **'What are you tracking?'**
  String get whatTracking;

  /// No description provided for @whatTrackingBody.
  ///
  /// In en, this message translates to:
  /// **'Pick how a day counts as done. You can change this later.'**
  String get whatTrackingBody;

  /// Noun/verb: a yes-or-no habit you check off.
  ///
  /// In en, this message translates to:
  /// **'Tick'**
  String get typeTick;

  /// No description provided for @typeTickBody.
  ///
  /// In en, this message translates to:
  /// **'Done or not done, once a day'**
  String get typeTickBody;

  /// No description provided for @typeMeasurable.
  ///
  /// In en, this message translates to:
  /// **'Measurable'**
  String get typeMeasurable;

  /// No description provided for @typeMeasurableBody.
  ///
  /// In en, this message translates to:
  /// **'Log a number: time, distance, pages, reps'**
  String get typeMeasurableBody;

  /// Header over a choice between building a good habit and quitting a bad one. 'HABIT TYPE' or 'GOAL' style wording is fine.
  ///
  /// In en, this message translates to:
  /// **'DIRECTION'**
  String get direction;

  /// Short button: build a good habit.
  ///
  /// In en, this message translates to:
  /// **'Build it'**
  String get buildIt;

  /// Short button: give up a bad habit.
  ///
  /// In en, this message translates to:
  /// **'Quit it'**
  String get quitIt;

  /// No description provided for @buildBody.
  ///
  /// In en, this message translates to:
  /// **'A positive routine. Every completed day adds to your streak.'**
  String get buildBody;

  /// No description provided for @quitBody.
  ///
  /// In en, this message translates to:
  /// **'A pattern you want to stop. Each day you resist adds to your streak; a relapse resets it.'**
  String get quitBody;

  /// No description provided for @makeItYours.
  ///
  /// In en, this message translates to:
  /// **'Make it yours'**
  String get makeItYours;

  /// No description provided for @makeItYoursBody.
  ///
  /// In en, this message translates to:
  /// **'A name, an icon and a glow you will spot at a glance.'**
  String get makeItYoursBody;

  /// No description provided for @nameHeader.
  ///
  /// In en, this message translates to:
  /// **'NAME'**
  String get nameHeader;

  /// No description provided for @nameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Morning run'**
  String get nameHint;

  /// No description provided for @iconHeader.
  ///
  /// In en, this message translates to:
  /// **'ICON'**
  String get iconHeader;

  /// No description provided for @iconLabel.
  ///
  /// In en, this message translates to:
  /// **'{icon} icon'**
  String iconLabel({required Object icon});

  /// The habit's neon colour.
  ///
  /// In en, this message translates to:
  /// **'GLOW'**
  String get glowHeader;

  /// No description provided for @colorName.
  ///
  /// In en, this message translates to:
  /// **'{color, select, Lime{Lime} Cyan{Cyan} Pink{Pink} Violet{Violet} Orange{Orange} Yellow{Yellow} other{}}'**
  String colorName({required String color});

  /// No description provided for @howMeasure.
  ///
  /// In en, this message translates to:
  /// **'How do you measure it?'**
  String get howMeasure;

  /// No description provided for @howOften.
  ///
  /// In en, this message translates to:
  /// **'How often?'**
  String get howOften;

  /// No description provided for @unitHeader.
  ///
  /// In en, this message translates to:
  /// **'UNIT'**
  String get unitHeader;

  /// No description provided for @customUnit.
  ///
  /// In en, this message translates to:
  /// **'Custom unit'**
  String get customUnit;

  /// No description provided for @customUnitHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. laps'**
  String get customUnitHint;

  /// No description provided for @custom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// No description provided for @dailyTargetHeader.
  ///
  /// In en, this message translates to:
  /// **'DAILY TARGET (OPTIONAL)'**
  String get dailyTargetHeader;

  /// No description provided for @noTargetHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty and any logged value counts as done.'**
  String get noTargetHint;

  /// No description provided for @goalHeader.
  ///
  /// In en, this message translates to:
  /// **'GOAL'**
  String get goalHeader;

  /// No description provided for @everyDay.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get everyDay;

  /// No description provided for @weekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weekly;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @fewerDaysWeek.
  ///
  /// In en, this message translates to:
  /// **'Fewer days per week'**
  String get fewerDaysWeek;

  /// No description provided for @fewerDaysMonth.
  ///
  /// In en, this message translates to:
  /// **'Fewer days per month'**
  String get fewerDaysMonth;

  /// No description provided for @moreDaysWeek.
  ///
  /// In en, this message translates to:
  /// **'More days per week'**
  String get moreDaysWeek;

  /// No description provided for @moreDaysMonth.
  ///
  /// In en, this message translates to:
  /// **'More days per month'**
  String get moreDaysMonth;

  /// Follows a big number, which is drawn separately: leave the number out. Same for daysPerMonth.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day per week} other{days per week}}'**
  String daysPerWeek({required num count});

  /// No description provided for @daysPerMonth.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day per month} other{days per month}}'**
  String daysPerMonth({required num count});

  /// No description provided for @goalTickWeek.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Tick it off on 1 day a week. Days off never break the streak.} other{Tick it off on {count} days a week. Days off never break the streak.}}'**
  String goalTickWeek({required num count});

  /// No description provided for @goalTickMonth.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Tick it off on 1 day a month. Days off never break the streak.} other{Tick it off on {count} days a month. Days off never break the streak.}}'**
  String goalTickMonth({required num count});

  /// No description provided for @goalTargetWeek.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Hit your target on 1 day a week. Days off never break the streak.} other{Hit your target on {count} days a week. Days off never break the streak.}}'**
  String goalTargetWeek({required num count});

  /// No description provided for @goalTargetMonth.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Hit your target on 1 day a month. Days off never break the streak.} other{Hit your target on {count} days a month. Days off never break the streak.}}'**
  String goalTargetMonth({required num count});

  /// Title of the step for picking a category and a reminder.
  ///
  /// In en, this message translates to:
  /// **'Where does it fit?'**
  String get whereFits;

  /// No description provided for @categoryHeader.
  ///
  /// In en, this message translates to:
  /// **'CATEGORY'**
  String get categoryHeader;

  /// No description provided for @categoryName.
  ///
  /// In en, this message translates to:
  /// **'{category, select, Fitness{Fitness} Health{Health} Nutrition{Nutrition} Study{Study} Work{Work} Music{Music} Art{Art} Finances{Finances} Social{Social} Morning{Morning} Evening{Evening} other{}}'**
  String categoryName({required String category});

  /// No description provided for @newCategory.
  ///
  /// In en, this message translates to:
  /// **'New category'**
  String get newCategory;

  /// No description provided for @newCategoryHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Mindfulness'**
  String get newCategoryHint;

  /// No description provided for @remindMe.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get remindMe;

  /// No description provided for @remindMeBody.
  ///
  /// In en, this message translates to:
  /// **'A nudge at the time you choose'**
  String get remindMeBody;

  /// No description provided for @reminder.
  ///
  /// In en, this message translates to:
  /// **'Reminder'**
  String get reminder;

  /// No description provided for @reminderTime.
  ///
  /// In en, this message translates to:
  /// **'Reminder time, {time}. Change'**
  String reminderTime({required Object time});

  /// Tabs of the icon picker. Mind = mental wellbeing. Quit = giving up bad habits.
  ///
  /// In en, this message translates to:
  /// **'{group, select, Fitness{Fitness} Health{Health} Mind{Mind} Learn{Learn} Work{Work} Money{Money} Food{Food} Home{Home} Social{Social} Travel{Travel} Hobbies{Hobbies} Quit{Quit} other{}}'**
  String iconGroup({required String group});

  /// Screen reader names of the habit icons. Save = save money. Train = railway train. Desk = computer work. No spend = a day without spending money. No snooze = get up at the first alarm.
  ///
  /// In en, this message translates to:
  /// **'{icon, select, Run{Run} Gym{Gym} Read{Read} Water{Water} Music{Music} Sleep{Sleep} Heart{Heart} Energy{Energy} Focus{Focus} Fire{Fire} Quit{Quit} Money{Money} Walk{Walk} Cycle{Cycle} Swim{Swim} Yoga{Yoga} Hike{Hike} Sports{Sports} Tennis{Tennis} Basketball{Basketball} Martialarts{Martial arts} Stretch{Stretch} Meds{Meds} Vitamins{Vitamins} Weighin{Weigh in} Hygiene{Hygiene} Sunlight{Sunlight} Checkup{Check-up} Skincare{Skincare} Rest{Rest} Meditate{Meditate} Journal{Journal} Gratitude{Gratitude} Mood{Mood} Breathe{Breathe} Pray{Pray} Study{Study} Language{Language} Code{Code} Podcast{Podcast} Idea{Idea} Science{Science} Write{Write} Work{Work} Tasks{Tasks} Inbox{Inbox} Plan{Plan} Timer{Timer} Desk{Desk} Goal{Goal} Save{Save} Budget{Budget} Invest{Invest} Nospend{No spend} Bills{Bills} Eatwell{Eat well} Cook{Cook} Veggies{Veggies} Fruit{Fruit} Breakfast{Breakfast} Coffee{Coffee} Tea{Tea} Mealprep{Meal prep} Clean{Clean} Laundry{Laundry} Dishes{Dishes} Makebed{Make bed} Plants{Plants} Pet{Pet} Chores{Chores} Recycle{Recycle} Family{Family} Friends{Friends} Call{Call} Message{Message} Kids{Kids} Datenight{Date night} Gift{Gift} Volunteer{Volunteer} Travel{Travel} Drive{Drive} Train{Train} Commute{Commute} Explore{Explore} Luggage{Luggage} Map{Map} Beach{Beach} Outdoors{Outdoors} Camp{Camp} City{City} Sail{Sail} Art{Art} Photo{Photo} Games{Games} Piano{Piano} Garden{Garden} Movies{Movies} Craft{Craft} Dance{Dance} Sing{Sing} Puzzle{Puzzle} Nosmoking{No smoking} Noalcohol{No alcohol} Lessphone{Less phone} Nojunkfood{No junk food} Nosugar{No sugar} LessTV{Less TV} Nosnooze{No snooze} other{}}'**
  String iconName({required String icon});

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @lookHeader.
  ///
  /// In en, this message translates to:
  /// **'LOOK'**
  String get lookHeader;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeNeonDark.
  ///
  /// In en, this message translates to:
  /// **'Neon dark'**
  String get themeNeonDark;

  /// No description provided for @glowColor.
  ///
  /// In en, this message translates to:
  /// **'Glow color'**
  String get glowColor;

  /// No description provided for @preferencesHeader.
  ///
  /// In en, this message translates to:
  /// **'PREFERENCES'**
  String get preferencesHeader;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'Same as phone'**
  String get languageSystem;

  /// No description provided for @weekStartsOn.
  ///
  /// In en, this message translates to:
  /// **'Week starts on'**
  String get weekStartsOn;

  /// No description provided for @reminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get reminders;

  /// No description provided for @remindersOff.
  ///
  /// In en, this message translates to:
  /// **'Off for every habit'**
  String get remindersOff;

  /// No description provided for @remindersBlocked.
  ///
  /// In en, this message translates to:
  /// **'Notifications are blocked. Tap to allow.'**
  String get remindersBlocked;

  /// No description provided for @remindersInexact.
  ///
  /// In en, this message translates to:
  /// **'May arrive up to an hour late. Tap to ring on time.'**
  String get remindersInexact;

  /// No description provided for @remindersOn.
  ///
  /// In en, this message translates to:
  /// **'Rings on this phone at each habit\'s time'**
  String get remindersOn;

  /// No description provided for @celebrations.
  ///
  /// In en, this message translates to:
  /// **'Celebrations'**
  String get celebrations;

  /// No description provided for @celebrationsBody.
  ///
  /// In en, this message translates to:
  /// **'A cheer when every habit is done'**
  String get celebrationsBody;

  /// No description provided for @yourDataHeader.
  ///
  /// In en, this message translates to:
  /// **'YOUR DATA'**
  String get yourDataHeader;

  /// No description provided for @archivedHabits.
  ///
  /// In en, this message translates to:
  /// **'Archived habits'**
  String get archivedHabits;

  /// No description provided for @addCount.
  ///
  /// In en, this message translates to:
  /// **'Add {count}'**
  String addCount({required int count});

  /// No description provided for @eraseAll.
  ///
  /// In en, this message translates to:
  /// **'Erase all habits'**
  String get eraseAll;

  /// No description provided for @eraseAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Erase all habits?'**
  String get eraseAllTitle;

  /// No description provided for @eraseAllBody.
  ///
  /// In en, this message translates to:
  /// **'Every habit and its history is deleted from this device.'**
  String get eraseAllBody;

  /// No description provided for @erase.
  ///
  /// In en, this message translates to:
  /// **'Erase'**
  String get erase;

  /// No description provided for @archivedEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing archived. Archive a habit from its options to pause it without losing its history.'**
  String get archivedEmpty;

  /// No description provided for @archivedLabel.
  ///
  /// In en, this message translates to:
  /// **'{habit}, archived. Options'**
  String archivedLabel({required Object habit});

  /// No description provided for @aboutHeader.
  ///
  /// In en, this message translates to:
  /// **'ABOUT'**
  String get aboutHeader;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @backupHeader.
  ///
  /// In en, this message translates to:
  /// **'BACKUP'**
  String get backupHeader;

  /// No description provided for @cloudBackup.
  ///
  /// In en, this message translates to:
  /// **'Cloud backup'**
  String get cloudBackup;

  /// No description provided for @backupUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Available in the Android and iPhone apps'**
  String get backupUnsupported;

  /// No description provided for @connected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connected;

  /// No description provided for @backupOff.
  ///
  /// In en, this message translates to:
  /// **'Off. Your habits stay on this phone.'**
  String get backupOff;

  /// No description provided for @connecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get connecting;

  /// No description provided for @connect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get connect;

  /// No description provided for @disconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnect;

  /// provider is 'Google Drive' or 'iCloud' in every message.
  ///
  /// In en, this message translates to:
  /// **'Disconnect {provider}?'**
  String disconnectTitle({required Object provider});

  /// No description provided for @disconnectBody.
  ///
  /// In en, this message translates to:
  /// **'Automatic backups stop. Your last backup stays in {provider}, so you can restore it later.'**
  String disconnectBody({required Object provider});

  /// No description provided for @autoBackup.
  ///
  /// In en, this message translates to:
  /// **'Automatic backup'**
  String get autoBackup;

  /// No description provided for @autoBackupOff.
  ///
  /// In en, this message translates to:
  /// **'Only when you tap Back up now'**
  String get autoBackupOff;

  /// No description provided for @autoBackupDaily.
  ///
  /// In en, this message translates to:
  /// **'When you open the app, if the last backup is older than a day'**
  String get autoBackupDaily;

  /// No description provided for @autoBackupWeekly.
  ///
  /// In en, this message translates to:
  /// **'When you open the app, if the last backup is older than a week'**
  String get autoBackupWeekly;

  /// No description provided for @frequencyOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get frequencyOff;

  /// No description provided for @frequencyDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get frequencyDaily;

  /// No description provided for @frequencyWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get frequencyWeekly;

  /// No description provided for @backUpNow.
  ///
  /// In en, this message translates to:
  /// **'Back up now'**
  String get backUpNow;

  /// No description provided for @backingUp.
  ///
  /// In en, this message translates to:
  /// **'Backing up…'**
  String get backingUp;

  /// No description provided for @noBackupYet.
  ///
  /// In en, this message translates to:
  /// **'No backup yet'**
  String get noBackupYet;

  /// No description provided for @lastBackup.
  ///
  /// In en, this message translates to:
  /// **'Last backup: {when}'**
  String lastBackup({required Object when});

  /// date can be 'Today', 'Yesterday' or '21 Nov'.
  ///
  /// In en, this message translates to:
  /// **'{date}, {time}'**
  String dateAndTime({required Object date, required Object time});

  /// No description provided for @restoreFromBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore from backup'**
  String get restoreFromBackup;

  /// No description provided for @restoreFromBackupBody.
  ///
  /// In en, this message translates to:
  /// **'Replaces the habits on this phone'**
  String get restoreFromBackupBody;

  /// No description provided for @restoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore backup?'**
  String get restoreTitle;

  /// No description provided for @restoreBody.
  ///
  /// In en, this message translates to:
  /// **'The backup from {when} replaces every habit and setting on this phone.'**
  String restoreBody({required Object when});

  /// No description provided for @connectedTo.
  ///
  /// In en, this message translates to:
  /// **'Connected to {provider}.'**
  String connectedTo({required Object provider});

  /// No description provided for @disconnectedNotice.
  ///
  /// In en, this message translates to:
  /// **'Disconnected. Your backup is still there.'**
  String get disconnectedNotice;

  /// No description provided for @backedUpTo.
  ///
  /// In en, this message translates to:
  /// **'Backed up to {provider}.'**
  String backedUpTo({required Object provider});

  /// No description provided for @noBackupIn.
  ///
  /// In en, this message translates to:
  /// **'There is no backup in {provider} yet.'**
  String noBackupIn({required Object provider});

  /// No description provided for @restoredHabits.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Restored 1 habit from your backup.} other{Restored {count} habits from your backup.}}'**
  String restoredHabits({required num count});

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong with the backup. Try again.'**
  String get backupFailed;

  /// No description provided for @backupAccessDenied.
  ///
  /// In en, this message translates to:
  /// **'Google Drive access was not allowed.'**
  String get backupAccessDenied;

  /// No description provided for @backupSignInCancelled.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in was cancelled.'**
  String get backupSignInCancelled;

  /// No description provided for @backupSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t sign in to Google.'**
  String get backupSignInFailed;

  /// No description provided for @backupSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Google Drive needs you to sign in again. Open Settings and tap Back up now.'**
  String get backupSignInAgain;

  /// No description provided for @backupOffline.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach Google Drive. Check your connection and try again.'**
  String get backupOffline;

  /// No description provided for @backupStorageFull.
  ///
  /// In en, this message translates to:
  /// **'Your Google storage is full.'**
  String get backupStorageFull;

  /// No description provided for @backupRefused.
  ///
  /// In en, this message translates to:
  /// **'Google Drive refused access. Disconnect and connect again in Settings.'**
  String get backupRefused;

  /// No description provided for @backupServerProblem.
  ///
  /// In en, this message translates to:
  /// **'Google Drive had a problem. Try again later.'**
  String get backupServerProblem;

  /// No description provided for @backupICloudOff.
  ///
  /// In en, this message translates to:
  /// **'iCloud is off. Sign in to iCloud and turn on iCloud Drive in the iPhone Settings app.'**
  String get backupICloudOff;

  /// No description provided for @backupICloudProblem.
  ///
  /// In en, this message translates to:
  /// **'iCloud had a problem. Try again later.'**
  String get backupICloudProblem;

  /// No description provided for @backupNotOurs.
  ///
  /// In en, this message translates to:
  /// **'This is not a Neon Habit Tracker backup.'**
  String get backupNotOurs;

  /// No description provided for @backupNewerVersion.
  ///
  /// In en, this message translates to:
  /// **'This backup was made by a newer version of the app. Update the app to restore it.'**
  String get backupNewerVersion;

  /// No description provided for @backupDamaged.
  ///
  /// In en, this message translates to:
  /// **'The backup file is damaged.'**
  String get backupDamaged;

  /// No description provided for @ringOnTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Ring on time?'**
  String get ringOnTimeTitle;

  /// No description provided for @ringOnTimeBody.
  ///
  /// In en, this message translates to:
  /// **'To ring at the exact minute you picked, Android needs you to allow alarms and reminders for Neon. Without it, reminders can arrive up to an hour late.'**
  String get ringOnTimeBody;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @allow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get allow;

  /// Notification category in Android settings.
  ///
  /// In en, this message translates to:
  /// **'Habit reminders'**
  String get channelName;

  /// No description provided for @channelDescription.
  ///
  /// In en, this message translates to:
  /// **'A nudge at the time you set for each habit'**
  String get channelDescription;

  /// No description provided for @reminderQuit.
  ///
  /// In en, this message translates to:
  /// **'Stay on track. Check in for today.'**
  String get reminderQuit;

  /// Notification text. amount includes the unit: '5 km'.
  ///
  /// In en, this message translates to:
  /// **'Time for {amount}. Tap to log it.'**
  String reminderAmount({required Object amount});

  /// No description provided for @reminderCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Time to check in. Keep your streak going.'**
  String get reminderCheckIn;

  /// No description provided for @updateTapToCheck.
  ///
  /// In en, this message translates to:
  /// **'Tap to check for updates'**
  String get updateTapToCheck;

  /// No description provided for @updateChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking for updates…'**
  String get updateChecking;

  /// No description provided for @updateLatest.
  ///
  /// In en, this message translates to:
  /// **'You have the latest version'**
  String get updateLatest;

  /// No description provided for @updateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Update available. Tap to update.'**
  String get updateAvailable;

  /// No description provided for @updateVersionOut.
  ///
  /// In en, this message translates to:
  /// **'Version {version} is out. Tap to update.'**
  String updateVersionOut({required Object version});

  /// No description provided for @updateDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading the update…'**
  String get updateDownloading;

  /// No description provided for @updateDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Update downloaded. Tap to restart.'**
  String get updateDownloaded;

  /// No description provided for @updateFailed.
  ///
  /// In en, this message translates to:
  /// **'The update didn\'t finish. Tap to retry.'**
  String get updateFailed;

  /// No description provided for @updateFailedSnack.
  ///
  /// In en, this message translates to:
  /// **'The update didn\'t finish. You can try again in Settings.'**
  String get updateFailedSnack;

  /// No description provided for @updateReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Update ready'**
  String get updateReadyTitle;

  /// No description provided for @updateReadyBody.
  ///
  /// In en, this message translates to:
  /// **'The new version of Neon has downloaded. Restart to finish installing it. Your habits stay just as they are.'**
  String get updateReadyBody;

  /// No description provided for @restartNow.
  ///
  /// In en, this message translates to:
  /// **'Restart now'**
  String get restartNow;

  /// No description provided for @updateNeededTitle.
  ///
  /// In en, this message translates to:
  /// **'Update needed'**
  String get updateNeededTitle;

  /// No description provided for @updateNeededBody.
  ///
  /// In en, this message translates to:
  /// **'This version of Neon needs an important fix. Update to keep tracking your habits. Your habits stay just as they are.'**
  String get updateNeededBody;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @newVersionTitle.
  ///
  /// In en, this message translates to:
  /// **'New version available'**
  String get newVersionTitle;

  /// No description provided for @newVersionBody.
  ///
  /// In en, this message translates to:
  /// **'A new version of Neon is out with fixes and improvements. Update now, or keep going and update later.'**
  String get newVersionBody;

  /// No description provided for @newVersionNamedBody.
  ///
  /// In en, this message translates to:
  /// **'Neon {version} is out with fixes and improvements. Update now, or keep going and update later.'**
  String newVersionNamedBody({required Object version});

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fil',
    'fr',
    'hi',
    'id',
    'ja',
    'mr',
    'pt',
    'ru',
    'sw',
    'ta',
    'te',
    'tr',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'ja':
      return AppLocalizationsJa();
    case 'mr':
      return AppLocalizationsMr();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'sw':
      return AppLocalizationsSw();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
