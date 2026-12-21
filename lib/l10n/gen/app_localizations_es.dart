// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get navToday => 'Hoy';

  @override
  String get navWeek => 'Semana';

  @override
  String get navInsights => 'Análisis';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get addHabit => 'Agregar un hábito';

  @override
  String get undo => 'Deshacer';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get add => 'Agregar';

  @override
  String get back => 'Atrás';

  @override
  String get close => 'Cerrar';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semanas',
      one: '1 semana',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses',
      one: '1 mes',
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
      'hr': 'h',
      'min': 'min',
      'km': 'km',
      'mi': 'mi',
      'pages': 'pág',
      'glasses': 'vasos',
      'reps': 'reps',
      'kcal': 'kcal',
      'words': 'palabras',
      'steps': 'pasos',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · EDITANDO';
  }

  @override
  String get backToToday => 'Volver a hoy';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Racha activa más larga, $count días',
      one: 'Racha activa más larga, 1 día',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => 'Anillo de progreso de hoy';

  @override
  String doneOfTotal({required int done, required int total}) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done de $total hechos',
      one: '$done de $total hecho',
    );
    return '$_temp0';
  }

  @override
  String get onlyMonthlyHint =>
      'Las metas mensuales cuentan para el mes, abajo.';

  @override
  String get addHabitHint => 'Agrega un hábito para empezar.';

  @override
  String get allDone => 'Todo hecho. Tus rachas están a salvo esta noche.';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltan $count hábitos para mantener encendidas tus rachas.',
      one: 'Falta 1 hábito para mantener encendidas tus rachas.',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Todos';

  @override
  String get filterQuitting => 'Dejando';

  @override
  String thisMonthHeader({required Object month}) {
    return 'ESTE MES · $month';
  }

  @override
  String get monthlyNotToday =>
      'Las metas mensuales no cuentan para el progreso de hoy.';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return '$done de $goal esta semana';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return '$done de $goal este mes';
  }

  @override
  String get quittingStart => 'Dejando · empieza hoy';

  @override
  String quittingDay({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dejando · $count días sin recaer',
      one: 'Dejando · 1 día sin recaer',
    );
    return '$_temp0';
  }

  @override
  String get startStreak => 'Empieza una racha hoy';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Racha de $count días',
      one: 'Racha de $count día',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '$habit: meta de $month cumplida';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return 'Agregar $amount a $habit';
  }

  @override
  String markHabitDone({required Object habit}) {
    return 'Marcar $habit como hecho';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return 'Marcar $habit como no hecho';
  }

  @override
  String get openInsights => 'Abrir análisis';

  @override
  String get logAmount => 'Registrar una cantidad';

  @override
  String get habitOptions => 'Opciones del hábito';

  @override
  String doneHeader({required int count}) {
    return 'HECHOS · $count';
  }

  @override
  String get hide => 'Ocultar';

  @override
  String get show => 'Mostrar';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return 'Meta de $month cumplida · registro: $date';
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
      other: 'Meta de $month cumplida · $done de $goal días',
      one: 'Meta de $month cumplida · $done de $goal día',
    );
    return '$_temp0';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '$habit: meta de $month cumplida. Registro: $date.';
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
          '$habit: meta de $month cumplida. $done de $goal días registrados.',
      one: '$habit: meta de $month cumplida. $done de $goal día registrado.',
    );
    return '$_temp0';
  }

  @override
  String showDate({required Object date}) {
    return 'Mostrar $date';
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
    return '$habit: $amount ($date)';
  }

  @override
  String cleanLogged({required Object habit}) {
    return '$habit: día sin recaída registrado';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit: día sin recaída registrado ($date)';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit: día sin recaída quitado';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit: día sin recaída quitado ($date)';
  }

  @override
  String markedDone({required Object habit}) {
    return '$habit: marcado como hecho';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '$habit: marcado como hecho ($date)';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '$habit: marcado como no hecho';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '$habit: marcado como no hecho ($date)';
  }

  @override
  String get noHabits => 'Aún no hay hábitos';

  @override
  String get noHabitsBody =>
      'Crea una rutina o deja un mal hábito. Márcalo o registra un número y mantén encendida la racha.';

  @override
  String get createAHabit => 'Crear un hábito';

  @override
  String get loadSamples => 'Cargar hábitos de ejemplo';

  @override
  String get days => 'Días';

  @override
  String get thisWeek => 'ESTA SEMANA';

  @override
  String get lastWeek => 'SEMANA PASADA';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'HACE $count SEMANAS',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => 'Semana anterior';

  @override
  String get nextWeek => 'Semana siguiente';

  @override
  String get weekScoreSoFar => 'Puntuación semanal hasta ahora';

  @override
  String get weekScore => 'Puntuación semanal';

  @override
  String checkInsHit({required int hits, required int total}) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$hits de $total registros cumplidos',
      one: '$hits de $total registro cumplido',
    );
    return '$_temp0';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count días',
      one: 'Queda 1 día',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty => 'Tus hábitos aparecen aquí, una fila por hábito.';

  @override
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  }) {
    return '$done de $goal en $month';
  }

  @override
  String doneOfWeeklyGoal({required int done, required int goal}) {
    return '$done de $goal · meta semanal';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '$done de 7 días';
  }

  @override
  String get legendDone => 'Hecho';

  @override
  String get legendPartial => 'Parcial';

  @override
  String get legendMissed => 'Perdido';

  @override
  String get legendUpcoming => 'Por venir';

  @override
  String get legendMonthDone => 'Mes cumplido';

  @override
  String get stateDone => 'hecho';

  @override
  String get stateNotDone => 'no hecho';

  @override
  String get statePartlyDone => 'hecho en parte';

  @override
  String get stateUpcoming => 'por venir';

  @override
  String stateDoneForMonth({required Object month}) {
    return 'meta de $month cumplida';
  }

  @override
  String get stateHasNote => 'tiene una nota';

  @override
  String get tapToClear => 'Toca para borrar';

  @override
  String get tapToLog => 'Toca para registrar';

  @override
  String get insightsHeader => 'ANÁLISIS';

  @override
  String get insightsEmpty => 'Aún no hay nada que mostrar';

  @override
  String get insightsEmptyBody =>
      'Tus rachas, tendencias y mejores días aparecen cuando sigues un hábito.';

  @override
  String get openTimeline => 'Abrir cronología';

  @override
  String get streakUnitDay => 'racha\nen días';

  @override
  String get streakUnitWeek => 'racha en\nsemanas';

  @override
  String get streakUnitMonth => 'racha\nen meses';

  @override
  String get bestStreak => 'Mejor racha';

  @override
  String get runningSince => 'Activa desde';

  @override
  String get completion => 'Cumplimiento';

  @override
  String get thisMonth => 'Este mes';

  @override
  String get allTime => 'Todo el tiempo';

  @override
  String get completionTrend => 'Tendencia de cumplimiento';

  @override
  String rangeDays({required int count}) {
    return '${count}d';
  }

  @override
  String trendLabel({required int count}) {
    return 'Tendencia de cumplimiento de los últimos $count días';
  }

  @override
  String get last20Weeks => 'Últimas 20 semanas';

  @override
  String get tapDayToEdit => 'Toca un día para editarlo';

  @override
  String get heatmapLabel =>
      'Mapa de calor de cumplimiento de las últimas 20 semanas';

  @override
  String get bestDays => 'Mejores días';

  @override
  String bestDayWins({required Object weekday}) {
    return 'Gana: $weekday';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday, $percent por ciento';
  }

  @override
  String get streakHistory => 'Historial de rachas';

  @override
  String get noStreaks => 'Aún no hay rachas. Basta un día para empezar.';

  @override
  String sinceToday({required Object date}) {
    return '$date – hoy';
  }

  @override
  String shortDays({required int count}) {
    return '${count}d';
  }

  @override
  String shortWeeks({required int count}) {
    return '${count}sem';
  }

  @override
  String shortMonths({required int count}) {
    return '${count}m';
  }

  @override
  String get timeline => 'Cronología';

  @override
  String get logValue => 'Registrar un valor';

  @override
  String get editHabit => 'Editar hábito';

  @override
  String get restore => 'Restaurar';

  @override
  String get archive => 'Archivar';

  @override
  String get delete => 'Eliminar';

  @override
  String deleteTitle({required Object habit}) {
    return '¿Eliminar $habit?';
  }

  @override
  String get deleteBody =>
      'También se elimina todo su historial. Si lo archivas, el historial se conserva.';

  @override
  String get timelineHeader => 'CRONOLOGÍA';

  @override
  String noteFor({required Object date}) {
    return 'Nota: $date';
  }

  @override
  String editNoteFor({required Object date}) {
    return 'Editar nota: $date';
  }

  @override
  String get howDidItGo => '¿Cómo te fue?';

  @override
  String get markDone => 'Marcar como hecho';

  @override
  String get markNotDone => 'Marcar como no hecho';

  @override
  String get editNote => 'Editar nota';

  @override
  String get addNote => 'Agregar nota';

  @override
  String get removeNote => 'Quitar nota';

  @override
  String get habitNotFound => 'Hábito no encontrado';

  @override
  String get showEarlier => 'Mostrar meses anteriores';

  @override
  String get addNoteToday => 'Agregar nota para hoy';

  @override
  String get note => 'Nota';

  @override
  String noteLabel({required Object note}) {
    return 'Nota: $note';
  }

  @override
  String get streak => 'Racha';

  @override
  String get daysDone => 'Días hechos';

  @override
  String get timelineHint =>
      'Toca un día para marcarlo como hecho o deshacerlo. Mantén presionado para las notas.';

  @override
  String get timelineHintValues =>
      'Toca un día para marcarlo como hecho o deshacerlo. Mantén presionado para notas y valores.';

  @override
  String monthDoneCount({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hechos',
      one: '$count hecho',
    );
    return '$_temp0';
  }

  @override
  String get habitStarted => 'Inicio del hábito';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¡Racha de $count días!',
      one: '¡Racha de $count día!',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¡Racha de $count semanas!',
      one: '¡Racha de $count semana!',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¡Racha de $count meses!',
      one: '¡Racha de $count mes!',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone Sigue así.';
  }

  @override
  String targetLine({required Object amount}) {
    return 'objetivo: $amount';
  }

  @override
  String get enterValue => 'Escribir valor';

  @override
  String get liveTimer => 'Cronómetro';

  @override
  String get quickAdd => 'AGREGAR RÁPIDO';

  @override
  String get hitTarget => 'Completar';

  @override
  String get noteHeader => 'NOTA';

  @override
  String get noteHint => '¿Cómo te fue? (opcional)';

  @override
  String get monthlyGoal => 'Meta mensual';

  @override
  String get weeklyGoal => 'Meta semanal';

  @override
  String get currentStreak => 'Racha actual';

  @override
  String doneOfDays({required int done, required int goal}) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$done de $goal días',
      one: '$done de $goal día',
    );
    return '$_temp0';
  }

  @override
  String saveAmount({required Object amount}) {
    return 'Guardar $amount';
  }

  @override
  String subtractAmount({required Object amount}) {
    return 'Restar $amount';
  }

  @override
  String addAmount({required Object amount}) {
    return 'Agregar $amount';
  }

  @override
  String get noTarget => 'Sin objetivo diario';

  @override
  String percentOfTarget({required Object percent}) {
    return '$percent% del objetivo de hoy';
  }

  @override
  String amountToGo({required Object amount}) {
    return 'Falta: $amount';
  }

  @override
  String get targetReached => 'Objetivo cumplido';

  @override
  String get timerOnlyTime =>
      'El cronómetro es para hábitos que se miden en minutos u horas.';

  @override
  String get pause => 'Pausar';

  @override
  String get start => 'Iniciar';

  @override
  String get resume => 'Reanudar';

  @override
  String get addToLog => 'Agregar al registro';

  @override
  String quickAddAmount({required Object amount}) {
    return 'Agregar $amount, rápido';
  }

  @override
  String get target => 'Objetivo';

  @override
  String fillToTarget({required Object amount}) {
    return 'Completar hasta el objetivo, $amount';
  }

  @override
  String get clear => 'Borrar';

  @override
  String get clearToZero => 'Volver a cero';

  @override
  String typeAmount({required Object unit}) {
    return 'Escribe una cantidad en $unit';
  }

  @override
  String get noteOptional => 'Nota (opcional)';

  @override
  String get timerAndMore => 'Cronómetro y más';

  @override
  String get options => 'Opciones';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'Paso $step de $total';
  }

  @override
  String get continueButton => 'Continuar';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get createHabit => 'Crear hábito';

  @override
  String get whatTracking => '¿Qué quieres seguir?';

  @override
  String get whatTrackingBody =>
      'Elige cuándo un día cuenta como hecho. Puedes cambiarlo después.';

  @override
  String get typeTick => 'Sí o no';

  @override
  String get typeTickBody => 'Hecho o no hecho, una vez al día';

  @override
  String get typeMeasurable => 'Medible';

  @override
  String get typeMeasurableBody =>
      'Registra un número: tiempo, distancia, páginas, repeticiones';

  @override
  String get direction => 'TIPO DE HÁBITO';

  @override
  String get buildIt => 'Adquirir';

  @override
  String get quitIt => 'Dejar';

  @override
  String get buildBody =>
      'Una rutina positiva. Cada día cumplido suma a tu racha.';

  @override
  String get quitBody =>
      'Algo que quieres dejar. Cada día que resistes suma a tu racha; una recaída la reinicia.';

  @override
  String get makeItYours => 'Hazlo tuyo';

  @override
  String get makeItYoursBody =>
      'Un nombre, un ícono y un brillo que reconocerás al instante.';

  @override
  String get nameHeader => 'NOMBRE';

  @override
  String get nameHint => 'p. ej., Correr por la mañana';

  @override
  String get iconHeader => 'ÍCONO';

  @override
  String iconLabel({required Object icon}) {
    return 'Ícono: $icon';
  }

  @override
  String get glowHeader => 'BRILLO';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'Lima',
      'Cyan': 'Cian',
      'Pink': 'Rosa',
      'Violet': 'Violeta',
      'Orange': 'Naranja',
      'Yellow': 'Amarillo',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => '¿Cómo lo mides?';

  @override
  String get howOften => '¿Con qué frecuencia?';

  @override
  String get unitHeader => 'UNIDAD';

  @override
  String get customUnit => 'Unidad personalizada';

  @override
  String get customUnitHint => 'p. ej., vueltas';

  @override
  String get custom => 'Otra';

  @override
  String get dailyTargetHeader => 'OBJETIVO DIARIO (OPCIONAL)';

  @override
  String get noTargetHint =>
      'Déjalo vacío y cualquier valor registrado cuenta como hecho.';

  @override
  String get goalHeader => 'META';

  @override
  String get everyDay => 'Cada día';

  @override
  String get weekly => 'Semanal';

  @override
  String get monthly => 'Mensual';

  @override
  String get fewerDaysWeek => 'Menos días por semana';

  @override
  String get fewerDaysMonth => 'Menos días por mes';

  @override
  String get moreDaysWeek => 'Más días por semana';

  @override
  String get moreDaysMonth => 'Más días por mes';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días por semana',
      one: 'día por semana',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días por mes',
      one: 'día por mes',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Márcalo $count días a la semana. Los días libres nunca rompen la racha.',
      one: 'Márcalo 1 día a la semana. Los días libres nunca rompen la racha.',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Márcalo $count días al mes. Los días libres nunca rompen la racha.',
      one: 'Márcalo 1 día al mes. Los días libres nunca rompen la racha.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Cumple tu objetivo $count días a la semana. Los días libres nunca rompen la racha.',
      one: 'Cumple tu objetivo 1 día a la semana. Los días libres nunca rompen la racha.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Cumple tu objetivo $count días al mes. Los días libres nunca rompen la racha.',
      one: 'Cumple tu objetivo 1 día al mes. Los días libres nunca rompen la racha.',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => '¿Dónde encaja?';

  @override
  String get categoryHeader => 'CATEGORÍA';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'Ejercicio',
      'Health': 'Salud',
      'Nutrition': 'Nutrición',
      'Study': 'Estudio',
      'Work': 'Trabajo',
      'Music': 'Música',
      'Art': 'Arte',
      'Finances': 'Finanzas',
      'Social': 'Social',
      'Morning': 'Mañana',
      'Evening': 'Noche',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => 'Nueva categoría';

  @override
  String get newCategoryHint => 'p. ej., Mindfulness';

  @override
  String get remindMe => 'Recordarme';

  @override
  String get remindMeBody => 'Un aviso a la hora que elijas';

  @override
  String get reminder => 'Recordatorio';

  @override
  String reminderTime({required Object time}) {
    return 'Hora del recordatorio, $time. Cambiar';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'Ejercicio',
      'Health': 'Salud',
      'Mind': 'Mente',
      'Learn': 'Aprender',
      'Work': 'Trabajo',
      'Money': 'Dinero',
      'Food': 'Comida',
      'Home': 'Hogar',
      'Social': 'Social',
      'Travel': 'Viajes',
      'Hobbies': 'Aficiones',
      'Quit': 'Dejar',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'Correr',
      'Gym': 'Gimnasio',
      'Read': 'Leer',
      'Water': 'Agua',
      'Music': 'Música',
      'Sleep': 'Dormir',
      'Heart': 'Corazón',
      'Energy': 'Energía',
      'Focus': 'Concentración',
      'Fire': 'Fuego',
      'Quit': 'Dejar',
      'Money': 'Dinero',
      'Walk': 'Caminar',
      'Cycle': 'Bicicleta',
      'Swim': 'Nadar',
      'Yoga': 'Yoga',
      'Hike': 'Senderismo',
      'Sports': 'Deportes',
      'Tennis': 'Tenis',
      'Basketball': 'Baloncesto',
      'Martialarts': 'Artes marciales',
      'Stretch': 'Estirar',
      'Meds': 'Medicinas',
      'Vitamins': 'Vitaminas',
      'Weighin': 'Pesarse',
      'Hygiene': 'Higiene',
      'Sunlight': 'Luz solar',
      'Checkup': 'Chequeo médico',
      'Skincare': 'Cuidado de la piel',
      'Rest': 'Descansar',
      'Meditate': 'Meditar',
      'Journal': 'Diario',
      'Gratitude': 'Gratitud',
      'Mood': 'Ánimo',
      'Breathe': 'Respirar',
      'Pray': 'Rezar',
      'Study': 'Estudiar',
      'Language': 'Idioma',
      'Code': 'Programar',
      'Podcast': 'Pódcast',
      'Idea': 'Idea',
      'Science': 'Ciencia',
      'Write': 'Escribir',
      'Work': 'Trabajo',
      'Tasks': 'Tareas',
      'Inbox': 'Bandeja de entrada',
      'Plan': 'Planificar',
      'Timer': 'Temporizador',
      'Desk': 'Escritorio',
      'Goal': 'Meta',
      'Save': 'Ahorrar',
      'Budget': 'Presupuesto',
      'Invest': 'Invertir',
      'Nospend': 'Sin gastar',
      'Bills': 'Facturas',
      'Eatwell': 'Comer bien',
      'Cook': 'Cocinar',
      'Veggies': 'Verduras',
      'Fruit': 'Fruta',
      'Breakfast': 'Desayuno',
      'Coffee': 'Café',
      'Tea': 'Té',
      'Mealprep': 'Preparar comidas',
      'Clean': 'Limpiar',
      'Laundry': 'Lavar la ropa',
      'Dishes': 'Lavar los platos',
      'Makebed': 'Hacer la cama',
      'Plants': 'Plantas',
      'Pet': 'Mascota',
      'Chores': 'Tareas del hogar',
      'Recycle': 'Reciclar',
      'Family': 'Familia',
      'Friends': 'Amistades',
      'Call': 'Llamar',
      'Message': 'Mensaje',
      'Kids': 'Niños',
      'Datenight': 'Cita romántica',
      'Gift': 'Regalo',
      'Volunteer': 'Voluntariado',
      'Travel': 'Viajar',
      'Drive': 'Conducir',
      'Train': 'Tren',
      'Commute': 'Ir al trabajo',
      'Explore': 'Explorar',
      'Luggage': 'Equipaje',
      'Map': 'Mapa',
      'Beach': 'Playa',
      'Outdoors': 'Aire libre',
      'Camp': 'Acampar',
      'City': 'Ciudad',
      'Sail': 'Navegar',
      'Art': 'Arte',
      'Photo': 'Foto',
      'Games': 'Juegos',
      'Piano': 'Piano',
      'Garden': 'Jardín',
      'Movies': 'Películas',
      'Craft': 'Manualidades',
      'Dance': 'Bailar',
      'Sing': 'Cantar',
      'Puzzle': 'Rompecabezas',
      'Nosmoking': 'No fumar',
      'Noalcohol': 'Sin alcohol',
      'Lessphone': 'Menos teléfono',
      'Nojunkfood': 'Sin comida chatarra',
      'Nosugar': 'Sin azúcar',
      'LessTV': 'Menos TV',
      'Nosnooze': 'Sin posponer la alarma',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => 'Ajustes';

  @override
  String get lookHeader => 'APARIENCIA';

  @override
  String get theme => 'Tema';

  @override
  String get themeNeonDark => 'Neón oscuro';

  @override
  String get glowColor => 'Color del brillo';

  @override
  String get preferencesHeader => 'PREFERENCIAS';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Igual que el teléfono';

  @override
  String get weekStartsOn => 'Inicio de la semana';

  @override
  String get reminders => 'Recordatorios';

  @override
  String get remindersOff => 'Desactivados en todos los hábitos';

  @override
  String get remindersBlocked =>
      'Las notificaciones están bloqueadas. Toca para permitirlas.';

  @override
  String get remindersInexact =>
      'Pueden llegar hasta una hora tarde. Toca para que suenen a tiempo.';

  @override
  String get remindersOn => 'Suenan en este teléfono a la hora de cada hábito';

  @override
  String get celebrations => 'Celebraciones';

  @override
  String get celebrationsBody =>
      'Un festejo cuando completas todos los hábitos';

  @override
  String get yourDataHeader => 'TUS DATOS';

  @override
  String get archivedHabits => 'Hábitos archivados';

  @override
  String addCount({required int count}) {
    return 'Agregar $count';
  }

  @override
  String get eraseAll => 'Borrar todos los hábitos';

  @override
  String get eraseAllTitle => '¿Borrar todos los hábitos?';

  @override
  String get eraseAllBody =>
      'Se eliminarán de este dispositivo todos los hábitos y su historial.';

  @override
  String get erase => 'Borrar';

  @override
  String get archivedEmpty =>
      'No hay nada archivado. Archiva un hábito desde sus opciones para pausarlo sin perder su historial.';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit, archivado. Opciones';
  }

  @override
  String get aboutHeader => 'ACERCA DE';

  @override
  String get version => 'Versión';

  @override
  String get backupHeader => 'COPIA DE SEGURIDAD';

  @override
  String get cloudBackup => 'Copia en la nube';

  @override
  String get backupUnsupported =>
      'Disponible en las apps para Android y iPhone';

  @override
  String get connected => 'Conectado';

  @override
  String get backupOff =>
      'Desactivada. Tus hábitos se quedan en este teléfono.';

  @override
  String get connecting => 'Conectando…';

  @override
  String get connect => 'Conectar';

  @override
  String get disconnect => 'Desconectar';

  @override
  String disconnectTitle({required Object provider}) {
    return '¿Desconectar $provider?';
  }

  @override
  String disconnectBody({required Object provider}) {
    return 'Se detienen las copias automáticas. Tu última copia queda en $provider para que puedas restaurarla después.';
  }

  @override
  String get autoBackup => 'Copia automática';

  @override
  String get autoBackupOff => 'Solo cuando tocas “Crear copia ahora”';

  @override
  String get autoBackupDaily =>
      'Al abrir la app, si la última copia tiene más de un día';

  @override
  String get autoBackupWeekly =>
      'Al abrir la app, si la última copia tiene más de una semana';

  @override
  String get frequencyOff => 'Nunca';

  @override
  String get frequencyDaily => 'Diaria';

  @override
  String get frequencyWeekly => 'Semanal';

  @override
  String get backUpNow => 'Crear copia ahora';

  @override
  String get backingUp => 'Creando copia…';

  @override
  String get noBackupYet => 'Aún no hay copias';

  @override
  String lastBackup({required Object when}) {
    return 'Última copia: $when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date, $time';
  }

  @override
  String get restoreFromBackup => 'Restaurar desde la copia';

  @override
  String get restoreFromBackupBody => 'Reemplaza los hábitos de este teléfono';

  @override
  String get restoreTitle => '¿Restaurar la copia?';

  @override
  String restoreBody({required Object when}) {
    return 'La copia ($when) reemplaza todos los hábitos y ajustes de este teléfono.';
  }

  @override
  String connectedTo({required Object provider}) {
    return 'Conectado a $provider.';
  }

  @override
  String get disconnectedNotice => 'Desconectado. Tu copia sigue ahí.';

  @override
  String backedUpTo({required Object provider}) {
    return 'Copia guardada en $provider.';
  }

  @override
  String noBackupIn({required Object provider}) {
    return 'Aún no hay ninguna copia en $provider.';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se restauraron $count hábitos de tu copia.',
      one: 'Se restauró 1 hábito de tu copia.',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed => 'Algo salió mal con la copia. Inténtalo de nuevo.';

  @override
  String get backupAccessDenied => 'No se permitió el acceso a Google Drive.';

  @override
  String get backupSignInCancelled =>
      'Se canceló el inicio de sesión en Google.';

  @override
  String get backupSignInFailed => 'No se pudo iniciar sesión en Google.';

  @override
  String get backupSignInAgain =>
      'Google Drive necesita que vuelvas a iniciar sesión. Abre Ajustes y toca “Crear copia ahora”.';

  @override
  String get backupOffline =>
      'No se pudo conectar con Google Drive. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get backupStorageFull => 'Tu almacenamiento de Google está lleno.';

  @override
  String get backupRefused =>
      'Google Drive rechazó el acceso. Desconecta y vuelve a conectar en Ajustes.';

  @override
  String get backupServerProblem =>
      'Google Drive tuvo un problema. Inténtalo más tarde.';

  @override
  String get backupICloudOff =>
      'iCloud está desactivado. Inicia sesión en iCloud y activa iCloud Drive en la app Ajustes del iPhone.';

  @override
  String get backupICloudProblem =>
      'iCloud tuvo un problema. Inténtalo más tarde.';

  @override
  String get backupNotOurs => 'Esta no es una copia de Neon Habit Tracker.';

  @override
  String get backupNewerVersion =>
      'Esta copia se creó con una versión más reciente de la app. Actualiza la app para restaurarla.';

  @override
  String get backupDamaged => 'El archivo de la copia está dañado.';

  @override
  String get ringOnTimeTitle => '¿Sonar a tiempo?';

  @override
  String get ringOnTimeBody =>
      'Para sonar en el minuto exacto que elegiste, Android necesita que permitas alarmas y recordatorios para Neon. Sin eso, los recordatorios pueden llegar hasta una hora tarde.';

  @override
  String get notNow => 'Ahora no';

  @override
  String get allow => 'Permitir';

  @override
  String get channelName => 'Recordatorios de hábitos';

  @override
  String get channelDescription =>
      'Un aviso a la hora que elegiste para cada hábito';

  @override
  String get reminderQuit => 'No te desvíes. Registra tu día de hoy.';

  @override
  String reminderAmount({required Object amount}) {
    return 'Es hora: $amount. Toca para registrar.';
  }

  @override
  String get reminderCheckIn =>
      'Es hora de registrar. Mantén encendida tu racha.';

  @override
  String get updateTapToCheck => 'Toca para buscar actualizaciones';

  @override
  String get updateChecking => 'Buscando actualizaciones…';

  @override
  String get updateLatest => 'Tienes la última versión';

  @override
  String get updateAvailable =>
      'Actualización disponible. Toca para actualizar.';

  @override
  String updateVersionOut({required Object version}) {
    return 'Ya salió la versión $version. Toca para actualizar.';
  }

  @override
  String get updateDownloading => 'Descargando la actualización…';

  @override
  String get updateDownloaded =>
      'Actualización descargada. Toca para reiniciar.';

  @override
  String get updateFailed =>
      'La actualización no terminó. Toca para reintentar.';

  @override
  String get updateFailedSnack =>
      'La actualización no terminó. Puedes reintentarlo en Ajustes.';

  @override
  String get updateReadyTitle => 'Actualización lista';

  @override
  String get updateReadyBody =>
      'Se descargó la nueva versión de Neon. Reinicia para terminar de instalarla. Tus hábitos se quedan tal como están.';

  @override
  String get restartNow => 'Reiniciar ahora';

  @override
  String get updateNeededTitle => 'Actualización necesaria';

  @override
  String get updateNeededBody =>
      'Esta versión de Neon necesita una corrección importante. Actualiza para seguir registrando tus hábitos. Tus hábitos se quedan tal como están.';

  @override
  String get update => 'Actualizar';

  @override
  String get newVersionTitle => 'Nueva versión disponible';

  @override
  String get newVersionBody =>
      'Ya salió una nueva versión de Neon con correcciones y mejoras. Actualiza ahora o sigue y hazlo más tarde.';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'Ya salió Neon $version con correcciones y mejoras. Actualiza ahora o sigue y hazlo más tarde.';
  }

  @override
  String get later => 'Más tarde';
}
