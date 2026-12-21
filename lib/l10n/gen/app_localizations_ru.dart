// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get navToday => 'Сегодня';

  @override
  String get navWeek => 'Неделя';

  @override
  String get navInsights => 'Статистика';

  @override
  String get navSettings => 'Настройки';

  @override
  String get addHabit => 'Добавить привычку';

  @override
  String get undo => 'Отменить';

  @override
  String get cancel => 'Отмена';

  @override
  String get save => 'Сохранить';

  @override
  String get add => 'Добавить';

  @override
  String get back => 'Назад';

  @override
  String get close => 'Закрыть';

  @override
  String get today => 'Сегодня';

  @override
  String get yesterday => 'Вчера';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count дней',
      few: '$count дня',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count недели',
      many: '$count недель',
      few: '$count недели',
      one: '$count неделя',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count месяца',
      many: '$count месяцев',
      few: '$count месяца',
      one: '$count месяц',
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
      'hr': 'ч',
      'min': 'мин',
      'km': 'км',
      'mi': 'ми',
      'pages': 'стр.',
      'glasses': 'стак.',
      'reps': 'повт.',
      'kcal': 'ккал',
      'words': 'сл.',
      'steps': 'шаг.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · ПРАВКА';
  }

  @override
  String get backToToday => 'Вернуться к сегодня';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Самая длинная текущая серия: $count дня',
      many: 'Самая длинная текущая серия: $count дней',
      few: 'Самая длинная текущая серия: $count дня',
      one: 'Самая длинная текущая серия: $count день',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => 'Кольцо прогресса за сегодня';

  @override
  String doneOfTotal({required int done, required int total}) {
    return 'Выполнено $done из $total';
  }

  @override
  String get onlyMonthlyHint => 'Цели на месяц засчитываются в месяц, ниже.';

  @override
  String get addHabitHint => 'Добавьте привычку, чтобы начать.';

  @override
  String get allDone => 'Всё выполнено. Сегодня все серии в безопасности.';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count привычки, чтобы серии не погасли.',
      many: 'Осталось $count привычек, чтобы серии не погасли.',
      few: 'Остались $count привычки, чтобы серии не погасли.',
      one: 'Осталась $count привычка, чтобы серии не погасли.',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Все';

  @override
  String get filterQuitting => 'Бросаю';

  @override
  String thisMonthHeader({required Object month}) {
    return 'ЭТОТ МЕСЯЦ · $month';
  }

  @override
  String get monthlyNotToday =>
      'Цели на месяц не влияют на прогресс за сегодня.';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return '$done из $goal на этой неделе';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return '$done из $goal в этом месяце';
  }

  @override
  String get quittingStart => 'Бросаю · начните сегодня';

  @override
  String quittingDay({required int count}) {
    return 'Бросаю · $count-й день без срывов';
  }

  @override
  String get startStreak => 'Начните серию сегодня';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Серия: $count дня',
      many: 'Серия: $count дней',
      few: 'Серия: $count дня',
      one: 'Серия: $count день',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '$habit: цель месяца выполнена ($month)';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return 'Добавить $amount: $habit';
  }

  @override
  String markHabitDone({required Object habit}) {
    return 'Отметить выполнение: $habit';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return 'Снять отметку: $habit';
  }

  @override
  String get openInsights => 'Открыть статистику';

  @override
  String get logAmount => 'Записать значение';

  @override
  String get habitOptions => 'Действия с привычкой';

  @override
  String doneHeader({required int count}) {
    return 'ВЫПОЛНЕНО · $count';
  }

  @override
  String get hide => 'Скрыть';

  @override
  String get show => 'Показать';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return '$month: выполнено · запись $date';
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
      other: '$month: выполнено · $done из $goal дня',
      many: '$month: выполнено · $done из $goal дней',
      few: '$month: выполнено · $done из $goal дней',
      one: '$month: выполнено · $done из $goal дня',
    );
    return '$_temp0';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '$habit: цель месяца выполнена ($month). Дата записи: $date';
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
      other:
          '$habit: цель месяца выполнена ($month). Отмечено $done из $goal дня.',
      many:
          '$habit: цель месяца выполнена ($month). Отмечено $done из $goal дней.',
      few:
          '$habit: цель месяца выполнена ($month). Отмечено $done из $goal дней.',
      one:
          '$habit: цель месяца выполнена ($month). Отмечено $done из $goal дня.',
    );
    return '$_temp0';
  }

  @override
  String showDate({required Object date}) {
    return 'Показать $date';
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
    return '$habit: $amount за $date';
  }

  @override
  String cleanLogged({required Object habit}) {
    return '$habit: день без срыва записан';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit: день без срыва записан за $date';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit: день без срыва удалён';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit: день без срыва удалён за $date';
  }

  @override
  String markedDone({required Object habit}) {
    return '$habit: выполнено';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '$habit: выполнено за $date';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '$habit: отметка снята';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '$habit: отметка снята за $date';
  }

  @override
  String get noHabits => 'Привычек пока нет';

  @override
  String get noHabitsBody =>
      'Заведите полезную привычку или бросьте вредную. Ставьте отметки или записывайте числа, и пусть серия не гаснет.';

  @override
  String get createAHabit => 'Создать привычку';

  @override
  String get loadSamples => 'Загрузить примеры';

  @override
  String get days => 'Дни';

  @override
  String get thisWeek => 'ЭТА НЕДЕЛЯ';

  @override
  String get lastWeek => 'ПРОШЛАЯ НЕДЕЛЯ';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count НЕДЕЛИ НАЗАД',
      many: '$count НЕДЕЛЬ НАЗАД',
      few: '$count НЕДЕЛИ НАЗАД',
      one: '$count НЕДЕЛЮ НАЗАД',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => 'Предыдущая неделя';

  @override
  String get nextWeek => 'Следующая неделя';

  @override
  String get weekScoreSoFar => 'Результат недели на сейчас';

  @override
  String get weekScore => 'Результат недели';

  @override
  String checkInsHit({required int hits, required int total}) {
    return 'Выполнено отметок: $hits из $total';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count дня',
      many: 'Осталось $count дней',
      few: 'Осталось $count дня',
      one: 'Остался $count день',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty => 'Здесь появятся ваши привычки, по одной в строке.';

  @override
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  }) {
    return '$month: $done из $goal';
  }

  @override
  String doneOfWeeklyGoal({required int done, required int goal}) {
    return '$done из $goal · цель на неделю';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '$done из 7 дней';
  }

  @override
  String get legendDone => 'Выполнено';

  @override
  String get legendPartial => 'Частично';

  @override
  String get legendMissed => 'Пропущено';

  @override
  String get legendUpcoming => 'Впереди';

  @override
  String get legendMonthDone => 'Цель месяца выполнена';

  @override
  String get stateDone => 'выполнено';

  @override
  String get stateNotDone => 'не выполнено';

  @override
  String get statePartlyDone => 'выполнено частично';

  @override
  String get stateUpcoming => 'впереди';

  @override
  String stateDoneForMonth({required Object month}) {
    return 'цель месяца выполнена ($month)';
  }

  @override
  String get stateHasNote => 'есть заметка';

  @override
  String get tapToClear => 'Нажмите, чтобы снять';

  @override
  String get tapToLog => 'Нажмите, чтобы записать';

  @override
  String get insightsHeader => 'СТАТИСТИКА';

  @override
  String get insightsEmpty => 'Пока нечего показать';

  @override
  String get insightsEmptyBody =>
      'Серии, тренды и ваши лучшие дни появятся, когда вы начнёте отслеживать привычку.';

  @override
  String get openTimeline => 'Открыть хронологию';

  @override
  String get streakUnitDay => 'серия,\nдней';

  @override
  String get streakUnitWeek => 'серия,\nнедель';

  @override
  String get streakUnitMonth => 'серия,\nмесяцев';

  @override
  String get bestStreak => 'Лучшая серия';

  @override
  String get runningSince => 'Длится с';

  @override
  String get completion => 'Выполнение';

  @override
  String get thisMonth => 'Этот месяц';

  @override
  String get allTime => 'Всё время';

  @override
  String get completionTrend => 'Динамика выполнения';

  @override
  String rangeDays({required int count}) {
    return '$count д';
  }

  @override
  String trendLabel({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Динамика выполнения за последние $count дня',
      many: 'Динамика выполнения за последние $count дней',
      few: 'Динамика выполнения за последние $count дня',
      one: 'Динамика выполнения за последний $count день',
    );
    return '$_temp0';
  }

  @override
  String get last20Weeks => 'Последние 20 недель';

  @override
  String get tapDayToEdit => 'Нажмите на день, чтобы изменить';

  @override
  String get heatmapLabel => 'Тепловая карта выполнения за последние 20 недель';

  @override
  String get bestDays => 'Лучшие дни';

  @override
  String bestDayWins({required Object weekday}) {
    return 'Лидер — $weekday';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday, $percent%';
  }

  @override
  String get streakHistory => 'История серий';

  @override
  String get noStreaks => 'Серий пока нет. Чтобы начать, хватит одного дня.';

  @override
  String sinceToday({required Object date}) {
    return '$date – сегодня';
  }

  @override
  String shortDays({required int count}) {
    return '$count д';
  }

  @override
  String shortWeeks({required int count}) {
    return '$count н';
  }

  @override
  String shortMonths({required int count}) {
    return '$count м';
  }

  @override
  String get timeline => 'Хронология';

  @override
  String get logValue => 'Записать значение';

  @override
  String get editHabit => 'Изменить привычку';

  @override
  String get restore => 'Восстановить';

  @override
  String get archive => 'В архив';

  @override
  String get delete => 'Удалить';

  @override
  String deleteTitle({required Object habit}) {
    return 'Удалить «$habit»?';
  }

  @override
  String get deleteBody =>
      'Вся история тоже удалится. В архиве история сохранится.';

  @override
  String get timelineHeader => 'ХРОНОЛОГИЯ';

  @override
  String noteFor({required Object date}) {
    return 'Заметка за $date';
  }

  @override
  String editNoteFor({required Object date}) {
    return 'Изменить заметку за $date';
  }

  @override
  String get howDidItGo => 'Как всё прошло?';

  @override
  String get markDone => 'Отметить';

  @override
  String get markNotDone => 'Снять отметку';

  @override
  String get editNote => 'Изменить заметку';

  @override
  String get addNote => 'Добавить заметку';

  @override
  String get removeNote => 'Удалить заметку';

  @override
  String get habitNotFound => 'Привычка не найдена';

  @override
  String get showEarlier => 'Показать прошлые месяцы';

  @override
  String get addNoteToday => 'Добавить заметку за сегодня';

  @override
  String get note => 'Заметка';

  @override
  String noteLabel({required Object note}) {
    return 'Заметка: $note';
  }

  @override
  String get streak => 'Серия';

  @override
  String get daysDone => 'Дней выполнено';

  @override
  String get timelineHint =>
      'Нажмите на день, чтобы поставить или снять отметку. Удерживайте, чтобы добавить заметку.';

  @override
  String get timelineHintValues =>
      'Нажмите на день, чтобы поставить или снять отметку. Удерживайте, чтобы добавить заметку или значение.';

  @override
  String monthDoneCount({required int count}) {
    return 'Выполнено: $count';
  }

  @override
  String get habitStarted => 'Начало привычки';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Серия: $count дня!',
      many: 'Серия: $count дней!',
      few: 'Серия: $count дня!',
      one: 'Серия: $count день!',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Серия: $count недели!',
      many: 'Серия: $count недель!',
      few: 'Серия: $count недели!',
      one: 'Серия: $count неделя!',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Серия: $count месяца!',
      many: 'Серия: $count месяцев!',
      few: 'Серия: $count месяца!',
      one: 'Серия: $count месяц!',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone Так держать.';
  }

  @override
  String targetLine({required Object amount}) {
    return 'норма $amount';
  }

  @override
  String get enterValue => 'Введите значение';

  @override
  String get liveTimer => 'Таймер';

  @override
  String get quickAdd => 'БЫСТРО ДОБАВИТЬ';

  @override
  String get hitTarget => 'До нормы';

  @override
  String get noteHeader => 'ЗАМЕТКА';

  @override
  String get noteHint => 'Как всё прошло? (необязательно)';

  @override
  String get monthlyGoal => 'Цель на месяц';

  @override
  String get weeklyGoal => 'Цель на неделю';

  @override
  String get currentStreak => 'Текущая серия';

  @override
  String doneOfDays({required int done, required int goal}) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$done из $goal дня',
      many: '$done из $goal дней',
      few: '$done из $goal дней',
      one: '$done из $goal дня',
    );
    return '$_temp0';
  }

  @override
  String saveAmount({required Object amount}) {
    return 'Сохранить $amount';
  }

  @override
  String subtractAmount({required Object amount}) {
    return 'Убавить $amount';
  }

  @override
  String addAmount({required Object amount}) {
    return 'Добавить $amount';
  }

  @override
  String get noTarget => 'Без дневной нормы';

  @override
  String percentOfTarget({required Object percent}) {
    return '$percent% дневной нормы';
  }

  @override
  String amountToGo({required Object amount}) {
    return 'Осталось $amount';
  }

  @override
  String get targetReached => 'Норма выполнена';

  @override
  String get timerOnlyTime =>
      'Таймер работает для привычек, которые измеряются в минутах или часах.';

  @override
  String get pause => 'Пауза';

  @override
  String get start => 'Старт';

  @override
  String get resume => 'Продолжить';

  @override
  String get addToLog => 'Записать';

  @override
  String quickAddAmount({required Object amount}) {
    return 'Быстро добавить $amount';
  }

  @override
  String get target => 'Норма';

  @override
  String fillToTarget({required Object amount}) {
    return 'Дополнить до нормы, $amount';
  }

  @override
  String get clear => 'Сбросить';

  @override
  String get clearToZero => 'Сбросить до нуля';

  @override
  String typeAmount({required Object unit}) {
    return 'Введите значение ($unit)';
  }

  @override
  String get noteOptional => 'Заметка (необязательно)';

  @override
  String get timerAndMore => 'Таймер и другое';

  @override
  String get options => 'Параметры';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'Шаг $step из $total';
  }

  @override
  String get continueButton => 'Далее';

  @override
  String get saveChanges => 'Сохранить изменения';

  @override
  String get createHabit => 'Создать привычку';

  @override
  String get whatTracking => 'Что будете отслеживать?';

  @override
  String get whatTrackingBody =>
      'Выберите, когда день считается выполненным. Это можно изменить позже.';

  @override
  String get typeTick => 'Отметка';

  @override
  String get typeTickBody => 'Выполнено или нет, раз в день';

  @override
  String get typeMeasurable => 'Измеримая';

  @override
  String get typeMeasurableBody =>
      'Записывайте число: время, расстояние, страницы, повторы';

  @override
  String get direction => 'ТИП ПРИВЫЧКИ';

  @override
  String get buildIt => 'Развить';

  @override
  String get quitIt => 'Бросить';

  @override
  String get buildBody =>
      'Полезная привычка. Каждый выполненный день продлевает серию.';

  @override
  String get quitBody =>
      'То, от чего вы хотите отказаться. Каждый день без срыва продлевает серию, а срыв её обнуляет.';

  @override
  String get makeItYours => 'Сделайте её своей';

  @override
  String get makeItYoursBody =>
      'Название, значок и свечение, которые заметны с первого взгляда.';

  @override
  String get nameHeader => 'НАЗВАНИЕ';

  @override
  String get nameHint => 'напр., утренняя пробежка';

  @override
  String get iconHeader => 'ЗНАЧОК';

  @override
  String iconLabel({required Object icon}) {
    return 'Значок: $icon';
  }

  @override
  String get glowHeader => 'СВЕЧЕНИЕ';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'Лайм',
      'Cyan': 'Голубой',
      'Pink': 'Розовый',
      'Violet': 'Фиолетовый',
      'Orange': 'Оранжевый',
      'Yellow': 'Жёлтый',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => 'В чём измерять?';

  @override
  String get howOften => 'Как часто?';

  @override
  String get unitHeader => 'ЕДИНИЦА';

  @override
  String get customUnit => 'Своя единица';

  @override
  String get customUnitHint => 'напр., круги';

  @override
  String get custom => 'Своя';

  @override
  String get dailyTargetHeader => 'ДНЕВНАЯ НОРМА (НЕОБЯЗАТЕЛЬНО)';

  @override
  String get noTargetHint =>
      'Оставьте пустым, и день засчитается при любом записанном значении.';

  @override
  String get goalHeader => 'ЦЕЛЬ';

  @override
  String get everyDay => 'Каждый день';

  @override
  String get weekly => 'В неделю';

  @override
  String get monthly => 'В месяц';

  @override
  String get fewerDaysWeek => 'Меньше дней в неделю';

  @override
  String get fewerDaysMonth => 'Меньше дней в месяц';

  @override
  String get moreDaysWeek => 'Больше дней в неделю';

  @override
  String get moreDaysMonth => 'Больше дней в месяц';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'дня в неделю',
      many: 'дней в неделю',
      few: 'дня в неделю',
      one: 'день в неделю',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'дня в месяц',
      many: 'дней в месяц',
      few: 'дня в месяц',
      one: 'день в месяц',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ставьте отметку $count дня в неделю. Выходные не прерывают серию.',
      many:
          'Ставьте отметку $count дней в неделю. Выходные не прерывают серию.',
      few: 'Ставьте отметку $count дня в неделю. Выходные не прерывают серию.',
      one: 'Ставьте отметку $count день в неделю. Выходные не прерывают серию.',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ставьте отметку $count дня в месяц. Выходные не прерывают серию.',
      many: 'Ставьте отметку $count дней в месяц. Выходные не прерывают серию.',
      few: 'Ставьте отметку $count дня в месяц. Выходные не прерывают серию.',
      one: 'Ставьте отметку $count день в месяц. Выходные не прерывают серию.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Выполняйте норму $count дня в неделю. Выходные не прерывают серию.',
      many:
          'Выполняйте норму $count дней в неделю. Выходные не прерывают серию.',
      few: 'Выполняйте норму $count дня в неделю. Выходные не прерывают серию.',
      one:
          'Выполняйте норму $count день в неделю. Выходные не прерывают серию.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Выполняйте норму $count дня в месяц. Выходные не прерывают серию.',
      many:
          'Выполняйте норму $count дней в месяц. Выходные не прерывают серию.',
      few: 'Выполняйте норму $count дня в месяц. Выходные не прерывают серию.',
      one: 'Выполняйте норму $count день в месяц. Выходные не прерывают серию.',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => 'Где ей место?';

  @override
  String get categoryHeader => 'КАТЕГОРИЯ';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'Фитнес',
      'Health': 'Здоровье',
      'Nutrition': 'Питание',
      'Study': 'Учёба',
      'Work': 'Работа',
      'Music': 'Музыка',
      'Art': 'Искусство',
      'Finances': 'Финансы',
      'Social': 'Общение',
      'Morning': 'Утро',
      'Evening': 'Вечер',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => 'Новая категория';

  @override
  String get newCategoryHint => 'напр., осознанность';

  @override
  String get remindMe => 'Напоминать';

  @override
  String get remindMeBody => 'Подскажем в выбранное время';

  @override
  String get reminder => 'Напоминание';

  @override
  String reminderTime({required Object time}) {
    return 'Время напоминания, $time. Изменить';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'Фитнес',
      'Health': 'Здоровье',
      'Mind': 'Душа',
      'Learn': 'Учёба',
      'Work': 'Работа',
      'Money': 'Деньги',
      'Food': 'Еда',
      'Home': 'Дом',
      'Social': 'Общение',
      'Travel': 'Поездки',
      'Hobbies': 'Хобби',
      'Quit': 'Бросить',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'Бег',
      'Gym': 'Спортзал',
      'Read': 'Чтение',
      'Water': 'Вода',
      'Music': 'Музыка',
      'Sleep': 'Сон',
      'Heart': 'Сердце',
      'Energy': 'Энергия',
      'Focus': 'Концентрация',
      'Fire': 'Огонь',
      'Quit': 'Отказ',
      'Money': 'Деньги',
      'Walk': 'Ходьба',
      'Cycle': 'Велосипед',
      'Swim': 'Плавание',
      'Yoga': 'Йога',
      'Hike': 'Поход',
      'Sports': 'Спорт',
      'Tennis': 'Теннис',
      'Basketball': 'Баскетбол',
      'Martialarts': 'Единоборства',
      'Stretch': 'Растяжка',
      'Meds': 'Лекарства',
      'Vitamins': 'Витамины',
      'Weighin': 'Взвешивание',
      'Hygiene': 'Гигиена',
      'Sunlight': 'Солнечный свет',
      'Checkup': 'Осмотр у врача',
      'Skincare': 'Уход за кожей',
      'Rest': 'Отдых',
      'Meditate': 'Медитация',
      'Journal': 'Дневник',
      'Gratitude': 'Благодарность',
      'Mood': 'Настроение',
      'Breathe': 'Дыхание',
      'Pray': 'Молитва',
      'Study': 'Учёба',
      'Language': 'Язык',
      'Code': 'Программирование',
      'Podcast': 'Подкаст',
      'Idea': 'Идея',
      'Science': 'Наука',
      'Write': 'Письмо',
      'Work': 'Работа',
      'Tasks': 'Задачи',
      'Inbox': 'Входящие',
      'Plan': 'План',
      'Timer': 'Таймер',
      'Desk': 'Работа за компьютером',
      'Goal': 'Цель',
      'Save': 'Накопления',
      'Budget': 'Бюджет',
      'Invest': 'Инвестиции',
      'Nospend': 'День без трат',
      'Bills': 'Счета',
      'Eatwell': 'Здоровое питание',
      'Cook': 'Готовка',
      'Veggies': 'Овощи',
      'Fruit': 'Фрукты',
      'Breakfast': 'Завтрак',
      'Coffee': 'Кофе',
      'Tea': 'Чай',
      'Mealprep': 'Заготовка еды',
      'Clean': 'Уборка',
      'Laundry': 'Стирка',
      'Dishes': 'Посуда',
      'Makebed': 'Заправить постель',
      'Plants': 'Растения',
      'Pet': 'Питомец',
      'Chores': 'Домашние дела',
      'Recycle': 'Переработка',
      'Family': 'Семья',
      'Friends': 'Друзья',
      'Call': 'Звонок',
      'Message': 'Сообщение',
      'Kids': 'Дети',
      'Datenight': 'Свидание',
      'Gift': 'Подарок',
      'Volunteer': 'Волонтёрство',
      'Travel': 'Путешествие',
      'Drive': 'Вождение',
      'Train': 'Поезд',
      'Commute': 'Дорога на работу',
      'Explore': 'Исследование',
      'Luggage': 'Багаж',
      'Map': 'Карта',
      'Beach': 'Пляж',
      'Outdoors': 'Природа',
      'Camp': 'Кемпинг',
      'City': 'Город',
      'Sail': 'Парусный спорт',
      'Art': 'Искусство',
      'Photo': 'Фото',
      'Games': 'Игры',
      'Piano': 'Пианино',
      'Garden': 'Сад',
      'Movies': 'Кино',
      'Craft': 'Рукоделие',
      'Dance': 'Танцы',
      'Sing': 'Пение',
      'Puzzle': 'Головоломка',
      'Nosmoking': 'Без курения',
      'Noalcohol': 'Без алкоголя',
      'Lessphone': 'Меньше телефона',
      'Nojunkfood': 'Без фастфуда',
      'Nosugar': 'Без сахара',
      'LessTV': 'Меньше ТВ',
      'Nosnooze': 'Подъём по первому будильнику',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => 'Настройки';

  @override
  String get lookHeader => 'ОФОРМЛЕНИЕ';

  @override
  String get theme => 'Тема';

  @override
  String get themeNeonDark => 'Тёмный неон';

  @override
  String get glowColor => 'Цвет свечения';

  @override
  String get preferencesHeader => 'ПРЕДПОЧТЕНИЯ';

  @override
  String get language => 'Язык';

  @override
  String get languageSystem => 'Как на телефоне';

  @override
  String get weekStartsOn => 'Начало недели';

  @override
  String get reminders => 'Напоминания';

  @override
  String get remindersOff => 'Выключены для всех привычек';

  @override
  String get remindersBlocked =>
      'Уведомления заблокированы. Нажмите, чтобы разрешить.';

  @override
  String get remindersInexact =>
      'Могут опаздывать до часа. Нажмите, чтобы приходили вовремя.';

  @override
  String get remindersOn => 'Сигнал на этом телефоне в заданное время';

  @override
  String get celebrations => 'Поздравления';

  @override
  String get celebrationsBody => 'Салют, когда выполнены все привычки';

  @override
  String get yourDataHeader => 'ВАШИ ДАННЫЕ';

  @override
  String get archivedHabits => 'Привычки в архиве';

  @override
  String addCount({required int count}) {
    return 'Добавить $count';
  }

  @override
  String get eraseAll => 'Стереть все привычки';

  @override
  String get eraseAllTitle => 'Стереть все привычки?';

  @override
  String get eraseAllBody =>
      'Все привычки и их история будут удалены с этого устройства.';

  @override
  String get erase => 'Стереть';

  @override
  String get archivedEmpty =>
      'Архив пуст. Отправьте привычку в архив через её параметры, чтобы приостановить её и не потерять историю.';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit, в архиве. Параметры';
  }

  @override
  String get aboutHeader => 'О ПРИЛОЖЕНИИ';

  @override
  String get version => 'Версия';

  @override
  String get backupHeader => 'РЕЗЕРВНАЯ КОПИЯ';

  @override
  String get cloudBackup => 'Копия в облаке';

  @override
  String get backupUnsupported => 'Доступно в приложениях для Android и iPhone';

  @override
  String get connected => 'Подключено';

  @override
  String get backupOff =>
      'Выключено. Привычки хранятся только на этом телефоне.';

  @override
  String get connecting => 'Подключение…';

  @override
  String get connect => 'Подключить';

  @override
  String get disconnect => 'Отключить';

  @override
  String disconnectTitle({required Object provider}) {
    return 'Отключить $provider?';
  }

  @override
  String disconnectBody({required Object provider}) {
    return 'Автоматическое копирование остановится. Последняя резервная копия останется в $provider, и её можно будет восстановить позже.';
  }

  @override
  String get autoBackup => 'Автокопирование';

  @override
  String get autoBackupOff => 'Только по кнопке «Создать копию»';

  @override
  String get autoBackupDaily =>
      'При открытии приложения, если последней копии больше суток';

  @override
  String get autoBackupWeekly =>
      'При открытии приложения, если последней копии больше недели';

  @override
  String get frequencyOff => 'Выкл.';

  @override
  String get frequencyDaily => 'Ежедневно';

  @override
  String get frequencyWeekly => 'Еженедельно';

  @override
  String get backUpNow => 'Создать копию';

  @override
  String get backingUp => 'Копирование…';

  @override
  String get noBackupYet => 'Резервной копии пока нет';

  @override
  String lastBackup({required Object when}) {
    return 'Последняя копия: $when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date, $time';
  }

  @override
  String get restoreFromBackup => 'Восстановить из копии';

  @override
  String get restoreFromBackupBody => 'Заменит привычки на этом телефоне';

  @override
  String get restoreTitle => 'Восстановить копию?';

  @override
  String restoreBody({required Object when}) {
    return 'Резервная копия ($when) заменит все привычки и настройки на этом телефоне.';
  }

  @override
  String connectedTo({required Object provider}) {
    return '$provider: подключено.';
  }

  @override
  String get disconnectedNotice =>
      'Отключено. Ваша резервная копия сохранилась.';

  @override
  String backedUpTo({required Object provider}) {
    return 'Резервная копия сохранена в $provider.';
  }

  @override
  String noBackupIn({required Object provider}) {
    return 'В $provider пока нет резервной копии.';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Из копии восстановлено $count привычки.',
      many: 'Из копии восстановлено $count привычек.',
      few: 'Из копии восстановлены $count привычки.',
      one: 'Из копии восстановлена $count привычка.',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed =>
      'С резервной копией что-то пошло не так. Попробуйте ещё раз.';

  @override
  String get backupAccessDenied => 'Доступ к Google Drive не разрешён.';

  @override
  String get backupSignInCancelled => 'Вход в Google отменён.';

  @override
  String get backupSignInFailed => 'Не удалось войти в Google.';

  @override
  String get backupSignInAgain =>
      'Нужно снова войти в Google Drive. Откройте «Настройки» и нажмите «Создать копию».';

  @override
  String get backupOffline =>
      'Не удалось связаться с Google Drive. Проверьте подключение и попробуйте ещё раз.';

  @override
  String get backupStorageFull => 'Хранилище Google заполнено.';

  @override
  String get backupRefused =>
      'Google Drive отказал в доступе. Отключите и снова подключите его в разделе «Настройки».';

  @override
  String get backupServerProblem => 'Сбой в Google Drive. Попробуйте позже.';

  @override
  String get backupICloudOff =>
      'iCloud выключен. Войдите в iCloud и включите iCloud Drive в приложении «Настройки» на iPhone.';

  @override
  String get backupICloudProblem => 'Сбой в iCloud. Попробуйте позже.';

  @override
  String get backupNotOurs => 'Это не резервная копия Neon Habit Tracker.';

  @override
  String get backupNewerVersion =>
      'Эта копия создана в более новой версии приложения. Обновите приложение, чтобы восстановить её.';

  @override
  String get backupDamaged => 'Файл резервной копии повреждён.';

  @override
  String get ringOnTimeTitle => 'Напоминать вовремя?';

  @override
  String get ringOnTimeBody =>
      'Чтобы сигнал звучал минута в минуту, разрешите Neon будильники и напоминания в Android. Без этого напоминания могут опаздывать до часа.';

  @override
  String get notNow => 'Не сейчас';

  @override
  String get allow => 'Разрешить';

  @override
  String get channelName => 'Напоминания о привычках';

  @override
  String get channelDescription =>
      'Подсказка в заданное для каждой привычки время';

  @override
  String get reminderQuit => 'Не сбивайтесь с пути. Отметьте сегодняшний день.';

  @override
  String reminderAmount({required Object amount}) {
    return 'Пора: $amount. Нажмите, чтобы записать.';
  }

  @override
  String get reminderCheckIn => 'Пора отметиться. Не прерывайте серию.';

  @override
  String get updateTapToCheck => 'Нажмите, чтобы проверить обновления';

  @override
  String get updateChecking => 'Проверка обновлений…';

  @override
  String get updateLatest => 'У вас последняя версия';

  @override
  String get updateAvailable => 'Есть обновление. Нажмите, чтобы обновить.';

  @override
  String updateVersionOut({required Object version}) {
    return 'Вышла версия $version. Нажмите, чтобы обновить.';
  }

  @override
  String get updateDownloading => 'Загрузка обновления…';

  @override
  String get updateDownloaded =>
      'Обновление загружено. Нажмите, чтобы перезапустить.';

  @override
  String get updateFailed =>
      'Обновление не завершилось. Нажмите, чтобы повторить.';

  @override
  String get updateFailedSnack =>
      'Обновление не завершилось. Повторить можно в разделе «Настройки».';

  @override
  String get updateReadyTitle => 'Обновление готово';

  @override
  String get updateReadyBody =>
      'Новая версия Neon загружена. Перезапустите приложение, чтобы завершить установку. Ваши привычки останутся без изменений.';

  @override
  String get restartNow => 'Перезапустить';

  @override
  String get updateNeededTitle => 'Нужно обновление';

  @override
  String get updateNeededBody =>
      'Этой версии Neon требуется важное исправление. Обновите приложение, чтобы и дальше отслеживать привычки. Ваши привычки останутся без изменений.';

  @override
  String get update => 'Обновить';

  @override
  String get newVersionTitle => 'Доступна новая версия';

  @override
  String get newVersionBody =>
      'Вышла новая версия Neon с исправлениями и улучшениями. Обновите сейчас или продолжайте и обновите позже.';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'Вышла версия Neon $version с исправлениями и улучшениями. Обновите сейчас или продолжайте и обновите позже.';
  }

  @override
  String get later => 'Позже';
}
