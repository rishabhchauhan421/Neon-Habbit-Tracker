// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get navToday => 'Aujourd’hui';

  @override
  String get navWeek => 'Semaine';

  @override
  String get navInsights => 'Analyses';

  @override
  String get navSettings => 'Réglages';

  @override
  String get addHabit => 'Ajouter une habitude';

  @override
  String get undo => 'Annuler';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get add => 'Ajouter';

  @override
  String get back => 'Retour';

  @override
  String get close => 'Fermer';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get yesterday => 'Hier';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '$count jour',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semaines',
      one: '$count semaine',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mois',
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
      'pages': 'pages',
      'glasses': 'verres',
      'reps': 'reps',
      'kcal': 'kcal',
      'words': 'mots',
      'steps': 'pas',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · MODIFICATION';
  }

  @override
  String get backToToday => 'Retour à aujourd\'hui';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Plus longue série en cours, $count jours',
      one: 'Plus longue série en cours, $count jour',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => 'Anneau de progression du jour';

  @override
  String doneOfTotal({required int done, required int total}) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$done sur $total faites',
      one: '$done sur $total faite',
    );
    return '$_temp0';
  }

  @override
  String get onlyMonthlyHint =>
      'Les objectifs mensuels comptent pour le mois, ci-dessous.';

  @override
  String get addHabitHint => 'Ajoute une habitude pour commencer.';

  @override
  String get allDone => 'Tout est fait. Tes séries sont à l\'abri ce soir.';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count habitudes pour garder tes séries en vie.',
      one: 'Encore $count habitude pour garder tes séries en vie.',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Toutes';

  @override
  String get filterQuitting => 'À arrêter';

  @override
  String thisMonthHeader({required Object month}) {
    return 'CE MOIS-CI · $month';
  }

  @override
  String get monthlyNotToday =>
      'Les objectifs mensuels ne comptent pas dans la progression du jour.';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return '$done sur $goal cette semaine';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return '$done sur $goal ce mois-ci';
  }

  @override
  String get quittingStart => 'À arrêter · commence aujourd\'hui';

  @override
  String quittingDay({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'À arrêter · $count jours sans craquer',
      one: 'À arrêter · $count jour sans craquer',
    );
    return '$_temp0';
  }

  @override
  String get startStreak => 'Commence une série aujourd\'hui';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série de $count jours',
      one: 'Série de $count jour',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '$habit : objectif atteint en $month';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return 'Ajouter $amount à $habit';
  }

  @override
  String markHabitDone({required Object habit}) {
    return 'Marquer $habit comme fait';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return 'Marquer $habit comme non fait';
  }

  @override
  String get openInsights => 'Ouvrir les analyses';

  @override
  String get logAmount => 'Saisir une quantité';

  @override
  String get habitOptions => 'Options de l\'habitude';

  @override
  String doneHeader({required int count}) {
    return 'FAITES · $count';
  }

  @override
  String get hide => 'Masquer';

  @override
  String get show => 'Afficher';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return 'Objectif atteint en $month · saisie : $date';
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
      other: 'Objectif atteint en $month · $done sur $goal jours',
      one: 'Objectif atteint en $month · $done sur $goal jour',
    );
    return '$_temp0';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '$habit : objectif atteint en $month. Saisie : $date.';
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
      other: '$habit : objectif atteint en $month. $done sur $goal jours.',
      one: '$habit : objectif atteint en $month. $done sur $goal jour.',
    );
    return '$_temp0';
  }

  @override
  String showDate({required Object date}) {
    return 'Afficher : $date';
  }

  @override
  String loggedAmount({required Object amount, required Object habit}) {
    return '$habit : $amount';
  }

  @override
  String loggedAmountOn({
    required Object amount,
    required Object date,
    required Object habit,
  }) {
    return '$habit : $amount ($date)';
  }

  @override
  String cleanLogged({required Object habit}) {
    return '$habit : jour sans craquer enregistré';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit : jour sans craquer enregistré ($date)';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit : jour sans craquer retiré';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit : jour sans craquer retiré ($date)';
  }

  @override
  String markedDone({required Object habit}) {
    return '$habit : marqué comme fait';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '$habit : marqué comme fait ($date)';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '$habit : marqué comme non fait';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '$habit : marqué comme non fait ($date)';
  }

  @override
  String get noHabits => 'Aucune habitude';

  @override
  String get noHabitsBody =>
      'Adopte une routine ou arrête une mauvaise habitude. Coche-la ou saisis un nombre, et garde ta série en vie.';

  @override
  String get createAHabit => 'Créer une habitude';

  @override
  String get loadSamples => 'Charger des exemples';

  @override
  String get days => 'Jours';

  @override
  String get thisWeek => 'CETTE SEMAINE';

  @override
  String get lastWeek => 'SEMAINE DERNIÈRE';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'IL Y A $count SEMAINES',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => 'Semaine précédente';

  @override
  String get nextWeek => 'Semaine suivante';

  @override
  String get weekScoreSoFar => 'Score de la semaine à ce jour';

  @override
  String get weekScore => 'Score de la semaine';

  @override
  String checkInsHit({required int hits, required int total}) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$hits sur $total check-ins réussis',
      one: '$hits sur $total check-in réussi',
    );
    return '$_temp0';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours restants',
      one: '$count jour restant',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty =>
      'Tes habitudes s\'affichent ici, une ligne par habitude.';

  @override
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  }) {
    return '$done sur $goal en $month';
  }

  @override
  String doneOfWeeklyGoal({required int done, required int goal}) {
    return '$done sur $goal · objectif hebdo';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '$done sur 7 jours';
  }

  @override
  String get legendDone => 'Fait';

  @override
  String get legendPartial => 'Partiel';

  @override
  String get legendMissed => 'Manqué';

  @override
  String get legendUpcoming => 'À venir';

  @override
  String get legendMonthDone => 'Mois réussi';

  @override
  String get stateDone => 'fait';

  @override
  String get stateNotDone => 'non fait';

  @override
  String get statePartlyDone => 'fait en partie';

  @override
  String get stateUpcoming => 'à venir';

  @override
  String stateDoneForMonth({required Object month}) {
    return 'objectif atteint en $month';
  }

  @override
  String get stateHasNote => 'contient une note';

  @override
  String get tapToClear => 'Appuie pour effacer';

  @override
  String get tapToLog => 'Appuie pour saisir';

  @override
  String get insightsHeader => 'ANALYSES';

  @override
  String get insightsEmpty => 'Rien à afficher pour l\'instant';

  @override
  String get insightsEmptyBody =>
      'Tes séries, tendances et meilleurs jours s\'affichent dès que tu suis une habitude.';

  @override
  String get openTimeline => 'Ouvrir la chronologie';

  @override
  String get streakUnitDay => 'série\nen jours';

  @override
  String get streakUnitWeek => 'série en\nsemaines';

  @override
  String get streakUnitMonth => 'série\nen mois';

  @override
  String get bestStreak => 'Meilleure série';

  @override
  String get runningSince => 'En cours depuis';

  @override
  String get completion => 'Réussite';

  @override
  String get thisMonth => 'Ce mois-ci';

  @override
  String get allTime => 'Depuis le début';

  @override
  String get completionTrend => 'Évolution de la réussite';

  @override
  String rangeDays({required int count}) {
    return '${count}j';
  }

  @override
  String trendLabel({required int count}) {
    return 'Évolution de la réussite sur les $count derniers jours';
  }

  @override
  String get last20Weeks => '20 dernières semaines';

  @override
  String get tapDayToEdit => 'Appuie sur un jour pour le modifier';

  @override
  String get heatmapLabel => 'Carte de réussite des 20 dernières semaines';

  @override
  String get bestDays => 'Meilleurs jours';

  @override
  String bestDayWins({required Object weekday}) {
    return '$weekday en tête';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday, $percent pour cent';
  }

  @override
  String get streakHistory => 'Historique des séries';

  @override
  String get noStreaks =>
      'Pas encore de série. Un seul jour suffit pour commencer.';

  @override
  String sinceToday({required Object date}) {
    return '$date – aujourd\'hui';
  }

  @override
  String shortDays({required int count}) {
    return '${count}j';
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
  String get timeline => 'Chronologie';

  @override
  String get logValue => 'Saisir une valeur';

  @override
  String get editHabit => 'Modifier l\'habitude';

  @override
  String get restore => 'Restaurer';

  @override
  String get archive => 'Archiver';

  @override
  String get delete => 'Supprimer';

  @override
  String deleteTitle({required Object habit}) {
    return 'Supprimer $habit ?';
  }

  @override
  String get deleteBody =>
      'Tout son historique sera supprimé aussi. L\'archiver permet de le garder.';

  @override
  String get timelineHeader => 'CHRONOLOGIE';

  @override
  String noteFor({required Object date}) {
    return 'Note : $date';
  }

  @override
  String editNoteFor({required Object date}) {
    return 'Modifier la note : $date';
  }

  @override
  String get howDidItGo => 'Comment ça s\'est passé ?';

  @override
  String get markDone => 'Marquer comme fait';

  @override
  String get markNotDone => 'Marquer comme non fait';

  @override
  String get editNote => 'Modifier la note';

  @override
  String get addNote => 'Ajouter une note';

  @override
  String get removeNote => 'Retirer la note';

  @override
  String get habitNotFound => 'Habitude introuvable';

  @override
  String get showEarlier => 'Afficher les mois précédents';

  @override
  String get addNoteToday => 'Ajouter une note pour aujourd\'hui';

  @override
  String get note => 'Note';

  @override
  String noteLabel({required Object note}) {
    return 'Note : $note';
  }

  @override
  String get streak => 'Série';

  @override
  String get daysDone => 'Jours réussis';

  @override
  String get timelineHint =>
      'Appuie sur un jour pour le marquer comme fait ou annuler. Appui long pour les notes.';

  @override
  String get timelineHintValues =>
      'Appuie sur un jour pour le marquer comme fait ou annuler. Appui long pour les notes et les valeurs.';

  @override
  String monthDoneCount({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count réussis',
      one: '$count réussi',
    );
    return '$_temp0';
  }

  @override
  String get habitStarted => 'Début de l\'habitude';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série de $count jours !',
      one: 'Série de $count jour !',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série de $count semaines !',
      one: 'Série de $count semaine !',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série de $count mois !',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone Continue comme ça.';
  }

  @override
  String targetLine({required Object amount}) {
    return 'cible : $amount';
  }

  @override
  String get enterValue => 'Saisir la valeur';

  @override
  String get liveTimer => 'Chrono en direct';

  @override
  String get quickAdd => 'AJOUT RAPIDE';

  @override
  String get hitTarget => 'Compléter';

  @override
  String get noteHeader => 'NOTE';

  @override
  String get noteHint => 'Comment ça s\'est passé ? (facultatif)';

  @override
  String get monthlyGoal => 'Objectif mensuel';

  @override
  String get weeklyGoal => 'Objectif hebdo';

  @override
  String get currentStreak => 'Série en cours';

  @override
  String doneOfDays({required int done, required int goal}) {
    String _temp0 = intl.Intl.pluralLogic(
      goal,
      locale: localeName,
      other: '$done sur $goal jours',
      one: '$done sur $goal jour',
    );
    return '$_temp0';
  }

  @override
  String saveAmount({required Object amount}) {
    return 'Enregistrer $amount';
  }

  @override
  String subtractAmount({required Object amount}) {
    return 'Retirer $amount';
  }

  @override
  String addAmount({required Object amount}) {
    return 'Ajouter $amount';
  }

  @override
  String get noTarget => 'Pas de cible quotidienne';

  @override
  String percentOfTarget({required Object percent}) {
    return '$percent % de la cible du jour';
  }

  @override
  String amountToGo({required Object amount}) {
    return 'Encore $amount';
  }

  @override
  String get targetReached => 'Cible atteinte';

  @override
  String get timerOnlyTime =>
      'Le chrono en direct est réservé aux habitudes mesurées en minutes ou en heures.';

  @override
  String get pause => 'Pause';

  @override
  String get start => 'Démarrer';

  @override
  String get resume => 'Reprendre';

  @override
  String get addToLog => 'Ajouter au total';

  @override
  String quickAddAmount({required Object amount}) {
    return 'Ajouter $amount, rapide';
  }

  @override
  String get target => 'Cible';

  @override
  String fillToTarget({required Object amount}) {
    return 'Compléter jusqu\'à la cible, $amount';
  }

  @override
  String get clear => 'Effacer';

  @override
  String get clearToZero => 'Remettre à zéro';

  @override
  String typeAmount({required Object unit}) {
    return 'Saisis une quantité en $unit';
  }

  @override
  String get noteOptional => 'Note (facultative)';

  @override
  String get timerAndMore => 'Chrono et plus';

  @override
  String get options => 'Options';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'Étape $step sur $total';
  }

  @override
  String get continueButton => 'Continuer';

  @override
  String get saveChanges => 'Enregistrer';

  @override
  String get createHabit => 'Créer l\'habitude';

  @override
  String get whatTracking => 'Que veux-tu suivre ?';

  @override
  String get whatTrackingBody =>
      'Choisis quand un jour compte comme fait. Tu pourras changer plus tard.';

  @override
  String get typeTick => 'Oui ou non';

  @override
  String get typeTickBody => 'Fait ou non fait, une fois par jour';

  @override
  String get typeMeasurable => 'Mesurable';

  @override
  String get typeMeasurableBody =>
      'Saisis un nombre : temps, distance, pages, répétitions';

  @override
  String get direction => 'TYPE D\'HABITUDE';

  @override
  String get buildIt => 'Adopter';

  @override
  String get quitIt => 'Arrêter';

  @override
  String get buildBody =>
      'Une routine positive. Chaque jour réussi prolonge ta série.';

  @override
  String get quitBody =>
      'Une habitude à arrêter. Chaque jour où tu résistes prolonge ta série ; une rechute la remet à zéro.';

  @override
  String get makeItYours => 'Personnalise-la';

  @override
  String get makeItYoursBody =>
      'Un nom, une icône et une lueur à repérer d\'un coup d\'œil.';

  @override
  String get nameHeader => 'NOM';

  @override
  String get nameHint => 'ex. Course du matin';

  @override
  String get iconHeader => 'ICÔNE';

  @override
  String iconLabel({required Object icon}) {
    return 'Icône : $icon';
  }

  @override
  String get glowHeader => 'LUEUR';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'Citron vert',
      'Cyan': 'Cyan',
      'Pink': 'Rose',
      'Violet': 'Violet',
      'Orange': 'Orange',
      'Yellow': 'Jaune',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => 'Comment la mesures-tu ?';

  @override
  String get howOften => 'À quelle fréquence ?';

  @override
  String get unitHeader => 'UNITÉ';

  @override
  String get customUnit => 'Unité personnalisée';

  @override
  String get customUnitHint => 'ex. longueurs';

  @override
  String get custom => 'Autre';

  @override
  String get dailyTargetHeader => 'CIBLE QUOTIDIENNE (FACULTATIVE)';

  @override
  String get noTargetHint =>
      'Laisse vide et toute valeur saisie validera la journée.';

  @override
  String get goalHeader => 'OBJECTIF';

  @override
  String get everyDay => 'Quotidien';

  @override
  String get weekly => 'Hebdo';

  @override
  String get monthly => 'Mensuel';

  @override
  String get fewerDaysWeek => 'Moins de jours par semaine';

  @override
  String get fewerDaysMonth => 'Moins de jours par mois';

  @override
  String get moreDaysWeek => 'Plus de jours par semaine';

  @override
  String get moreDaysMonth => 'Plus de jours par mois';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours par semaine',
      one: 'jour par semaine',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours par mois',
      one: 'jour par mois',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Coche-la $count jours par semaine. Les jours de repos ne cassent jamais la série.',
      one:
          'Coche-la $count jour par semaine. Les jours de repos ne cassent jamais la série.',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Coche-la $count jours par mois. Les jours de repos ne cassent jamais la série.',
      one:
          'Coche-la $count jour par mois. Les jours de repos ne cassent jamais la série.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Atteins ta cible $count jours par semaine. Les jours de repos ne cassent jamais la série.',
      one:
          'Atteins ta cible $count jour par semaine. Les jours de repos ne cassent jamais la série.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Atteins ta cible $count jours par mois. Les jours de repos ne cassent jamais la série.',
      one:
          'Atteins ta cible $count jour par mois. Les jours de repos ne cassent jamais la série.',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => 'Où la placer ?';

  @override
  String get categoryHeader => 'CATÉGORIE';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'Fitness',
      'Health': 'Santé',
      'Nutrition': 'Nutrition',
      'Study': 'Études',
      'Work': 'Travail',
      'Music': 'Musique',
      'Art': 'Art',
      'Finances': 'Finances',
      'Social': 'Social',
      'Morning': 'Matin',
      'Evening': 'Soir',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => 'Nouvelle catégorie';

  @override
  String get newCategoryHint => 'ex. Pleine conscience';

  @override
  String get remindMe => 'Me rappeler';

  @override
  String get remindMeBody => 'Un petit rappel à l\'heure de ton choix';

  @override
  String get reminder => 'Rappel';

  @override
  String reminderTime({required Object time}) {
    return 'Heure du rappel, $time. Modifier';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'Fitness',
      'Health': 'Santé',
      'Mind': 'Esprit',
      'Learn': 'Apprendre',
      'Work': 'Travail',
      'Money': 'Argent',
      'Food': 'Repas',
      'Home': 'Maison',
      'Social': 'Social',
      'Travel': 'Voyage',
      'Hobbies': 'Loisirs',
      'Quit': 'Arrêter',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'Courir',
      'Gym': 'Salle de sport',
      'Read': 'Lire',
      'Water': 'Eau',
      'Music': 'Musique',
      'Sleep': 'Sommeil',
      'Heart': 'Cœur',
      'Energy': 'Énergie',
      'Focus': 'Concentration',
      'Fire': 'Feu',
      'Quit': 'Arrêter',
      'Money': 'Argent',
      'Walk': 'Marcher',
      'Cycle': 'Vélo',
      'Swim': 'Nager',
      'Yoga': 'Yoga',
      'Hike': 'Randonnée',
      'Sports': 'Sports',
      'Tennis': 'Tennis',
      'Basketball': 'Basket',
      'Martialarts': 'Arts martiaux',
      'Stretch': 'Étirements',
      'Meds': 'Médicaments',
      'Vitamins': 'Vitamines',
      'Weighin': 'Pesée',
      'Hygiene': 'Hygiène',
      'Sunlight': 'Soleil',
      'Checkup': 'Bilan de santé',
      'Skincare': 'Soin de la peau',
      'Rest': 'Repos',
      'Meditate': 'Méditer',
      'Journal': 'Journal intime',
      'Gratitude': 'Gratitude',
      'Mood': 'Humeur',
      'Breathe': 'Respirer',
      'Pray': 'Prier',
      'Study': 'Étudier',
      'Language': 'Langue',
      'Code': 'Coder',
      'Podcast': 'Podcast',
      'Idea': 'Idée',
      'Science': 'Science',
      'Write': 'Écrire',
      'Work': 'Travail',
      'Tasks': 'Tâches',
      'Inbox': 'Boîte de réception',
      'Plan': 'Planifier',
      'Timer': 'Minuteur',
      'Desk': 'Bureau',
      'Goal': 'Objectif',
      'Save': 'Épargner',
      'Budget': 'Budget',
      'Invest': 'Investir',
      'Nospend': 'Zéro dépense',
      'Bills': 'Factures',
      'Eatwell': 'Bien manger',
      'Cook': 'Cuisiner',
      'Veggies': 'Légumes',
      'Fruit': 'Fruits',
      'Breakfast': 'Petit-déjeuner',
      'Coffee': 'Café',
      'Tea': 'Thé',
      'Mealprep': 'Préparer les repas',
      'Clean': 'Ménage',
      'Laundry': 'Lessive',
      'Dishes': 'Vaisselle',
      'Makebed': 'Faire le lit',
      'Plants': 'Plantes',
      'Pet': 'Animal',
      'Chores': 'Tâches ménagères',
      'Recycle': 'Recycler',
      'Family': 'Famille',
      'Friends': 'Amis',
      'Call': 'Appeler',
      'Message': 'Message',
      'Kids': 'Enfants',
      'Datenight': 'Soirée en amoureux',
      'Gift': 'Cadeau',
      'Volunteer': 'Bénévolat',
      'Travel': 'Voyager',
      'Drive': 'Conduire',
      'Train': 'Train',
      'Commute': 'Trajet quotidien',
      'Explore': 'Explorer',
      'Luggage': 'Bagages',
      'Map': 'Carte',
      'Beach': 'Plage',
      'Outdoors': 'Plein air',
      'Camp': 'Camper',
      'City': 'Ville',
      'Sail': 'Voile',
      'Art': 'Art',
      'Photo': 'Photo',
      'Games': 'Jeux',
      'Piano': 'Piano',
      'Garden': 'Jardin',
      'Movies': 'Films',
      'Craft': 'Loisirs créatifs',
      'Dance': 'Danser',
      'Sing': 'Chanter',
      'Puzzle': 'Puzzle',
      'Nosmoking': 'Sans tabac',
      'Noalcohol': 'Sans alcool',
      'Lessphone': 'Moins de téléphone',
      'Nojunkfood': 'Sans malbouffe',
      'Nosugar': 'Sans sucre',
      'LessTV': 'Moins de télé',
      'Nosnooze': 'Debout au premier réveil',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => 'Réglages';

  @override
  String get lookHeader => 'APPARENCE';

  @override
  String get theme => 'Thème';

  @override
  String get themeNeonDark => 'Néon sombre';

  @override
  String get glowColor => 'Couleur de la lueur';

  @override
  String get preferencesHeader => 'PRÉFÉRENCES';

  @override
  String get language => 'Langue';

  @override
  String get languageSystem => 'Comme le téléphone';

  @override
  String get weekStartsOn => 'Début de semaine';

  @override
  String get reminders => 'Rappels';

  @override
  String get remindersOff => 'Désactivés pour toutes les habitudes';

  @override
  String get remindersBlocked =>
      'Les notifications sont bloquées. Appuie pour les autoriser.';

  @override
  String get remindersInexact =>
      'Jusqu\'à une heure de retard possible. Appuie pour qu\'ils sonnent à l\'heure.';

  @override
  String get remindersOn =>
      'Sonnent sur ce téléphone à l\'heure de chaque habitude';

  @override
  String get celebrations => 'Célébrations';

  @override
  String get celebrationsBody =>
      'Un bravo quand toutes les habitudes sont faites';

  @override
  String get yourDataHeader => 'TES DONNÉES';

  @override
  String get archivedHabits => 'Habitudes archivées';

  @override
  String addCount({required int count}) {
    return 'Ajouter $count';
  }

  @override
  String get eraseAll => 'Effacer toutes les habitudes';

  @override
  String get eraseAllTitle => 'Effacer toutes les habitudes ?';

  @override
  String get eraseAllBody =>
      'Toutes les habitudes et leur historique seront supprimés de cet appareil.';

  @override
  String get erase => 'Effacer';

  @override
  String get archivedEmpty =>
      'Rien d\'archivé. Archive une habitude depuis ses options pour la mettre en pause sans perdre son historique.';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit, habitude archivée. Options';
  }

  @override
  String get aboutHeader => 'À PROPOS';

  @override
  String get version => 'Version';

  @override
  String get backupHeader => 'SAUVEGARDE';

  @override
  String get cloudBackup => 'Sauvegarde cloud';

  @override
  String get backupUnsupported => 'Disponible dans les apps Android et iPhone';

  @override
  String get connected => 'Connecté';

  @override
  String get backupOff => 'Désactivée. Tes habitudes restent sur ce téléphone.';

  @override
  String get connecting => 'Connexion…';

  @override
  String get connect => 'Connecter';

  @override
  String get disconnect => 'Déconnecter';

  @override
  String disconnectTitle({required Object provider}) {
    return 'Déconnecter $provider ?';
  }

  @override
  String disconnectBody({required Object provider}) {
    return 'Les sauvegardes automatiques s\'arrêtent. Ta dernière sauvegarde reste dans $provider, tu pourras la restaurer plus tard.';
  }

  @override
  String get autoBackup => 'Sauvegarde automatique';

  @override
  String get autoBackupOff => 'Seulement quand tu appuies sur « Sauvegarder »';

  @override
  String get autoBackupDaily =>
      'À l\'ouverture de l\'app, si la dernière sauvegarde date de plus d\'un jour';

  @override
  String get autoBackupWeekly =>
      'À l\'ouverture de l\'app, si la dernière sauvegarde date de plus d\'une semaine';

  @override
  String get frequencyOff => 'Jamais';

  @override
  String get frequencyDaily => 'Quotidien';

  @override
  String get frequencyWeekly => 'Hebdo';

  @override
  String get backUpNow => 'Sauvegarder';

  @override
  String get backingUp => 'Sauvegarde en cours…';

  @override
  String get noBackupYet => 'Aucune sauvegarde';

  @override
  String lastBackup({required Object when}) {
    return 'Dernière sauvegarde : $when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date, $time';
  }

  @override
  String get restoreFromBackup => 'Restaurer la sauvegarde';

  @override
  String get restoreFromBackupBody => 'Remplace les habitudes de ce téléphone';

  @override
  String get restoreTitle => 'Restaurer la sauvegarde ?';

  @override
  String restoreBody({required Object when}) {
    return 'La sauvegarde ($when) remplace toutes les habitudes et tous les réglages de ce téléphone.';
  }

  @override
  String connectedTo({required Object provider}) {
    return 'Connecté à $provider.';
  }

  @override
  String get disconnectedNotice => 'Déconnecté. Ta sauvegarde est toujours là.';

  @override
  String backedUpTo({required Object provider}) {
    return 'Sauvegarde enregistrée dans $provider.';
  }

  @override
  String noBackupIn({required Object provider}) {
    return 'Il n\'y a pas encore de sauvegarde dans $provider.';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count habitudes restaurées depuis ta sauvegarde.',
      one: '$count habitude restaurée depuis ta sauvegarde.',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed =>
      'Un problème est survenu avec la sauvegarde. Réessaie.';

  @override
  String get backupAccessDenied =>
      'L\'accès à Google Drive n\'a pas été autorisé.';

  @override
  String get backupSignInCancelled => 'La connexion à Google a été annulée.';

  @override
  String get backupSignInFailed => 'Impossible de se connecter à Google.';

  @override
  String get backupSignInAgain =>
      'Google Drive te demande de te reconnecter. Ouvre Réglages et appuie sur « Sauvegarder ».';

  @override
  String get backupOffline =>
      'Impossible de joindre Google Drive. Vérifie ta connexion et réessaie.';

  @override
  String get backupStorageFull => 'Ton espace de stockage Google est plein.';

  @override
  String get backupRefused =>
      'Google Drive a refusé l\'accès. Déconnecte-le puis reconnecte-le dans Réglages.';

  @override
  String get backupServerProblem =>
      'Google Drive a rencontré un problème. Réessaie plus tard.';

  @override
  String get backupICloudOff =>
      'iCloud est désactivé. Connecte-toi à iCloud et active iCloud Drive dans l\'app Réglages de l\'iPhone.';

  @override
  String get backupICloudProblem =>
      'iCloud a rencontré un problème. Réessaie plus tard.';

  @override
  String get backupNotOurs =>
      'Ce n\'est pas une sauvegarde de Neon Habit Tracker.';

  @override
  String get backupNewerVersion =>
      'Cette sauvegarde vient d\'une version plus récente de l\'app. Mets l\'app à jour pour la restaurer.';

  @override
  String get backupDamaged => 'Le fichier de sauvegarde est endommagé.';

  @override
  String get ringOnTimeTitle => 'Sonner à l\'heure ?';

  @override
  String get ringOnTimeBody =>
      'Pour sonner à la minute choisie, Android te demande d\'autoriser les alarmes et rappels pour Neon. Sans cela, les rappels peuvent avoir jusqu\'à une heure de retard.';

  @override
  String get notNow => 'Pas maintenant';

  @override
  String get allow => 'Autoriser';

  @override
  String get channelName => 'Rappels d\'habitudes';

  @override
  String get channelDescription =>
      'Un petit rappel à l\'heure choisie pour chaque habitude';

  @override
  String get reminderQuit => 'Garde le cap. Fais ton check-in du jour.';

  @override
  String reminderAmount({required Object amount}) {
    return 'C\'est l\'heure : $amount. Appuie pour saisir.';
  }

  @override
  String get reminderCheckIn =>
      'C\'est l\'heure du check-in. Continue ta série.';

  @override
  String get updateTapToCheck => 'Appuie pour rechercher des mises à jour';

  @override
  String get updateChecking => 'Recherche de mises à jour…';

  @override
  String get updateLatest => 'Tu as la dernière version';

  @override
  String get updateAvailable =>
      'Mise à jour disponible. Appuie pour l\'installer.';

  @override
  String updateVersionOut({required Object version}) {
    return 'La version $version est sortie. Appuie pour l\'installer.';
  }

  @override
  String get updateDownloading => 'Téléchargement de la mise à jour…';

  @override
  String get updateDownloaded =>
      'Mise à jour téléchargée. Appuie pour redémarrer.';

  @override
  String get updateFailed =>
      'La mise à jour n\'a pas abouti. Appuie pour réessayer.';

  @override
  String get updateFailedSnack =>
      'La mise à jour n\'a pas abouti. Tu peux réessayer dans Réglages.';

  @override
  String get updateReadyTitle => 'Mise à jour prête';

  @override
  String get updateReadyBody =>
      'La nouvelle version de Neon est téléchargée. Redémarre pour terminer l\'installation. Tes habitudes restent telles quelles.';

  @override
  String get restartNow => 'Redémarrer';

  @override
  String get updateNeededTitle => 'Mise à jour requise';

  @override
  String get updateNeededBody =>
      'Cette version de Neon a besoin d\'un correctif important. Mets à jour pour continuer à suivre tes habitudes. Elles restent telles quelles.';

  @override
  String get update => 'Mettre à jour';

  @override
  String get newVersionTitle => 'Nouvelle version disponible';

  @override
  String get newVersionBody =>
      'Une nouvelle version de Neon est sortie, avec des correctifs et des améliorations. Mets à jour maintenant, ou continue et fais-le plus tard.';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'Neon $version est sorti, avec des correctifs et des améliorations. Mets à jour maintenant, ou continue et fais-le plus tard.';
  }

  @override
  String get later => 'Plus tard';
}
