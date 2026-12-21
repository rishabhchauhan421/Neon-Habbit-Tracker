// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get navToday => 'Hoje';

  @override
  String get navWeek => 'Semana';

  @override
  String get navInsights => 'Análises';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get addHabit => 'Adicionar hábito';

  @override
  String get undo => 'Desfazer';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Salvar';

  @override
  String get add => 'Adicionar';

  @override
  String get back => 'Voltar';

  @override
  String get close => 'Fechar';

  @override
  String get today => 'Hoje';

  @override
  String get yesterday => 'Ontem';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '$count dia',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semanas',
      one: '$count semana',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses',
      one: '$count mês',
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
      'glasses': 'copos',
      'reps': 'reps',
      'kcal': 'kcal',
      'words': 'palavras',
      'steps': 'passos',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · EDITANDO';
  }

  @override
  String get backToToday => 'Voltar para hoje';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Maior sequência ativa, $count dias',
      one: 'Maior sequência ativa, $count dia',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => 'Anel de progresso de hoje';

  @override
  String doneOfTotal({required int done, required int total}) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done de $total feitos',
      one: '$done de $total feito',
    );
    return '$_temp0';
  }

  @override
  String get onlyMonthlyHint => 'As metas mensais contam para o mês, abaixo.';

  @override
  String get addHabitHint => 'Adicione um hábito para começar.';

  @override
  String get allDone => 'Tudo feito. Suas sequências estão a salvo hoje.';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam $count hábitos para manter suas sequências acesas.',
      one: 'Falta $count hábito para manter suas sequências acesas.',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Todos';

  @override
  String get filterQuitting => 'Largando';

  @override
  String thisMonthHeader({required Object month}) {
    return 'ESTE MÊS · $month';
  }

  @override
  String get monthlyNotToday =>
      'As metas mensais não contam para o progresso de hoje.';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return '$done de $goal esta semana';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return '$done de $goal este mês';
  }

  @override
  String get quittingStart => 'Largando · comece hoje';

  @override
  String quittingDay({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Largando · $count dias sem recaída',
      one: 'Largando · $count dia sem recaída',
    );
    return '$_temp0';
  }

  @override
  String get startStreak => 'Comece uma sequência hoje';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sequência de $count dias',
      one: 'Sequência de $count dia',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '$habit: meta de $month cumprida';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return 'Adicionar $amount a $habit';
  }

  @override
  String markHabitDone({required Object habit}) {
    return 'Marcar $habit como feito';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return 'Marcar $habit como não feito';
  }

  @override
  String get openInsights => 'Abrir análises';

  @override
  String get logAmount => 'Registrar uma quantidade';

  @override
  String get habitOptions => 'Opções do hábito';

  @override
  String doneHeader({required int count}) {
    return 'FEITOS · $count';
  }

  @override
  String get hide => 'Ocultar';

  @override
  String get show => 'Mostrar';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return 'Meta de $month cumprida · registro: $date';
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
      other: 'Meta de $month cumprida · $done de $goal dias',
      one: 'Meta de $month cumprida · $done de $goal dia',
    );
    return '$_temp0';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '$habit: meta de $month cumprida. Registro: $date.';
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
          '$habit: meta de $month cumprida. $done de $goal dias registrados.',
      one: '$habit: meta de $month cumprida. $done de $goal dia registrado.',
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
    return '$habit: dia sem recaída registrado';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit: dia sem recaída registrado ($date)';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit: dia sem recaída removido';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit: dia sem recaída removido ($date)';
  }

  @override
  String markedDone({required Object habit}) {
    return '$habit: marcado como feito';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '$habit: marcado como feito ($date)';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '$habit: marcado como não feito';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '$habit: marcado como não feito ($date)';
  }

  @override
  String get noHabits => 'Nenhum hábito ainda';

  @override
  String get noHabitsBody =>
      'Crie uma rotina ou largue um mau hábito. Marque ou registre um número e mantenha a sequência acesa.';

  @override
  String get createAHabit => 'Criar um hábito';

  @override
  String get loadSamples => 'Carregar hábitos de exemplo';

  @override
  String get days => 'Dias';

  @override
  String get thisWeek => 'ESTA SEMANA';

  @override
  String get lastWeek => 'SEMANA PASSADA';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'HÁ $count SEMANAS',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => 'Semana anterior';

  @override
  String get nextWeek => 'Próxima semana';

  @override
  String get weekScoreSoFar => 'Pontuação da semana até agora';

  @override
  String get weekScore => 'Pontuação da semana';

  @override
  String checkInsHit({required int hits, required int total}) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$hits de $total check-ins cumpridos',
      one: '$hits de $total check-in cumprido',
    );
    return '$_temp0';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam $count dias',
      one: 'Falta $count dia',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty => 'Seus hábitos aparecem aqui, uma linha por hábito.';

  @override
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  }) {
    return '$done de $goal em $month';
  }

  @override
  String doneOfWeeklyGoal({required int done, required int goal}) {
    return '$done de $goal · meta semanal';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '$done de 7 dias';
  }

  @override
  String get legendDone => 'Feito';

  @override
  String get legendPartial => 'Parcial';

  @override
  String get legendMissed => 'Perdido';

  @override
  String get legendUpcoming => 'Por vir';

  @override
  String get legendMonthDone => 'Mês cumprido';

  @override
  String get stateDone => 'feito';

  @override
  String get stateNotDone => 'não feito';

  @override
  String get statePartlyDone => 'feito em parte';

  @override
  String get stateUpcoming => 'por vir';

  @override
  String stateDoneForMonth({required Object month}) {
    return 'meta de $month cumprida';
  }

  @override
  String get stateHasNote => 'tem uma nota';

  @override
  String get tapToClear => 'Toque para limpar';

  @override
  String get tapToLog => 'Toque para registrar';

  @override
  String get insightsHeader => 'ANÁLISES';

  @override
  String get insightsEmpty => 'Nada para mostrar ainda';

  @override
  String get insightsEmptyBody =>
      'Sequências, tendências e seus melhores dias aparecem quando você acompanha um hábito.';

  @override
  String get openTimeline => 'Abrir linha do tempo';

  @override
  String get streakUnitDay => 'sequência\nem dias';

  @override
  String get streakUnitWeek => 'sequência\nem semanas';

  @override
  String get streakUnitMonth => 'sequência\nem meses';

  @override
  String get bestStreak => 'Melhor sequência';

  @override
  String get runningSince => 'Ativa desde';

  @override
  String get completion => 'Conclusão';

  @override
  String get thisMonth => 'Este mês';

  @override
  String get allTime => 'Todo o período';

  @override
  String get completionTrend => 'Tendência de conclusão';

  @override
  String rangeDays({required int count}) {
    return '${count}d';
  }

  @override
  String trendLabel({required int count}) {
    return 'Tendência de conclusão nos últimos $count dias';
  }

  @override
  String get last20Weeks => 'Últimas 20 semanas';

  @override
  String get tapDayToEdit => 'Toque em um dia para editar';

  @override
  String get heatmapLabel =>
      'Mapa de calor de conclusão das últimas 20 semanas';

  @override
  String get bestDays => 'Melhores dias';

  @override
  String bestDayWins({required Object weekday}) {
    return '$weekday na frente';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday, $percent por cento';
  }

  @override
  String get streakHistory => 'Histórico de sequências';

  @override
  String get noStreaks => 'Nenhuma sequência ainda. Basta um dia para começar.';

  @override
  String sinceToday({required Object date}) {
    return '$date – hoje';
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
  String get timeline => 'Linha do tempo';

  @override
  String get logValue => 'Registrar um valor';

  @override
  String get editHabit => 'Editar hábito';

  @override
  String get restore => 'Restaurar';

  @override
  String get archive => 'Arquivar';

  @override
  String get delete => 'Excluir';

  @override
  String deleteTitle({required Object habit}) {
    return 'Excluir $habit?';
  }

  @override
  String get deleteBody =>
      'Todo o histórico também será excluído. Se você arquivar, o histórico é mantido.';

  @override
  String get timelineHeader => 'LINHA DO TEMPO';

  @override
  String noteFor({required Object date}) {
    return 'Nota: $date';
  }

  @override
  String editNoteFor({required Object date}) {
    return 'Editar nota: $date';
  }

  @override
  String get howDidItGo => 'Como foi?';

  @override
  String get markDone => 'Marcar como feito';

  @override
  String get markNotDone => 'Marcar como não feito';

  @override
  String get editNote => 'Editar nota';

  @override
  String get addNote => 'Adicionar nota';

  @override
  String get removeNote => 'Remover nota';

  @override
  String get habitNotFound => 'Hábito não encontrado';

  @override
  String get showEarlier => 'Mostrar meses anteriores';

  @override
  String get addNoteToday => 'Adicionar nota para hoje';

  @override
  String get note => 'Nota';

  @override
  String noteLabel({required Object note}) {
    return 'Nota: $note';
  }

  @override
  String get streak => 'Sequência';

  @override
  String get daysDone => 'Dias feitos';

  @override
  String get timelineHint =>
      'Toque em um dia para marcar como feito ou desfazer. Toque e segure para ver as notas.';

  @override
  String get timelineHintValues =>
      'Toque em um dia para marcar como feito ou desfazer. Toque e segure para ver notas e valores.';

  @override
  String monthDoneCount({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count feitos',
      one: '$count feito',
    );
    return '$_temp0';
  }

  @override
  String get habitStarted => 'Início do hábito';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sequência de $count dias!',
      one: 'Sequência de $count dia!',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sequência de $count semanas!',
      one: 'Sequência de $count semana!',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sequência de $count meses!',
      one: 'Sequência de $count mês!',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone Continue assim.';
  }

  @override
  String targetLine({required Object amount}) {
    return 'objetivo: $amount';
  }

  @override
  String get enterValue => 'Inserir valor';

  @override
  String get liveTimer => 'Cronômetro';

  @override
  String get quickAdd => 'ADIÇÃO RÁPIDA';

  @override
  String get hitTarget => 'Completar';

  @override
  String get noteHeader => 'NOTA';

  @override
  String get noteHint => 'Como foi? (opcional)';

  @override
  String get monthlyGoal => 'Meta mensal';

  @override
  String get weeklyGoal => 'Meta semanal';

  @override
  String get currentStreak => 'Sequência atual';

  @override
  String doneOfDays({required int done, required int goal}) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$done de $goal dias',
      one: '$done de $goal dia',
    );
    return '$_temp0';
  }

  @override
  String saveAmount({required Object amount}) {
    return 'Salvar $amount';
  }

  @override
  String subtractAmount({required Object amount}) {
    return 'Subtrair $amount';
  }

  @override
  String addAmount({required Object amount}) {
    return 'Adicionar $amount';
  }

  @override
  String get noTarget => 'Sem objetivo diário';

  @override
  String percentOfTarget({required Object percent}) {
    return '$percent% do objetivo de hoje';
  }

  @override
  String amountToGo({required Object amount}) {
    return 'Falta: $amount';
  }

  @override
  String get targetReached => 'Objetivo cumprido';

  @override
  String get timerOnlyTime =>
      'O cronômetro é para hábitos medidos em minutos ou horas.';

  @override
  String get pause => 'Pausar';

  @override
  String get start => 'Iniciar';

  @override
  String get resume => 'Retomar';

  @override
  String get addToLog => 'Adicionar ao registro';

  @override
  String quickAddAmount({required Object amount}) {
    return 'Adicionar $amount, rápido';
  }

  @override
  String get target => 'Objetivo';

  @override
  String fillToTarget({required Object amount}) {
    return 'Completar até o objetivo, $amount';
  }

  @override
  String get clear => 'Limpar';

  @override
  String get clearToZero => 'Zerar';

  @override
  String typeAmount({required Object unit}) {
    return 'Digite uma quantidade em $unit';
  }

  @override
  String get noteOptional => 'Nota (opcional)';

  @override
  String get timerAndMore => 'Cronômetro e mais';

  @override
  String get options => 'Opções';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'Etapa $step de $total';
  }

  @override
  String get continueButton => 'Continuar';

  @override
  String get saveChanges => 'Salvar alterações';

  @override
  String get createHabit => 'Criar hábito';

  @override
  String get whatTracking => 'O que você quer acompanhar?';

  @override
  String get whatTrackingBody =>
      'Escolha quando um dia conta como feito. Você pode mudar isso depois.';

  @override
  String get typeTick => 'Sim ou não';

  @override
  String get typeTickBody => 'Feito ou não feito, uma vez por dia';

  @override
  String get typeMeasurable => 'Mensurável';

  @override
  String get typeMeasurableBody =>
      'Registre um número: tempo, distância, páginas, repetições';

  @override
  String get direction => 'TIPO DE HÁBITO';

  @override
  String get buildIt => 'Adquirir';

  @override
  String get quitIt => 'Largar';

  @override
  String get buildBody =>
      'Uma rotina positiva. Cada dia cumprido aumenta sua sequência.';

  @override
  String get quitBody =>
      'Algo que você quer largar. Cada dia de resistência aumenta sua sequência; uma recaída zera tudo.';

  @override
  String get makeItYours => 'Deixe do seu jeito';

  @override
  String get makeItYoursBody =>
      'Um nome, um ícone e um brilho para reconhecer na hora.';

  @override
  String get nameHeader => 'NOME';

  @override
  String get nameHint => 'ex.: Corrida matinal';

  @override
  String get iconHeader => 'ÍCONE';

  @override
  String iconLabel({required Object icon}) {
    return 'Ícone: $icon';
  }

  @override
  String get glowHeader => 'BRILHO';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'Limão',
      'Cyan': 'Ciano',
      'Pink': 'Rosa',
      'Violet': 'Violeta',
      'Orange': 'Laranja',
      'Yellow': 'Amarelo',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => 'Como você mede?';

  @override
  String get howOften => 'Com que frequência?';

  @override
  String get unitHeader => 'UNIDADE';

  @override
  String get customUnit => 'Unidade personalizada';

  @override
  String get customUnitHint => 'ex.: voltas';

  @override
  String get custom => 'Outra';

  @override
  String get dailyTargetHeader => 'OBJETIVO DIÁRIO (OPCIONAL)';

  @override
  String get noTargetHint =>
      'Deixe vazio e qualquer valor registrado conta como feito.';

  @override
  String get goalHeader => 'META';

  @override
  String get everyDay => 'Todo dia';

  @override
  String get weekly => 'Semanal';

  @override
  String get monthly => 'Mensal';

  @override
  String get fewerDaysWeek => 'Menos dias por semana';

  @override
  String get fewerDaysMonth => 'Menos dias por mês';

  @override
  String get moreDaysWeek => 'Mais dias por semana';

  @override
  String get moreDaysMonth => 'Mais dias por mês';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dias por semana',
      one: 'dia por semana',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dias por mês',
      one: 'dia por mês',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Marque $count dias por semana. Dias de folga nunca quebram a sequência.',
      one:
          'Marque $count dia por semana. Dias de folga nunca quebram a sequência.',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Marque $count dias por mês. Dias de folga nunca quebram a sequência.',
      one:
          'Marque $count dia por mês. Dias de folga nunca quebram a sequência.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Cumpra seu objetivo $count dias por semana. Dias de folga nunca quebram a sequência.',
      one:
          'Cumpra seu objetivo $count dia por semana. Dias de folga nunca quebram a sequência.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Cumpra seu objetivo $count dias por mês. Dias de folga nunca quebram a sequência.',
      one:
          'Cumpra seu objetivo $count dia por mês. Dias de folga nunca quebram a sequência.',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => 'Onde ele se encaixa?';

  @override
  String get categoryHeader => 'CATEGORIA';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'Fitness',
      'Health': 'Saúde',
      'Nutrition': 'Nutrição',
      'Study': 'Estudo',
      'Work': 'Trabalho',
      'Music': 'Música',
      'Art': 'Arte',
      'Finances': 'Finanças',
      'Social': 'Social',
      'Morning': 'Manhã',
      'Evening': 'Noite',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => 'Nova categoria';

  @override
  String get newCategoryHint => 'ex.: Atenção plena';

  @override
  String get remindMe => 'Me lembrar';

  @override
  String get remindMeBody => 'Um lembrete no horário que você escolher';

  @override
  String get reminder => 'Lembrete';

  @override
  String reminderTime({required Object time}) {
    return 'Horário do lembrete, $time. Alterar';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'Fitness',
      'Health': 'Saúde',
      'Mind': 'Mente',
      'Learn': 'Aprender',
      'Work': 'Trabalho',
      'Money': 'Dinheiro',
      'Food': 'Comida',
      'Home': 'Casa',
      'Social': 'Social',
      'Travel': 'Viagem',
      'Hobbies': 'Hobbies',
      'Quit': 'Largar',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'Correr',
      'Gym': 'Academia',
      'Read': 'Ler',
      'Water': 'Água',
      'Music': 'Música',
      'Sleep': 'Dormir',
      'Heart': 'Coração',
      'Energy': 'Energia',
      'Focus': 'Foco',
      'Fire': 'Fogo',
      'Quit': 'Largar',
      'Money': 'Dinheiro',
      'Walk': 'Caminhar',
      'Cycle': 'Pedalar',
      'Swim': 'Nadar',
      'Yoga': 'Ioga',
      'Hike': 'Trilha',
      'Sports': 'Esportes',
      'Tennis': 'Tênis',
      'Basketball': 'Basquete',
      'Martialarts': 'Artes marciais',
      'Stretch': 'Alongar',
      'Meds': 'Remédios',
      'Vitamins': 'Vitaminas',
      'Weighin': 'Pesagem',
      'Hygiene': 'Higiene',
      'Sunlight': 'Luz do sol',
      'Checkup': 'Check-up',
      'Skincare': 'Cuidados com a pele',
      'Rest': 'Descansar',
      'Meditate': 'Meditar',
      'Journal': 'Diário',
      'Gratitude': 'Gratidão',
      'Mood': 'Humor',
      'Breathe': 'Respirar',
      'Pray': 'Orar',
      'Study': 'Estudar',
      'Language': 'Idioma',
      'Code': 'Programar',
      'Podcast': 'Podcast',
      'Idea': 'Ideia',
      'Science': 'Ciência',
      'Write': 'Escrever',
      'Work': 'Trabalho',
      'Tasks': 'Tarefas',
      'Inbox': 'Caixa de entrada',
      'Plan': 'Planejar',
      'Timer': 'Timer',
      'Desk': 'Mesa de trabalho',
      'Goal': 'Meta',
      'Save': 'Economizar',
      'Budget': 'Orçamento',
      'Invest': 'Investir',
      'Nospend': 'Sem gastar',
      'Bills': 'Contas',
      'Eatwell': 'Comer bem',
      'Cook': 'Cozinhar',
      'Veggies': 'Verduras',
      'Fruit': 'Frutas',
      'Breakfast': 'Café da manhã',
      'Coffee': 'Café',
      'Tea': 'Chá',
      'Mealprep': 'Preparar marmitas',
      'Clean': 'Limpar',
      'Laundry': 'Lavar roupa',
      'Dishes': 'Lavar louça',
      'Makebed': 'Arrumar a cama',
      'Plants': 'Plantas',
      'Pet': 'Pet',
      'Chores': 'Tarefas de casa',
      'Recycle': 'Reciclar',
      'Family': 'Família',
      'Friends': 'Amigos',
      'Call': 'Ligar',
      'Message': 'Mensagem',
      'Kids': 'Crianças',
      'Datenight': 'Noite a dois',
      'Gift': 'Presente',
      'Volunteer': 'Voluntariado',
      'Travel': 'Viajar',
      'Drive': 'Dirigir',
      'Train': 'Trem',
      'Commute': 'Ida ao trabalho',
      'Explore': 'Explorar',
      'Luggage': 'Bagagem',
      'Map': 'Mapa',
      'Beach': 'Praia',
      'Outdoors': 'Ar livre',
      'Camp': 'Acampar',
      'City': 'Cidade',
      'Sail': 'Velejar',
      'Art': 'Arte',
      'Photo': 'Foto',
      'Games': 'Jogos',
      'Piano': 'Piano',
      'Garden': 'Jardim',
      'Movies': 'Filmes',
      'Craft': 'Artesanato',
      'Dance': 'Dançar',
      'Sing': 'Cantar',
      'Puzzle': 'Quebra-cabeça',
      'Nosmoking': 'Sem fumar',
      'Noalcohol': 'Sem álcool',
      'Lessphone': 'Menos celular',
      'Nojunkfood': 'Sem besteiras',
      'Nosugar': 'Sem açúcar',
      'LessTV': 'Menos TV',
      'Nosnooze': 'Sem soneca no alarme',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => 'Ajustes';

  @override
  String get lookHeader => 'APARÊNCIA';

  @override
  String get theme => 'Tema';

  @override
  String get themeNeonDark => 'Neon escuro';

  @override
  String get glowColor => 'Cor do brilho';

  @override
  String get preferencesHeader => 'PREFERÊNCIAS';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Igual ao celular';

  @override
  String get weekStartsOn => 'Início da semana';

  @override
  String get reminders => 'Lembretes';

  @override
  String get remindersOff => 'Desativados em todos os hábitos';

  @override
  String get remindersBlocked =>
      'As notificações estão bloqueadas. Toque para permitir.';

  @override
  String get remindersInexact =>
      'Podem chegar com até uma hora de atraso. Toque para receber na hora certa.';

  @override
  String get remindersOn => 'Tocam neste celular no horário de cada hábito';

  @override
  String get celebrations => 'Comemorações';

  @override
  String get celebrationsBody => 'Uma festa quando todos os hábitos são feitos';

  @override
  String get yourDataHeader => 'SEUS DADOS';

  @override
  String get archivedHabits => 'Hábitos arquivados';

  @override
  String addCount({required int count}) {
    return 'Adicionar $count';
  }

  @override
  String get eraseAll => 'Apagar todos os hábitos';

  @override
  String get eraseAllTitle => 'Apagar todos os hábitos?';

  @override
  String get eraseAllBody =>
      'Todos os hábitos e seus históricos serão excluídos deste aparelho.';

  @override
  String get erase => 'Apagar';

  @override
  String get archivedEmpty =>
      'Nada arquivado. Arquive um hábito nas opções dele para pausar sem perder o histórico.';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit, arquivado. Opções';
  }

  @override
  String get aboutHeader => 'SOBRE';

  @override
  String get version => 'Versão';

  @override
  String get backupHeader => 'BACKUP';

  @override
  String get cloudBackup => 'Backup na nuvem';

  @override
  String get backupUnsupported => 'Disponível nos apps para Android e iPhone';

  @override
  String get connected => 'Conectado';

  @override
  String get backupOff => 'Desativado. Seus hábitos ficam neste celular.';

  @override
  String get connecting => 'Conectando…';

  @override
  String get connect => 'Conectar';

  @override
  String get disconnect => 'Desconectar';

  @override
  String disconnectTitle({required Object provider}) {
    return 'Desconectar o $provider?';
  }

  @override
  String disconnectBody({required Object provider}) {
    return 'Os backups automáticos param. Seu último backup fica no $provider, e você pode restaurá-lo depois.';
  }

  @override
  String get autoBackup => 'Backup automático';

  @override
  String get autoBackupOff => 'Só quando você toca em “Fazer backup agora”';

  @override
  String get autoBackupDaily =>
      'Ao abrir o app, se o último backup tiver mais de um dia';

  @override
  String get autoBackupWeekly =>
      'Ao abrir o app, se o último backup tiver mais de uma semana';

  @override
  String get frequencyOff => 'Nunca';

  @override
  String get frequencyDaily => 'Diário';

  @override
  String get frequencyWeekly => 'Semanal';

  @override
  String get backUpNow => 'Fazer backup agora';

  @override
  String get backingUp => 'Fazendo backup…';

  @override
  String get noBackupYet => 'Nenhum backup ainda';

  @override
  String lastBackup({required Object when}) {
    return 'Último backup: $when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date, $time';
  }

  @override
  String get restoreFromBackup => 'Restaurar do backup';

  @override
  String get restoreFromBackupBody => 'Substitui os hábitos deste celular';

  @override
  String get restoreTitle => 'Restaurar backup?';

  @override
  String restoreBody({required Object when}) {
    return 'O backup ($when) substitui todos os hábitos e ajustes deste celular.';
  }

  @override
  String connectedTo({required Object provider}) {
    return 'Conectado ao $provider.';
  }

  @override
  String get disconnectedNotice => 'Desconectado. Seu backup continua lá.';

  @override
  String backedUpTo({required Object provider}) {
    return 'Backup salvo no $provider.';
  }

  @override
  String noBackupIn({required Object provider}) {
    return 'Ainda não há backup no $provider.';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hábitos restaurados do seu backup.',
      one: '$count hábito restaurado do seu backup.',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed => 'Algo deu errado com o backup. Tente de novo.';

  @override
  String get backupAccessDenied =>
      'O acesso ao Google Drive não foi permitido.';

  @override
  String get backupSignInCancelled => 'O login no Google foi cancelado.';

  @override
  String get backupSignInFailed => 'Não foi possível fazer login no Google.';

  @override
  String get backupSignInAgain =>
      'O Google Drive precisa que você faça login de novo. Abra Ajustes e toque em “Fazer backup agora”.';

  @override
  String get backupOffline =>
      'Não foi possível acessar o Google Drive. Verifique sua conexão e tente de novo.';

  @override
  String get backupStorageFull => 'Seu armazenamento do Google está cheio.';

  @override
  String get backupRefused =>
      'O Google Drive recusou o acesso. Desconecte e conecte de novo em Ajustes.';

  @override
  String get backupServerProblem =>
      'O Google Drive teve um problema. Tente mais tarde.';

  @override
  String get backupICloudOff =>
      'O iCloud está desativado. Inicie a sessão no iCloud e ative o iCloud Drive no app Ajustes do iPhone.';

  @override
  String get backupICloudProblem =>
      'O iCloud teve um problema. Tente mais tarde.';

  @override
  String get backupNotOurs => 'Este não é um backup do Neon Habit Tracker.';

  @override
  String get backupNewerVersion =>
      'Este backup foi feito por uma versão mais nova do app. Atualize o app para restaurá-lo.';

  @override
  String get backupDamaged => 'O arquivo de backup está danificado.';

  @override
  String get ringOnTimeTitle => 'Tocar na hora certa?';

  @override
  String get ringOnTimeBody =>
      'Para tocar no minuto exato que você escolheu, o Android precisa que você permita alarmes e lembretes para o Neon. Sem isso, os lembretes podem chegar com até uma hora de atraso.';

  @override
  String get notNow => 'Agora não';

  @override
  String get allow => 'Permitir';

  @override
  String get channelName => 'Lembretes de hábitos';

  @override
  String get channelDescription =>
      'Um lembrete no horário que você definiu para cada hábito';

  @override
  String get reminderQuit => 'Siga firme. Faça o check-in de hoje.';

  @override
  String reminderAmount({required Object amount}) {
    return 'Está na hora: $amount. Toque para registrar.';
  }

  @override
  String get reminderCheckIn => 'Hora do check-in. Mantenha sua sequência.';

  @override
  String get updateTapToCheck => 'Toque para buscar atualizações';

  @override
  String get updateChecking => 'Buscando atualizações…';

  @override
  String get updateLatest => 'Você tem a versão mais recente';

  @override
  String get updateAvailable => 'Atualização disponível. Toque para atualizar.';

  @override
  String updateVersionOut({required Object version}) {
    return 'A versão $version já saiu. Toque para atualizar.';
  }

  @override
  String get updateDownloading => 'Baixando a atualização…';

  @override
  String get updateDownloaded => 'Atualização baixada. Toque para reiniciar.';

  @override
  String get updateFailed =>
      'A atualização não terminou. Toque para tentar de novo.';

  @override
  String get updateFailedSnack =>
      'A atualização não terminou. Você pode tentar de novo em Ajustes.';

  @override
  String get updateReadyTitle => 'Atualização pronta';

  @override
  String get updateReadyBody =>
      'A nova versão do Neon foi baixada. Reinicie para concluir a instalação. Seus hábitos ficam como estão.';

  @override
  String get restartNow => 'Reiniciar agora';

  @override
  String get updateNeededTitle => 'Atualização necessária';

  @override
  String get updateNeededBody =>
      'Esta versão do Neon precisa de uma correção importante. Atualize para continuar acompanhando seus hábitos. Eles ficam como estão.';

  @override
  String get update => 'Atualizar';

  @override
  String get newVersionTitle => 'Nova versão disponível';

  @override
  String get newVersionBody =>
      'Saiu uma nova versão do Neon com correções e melhorias. Atualize agora ou continue e atualize depois.';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'Saiu o Neon $version com correções e melhorias. Atualize agora ou continue e atualize depois.';
  }

  @override
  String get later => 'Depois';
}
