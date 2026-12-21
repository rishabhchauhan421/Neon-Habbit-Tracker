// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get navToday => 'Bugün';

  @override
  String get navWeek => 'Hafta';

  @override
  String get navInsights => 'Analiz';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get addHabit => 'Alışkanlık ekle';

  @override
  String get undo => 'Geri al';

  @override
  String get cancel => 'İptal';

  @override
  String get save => 'Kaydet';

  @override
  String get add => 'Ekle';

  @override
  String get back => 'Geri';

  @override
  String get close => 'Kapat';

  @override
  String get today => 'Bugün';

  @override
  String get yesterday => 'Dün';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hafta',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ay',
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
      'hr': 'sa',
      'min': 'dk',
      'km': 'km',
      'mi': 'mil',
      'pages': 'sayfa',
      'glasses': 'bardak',
      'reps': 'tekrar',
      'kcal': 'kcal',
      'words': 'kelime',
      'steps': 'adım',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · DÜZENLENİYOR';
  }

  @override
  String get backToToday => 'Bugüne dön';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En uzun aktif seri, $count gün',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => 'Bugünün ilerleme halkası';

  @override
  String doneOfTotal({required int done, required int total}) {
    return '$done/$total tamamlandı';
  }

  @override
  String get onlyMonthlyHint => 'Aylık hedefler aşağıda, ay için sayılır.';

  @override
  String get addHabitHint => 'Başlamak için bir alışkanlık ekle.';

  @override
  String get allDone => 'Hepsi tamam. Bu gece tüm serilerin güvende.';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Serilerin sönmesin: $count alışkanlık kaldı.',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Tümü';

  @override
  String get filterQuitting => 'Bırakılan';

  @override
  String thisMonthHeader({required Object month}) {
    return 'BU AY · $month';
  }

  @override
  String get monthlyNotToday => 'Aylık hedefler bugünün ilerlemesine sayılmaz.';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return 'Bu hafta $done/$goal';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return 'Bu ay $done/$goal';
  }

  @override
  String get quittingStart => 'Bırakılıyor · bugün başla';

  @override
  String quittingDay({required int count}) {
    return 'Bırakılıyor · $count gündür temiz';
  }

  @override
  String get startStreak => 'Bugün bir seri başlat';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count günlük seri',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '$habit: $month hedefi tamam';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return '$habit: $amount ekle';
  }

  @override
  String markHabitDone({required Object habit}) {
    return '$habit: yapıldı olarak işaretle';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return '$habit: yapılmadı olarak işaretle';
  }

  @override
  String get openInsights => 'Analizi aç';

  @override
  String get logAmount => 'Miktar gir';

  @override
  String get habitOptions => 'Alışkanlık seçenekleri';

  @override
  String doneHeader({required int count}) {
    return 'TAMAMLANAN · $count';
  }

  @override
  String get hide => 'Gizle';

  @override
  String get show => 'Göster';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return '$month hedefi tamam · kayıt: $date';
  }

  @override
  String monthMetaDays({
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$month hedefi tamam · $done/$goal gün';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '$habit: $month hedefi tamam. Kayıt: $date.';
  }

  @override
  String monthDoneDays({
    required Object habit,
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$habit: $month hedefi tamam. $done/$goal gün kaydedildi.';
  }

  @override
  String showDate({required Object date}) {
    return 'Göster: $date';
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
    return '$habit: temiz gün kaydedildi';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit: temiz gün kaydedildi ($date)';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit: temiz gün kaldırıldı';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit: temiz gün kaldırıldı ($date)';
  }

  @override
  String markedDone({required Object habit}) {
    return '$habit: yapıldı olarak işaretlendi';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '$habit: yapıldı olarak işaretlendi ($date)';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '$habit: yapılmadı olarak işaretlendi';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '$habit: yapılmadı olarak işaretlendi ($date)';
  }

  @override
  String get noHabits => 'Henüz alışkanlık yok';

  @override
  String get noHabitsBody =>
      'Bir rutin edin ya da kötü bir alışkanlığı bırak. İşaretle veya bir sayı gir, serini söndürme.';

  @override
  String get createAHabit => 'Alışkanlık oluştur';

  @override
  String get loadSamples => 'Örnek alışkanlıkları yükle';

  @override
  String get days => 'Günler';

  @override
  String get thisWeek => 'BU HAFTA';

  @override
  String get lastWeek => 'GEÇEN HAFTA';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count HAFTA ÖNCE',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => 'Önceki hafta';

  @override
  String get nextWeek => 'Sonraki hafta';

  @override
  String get weekScoreSoFar => 'Şu ana kadarki hafta puanı';

  @override
  String get weekScore => 'Hafta puanı';

  @override
  String checkInsHit({required int hits, required int total}) {
    return '$hits/$total tamamlandı';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün kaldı',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty =>
      'Alışkanlıkların burada, her biri ayrı satırda görünür.';

  @override
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  }) {
    return '$month: $done/$goal';
  }

  @override
  String doneOfWeeklyGoal({required int done, required int goal}) {
    return '$done/$goal · haftalık hedef';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '$done/7 gün';
  }

  @override
  String get legendDone => 'Yapıldı';

  @override
  String get legendPartial => 'Kısmen';

  @override
  String get legendMissed => 'Kaçırıldı';

  @override
  String get legendUpcoming => 'Gelecek';

  @override
  String get legendMonthDone => 'Ay tamam';

  @override
  String get stateDone => 'yapıldı';

  @override
  String get stateNotDone => 'yapılmadı';

  @override
  String get statePartlyDone => 'kısmen yapıldı';

  @override
  String get stateUpcoming => 'gelecek';

  @override
  String stateDoneForMonth({required Object month}) {
    return '$month hedefi tamam';
  }

  @override
  String get stateHasNote => 'notu var';

  @override
  String get tapToClear => 'Temizlemek için dokun';

  @override
  String get tapToLog => 'Kaydetmek için dokun';

  @override
  String get insightsHeader => 'ANALİZ';

  @override
  String get insightsEmpty => 'Henüz gösterilecek bir şey yok';

  @override
  String get insightsEmptyBody =>
      'Bir alışkanlığı takip edince serilerin, eğilimlerin ve en iyi günlerin burada görünür.';

  @override
  String get openTimeline => 'Zaman çizelgesini aç';

  @override
  String get streakUnitDay => 'günlük\nseri';

  @override
  String get streakUnitWeek => 'haftalık\nseri';

  @override
  String get streakUnitMonth => 'aylık\nseri';

  @override
  String get bestStreak => 'En iyi seri';

  @override
  String get runningSince => 'Başlangıç';

  @override
  String get completion => 'Tamamlama';

  @override
  String get thisMonth => 'Bu ay';

  @override
  String get allTime => 'Tüm zamanlar';

  @override
  String get completionTrend => 'Tamamlama eğilimi';

  @override
  String rangeDays({required int count}) {
    return '${count}g';
  }

  @override
  String trendLabel({required int count}) {
    return 'Son $count günün tamamlama eğilimi';
  }

  @override
  String get last20Weeks => 'Son 20 hafta';

  @override
  String get tapDayToEdit => 'Düzenlemek için bir güne dokun';

  @override
  String get heatmapLabel => 'Son 20 haftanın tamamlama ısı haritası';

  @override
  String get bestDays => 'En iyi günler';

  @override
  String bestDayWins({required Object weekday}) {
    return '$weekday önde';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday, yüzde $percent';
  }

  @override
  String get streakHistory => 'Seri geçmişi';

  @override
  String get noStreaks => 'Henüz seri yok. Başlamak için bir gün yeter.';

  @override
  String sinceToday({required Object date}) {
    return '$date – bugün';
  }

  @override
  String shortDays({required int count}) {
    return '${count}g';
  }

  @override
  String shortWeeks({required int count}) {
    return '${count}hf';
  }

  @override
  String shortMonths({required int count}) {
    return '${count}ay';
  }

  @override
  String get timeline => 'Zaman çizelgesi';

  @override
  String get logValue => 'Değer gir';

  @override
  String get editHabit => 'Alışkanlığı düzenle';

  @override
  String get restore => 'Geri yükle';

  @override
  String get archive => 'Arşivle';

  @override
  String get delete => 'Sil';

  @override
  String deleteTitle({required Object habit}) {
    return '$habit silinsin mi?';
  }

  @override
  String get deleteBody =>
      'Tüm geçmişi de silinir. Arşivlersen geçmişi korunur.';

  @override
  String get timelineHeader => 'ZAMAN ÇİZELGESİ';

  @override
  String noteFor({required Object date}) {
    return 'Not: $date';
  }

  @override
  String editNoteFor({required Object date}) {
    return 'Notu düzenle: $date';
  }

  @override
  String get howDidItGo => 'Nasıl geçti?';

  @override
  String get markDone => 'Yapıldı işaretle';

  @override
  String get markNotDone => 'Yapılmadı işaretle';

  @override
  String get editNote => 'Notu düzenle';

  @override
  String get addNote => 'Not ekle';

  @override
  String get removeNote => 'Notu kaldır';

  @override
  String get habitNotFound => 'Alışkanlık bulunamadı';

  @override
  String get showEarlier => 'Önceki ayları göster';

  @override
  String get addNoteToday => 'Bugün için not ekle';

  @override
  String get note => 'Not';

  @override
  String noteLabel({required Object note}) {
    return 'Not: $note';
  }

  @override
  String get streak => 'Seri';

  @override
  String get daysDone => 'Yapılan gün';

  @override
  String get timelineHint =>
      'Yapıldı olarak işaretlemek veya geri almak için güne dokun. Notlar için basılı tut.';

  @override
  String get timelineHintValues =>
      'Yapıldı olarak işaretlemek veya geri almak için güne dokun. Notlar ve değerler için basılı tut.';

  @override
  String monthDoneCount({required int count}) {
    return '$count yapıldı';
  }

  @override
  String get habitStarted => 'Alışkanlık başladı';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Günlük Seri!',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Haftalık Seri!',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aylık Seri!',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone Böyle devam et.';
  }

  @override
  String targetLine({required Object amount}) {
    return 'hedef: $amount';
  }

  @override
  String get enterValue => 'Değer gir';

  @override
  String get liveTimer => 'Canlı sayaç';

  @override
  String get quickAdd => 'HIZLI EKLE';

  @override
  String get hitTarget => 'Tamamla';

  @override
  String get noteHeader => 'NOT';

  @override
  String get noteHint => 'Nasıl geçti? (isteğe bağlı)';

  @override
  String get monthlyGoal => 'Aylık hedef';

  @override
  String get weeklyGoal => 'Haftalık hedef';

  @override
  String get currentStreak => 'Mevcut seri';

  @override
  String doneOfDays({required int done, required int goal}) {
    return '$done/$goal gün';
  }

  @override
  String saveAmount({required Object amount}) {
    return 'Kaydet: $amount';
  }

  @override
  String subtractAmount({required Object amount}) {
    return '$amount çıkar';
  }

  @override
  String addAmount({required Object amount}) {
    return '$amount ekle';
  }

  @override
  String get noTarget => 'Günlük hedef yok';

  @override
  String percentOfTarget({required Object percent}) {
    return 'Bugünkü hedef: %$percent';
  }

  @override
  String amountToGo({required Object amount}) {
    return '$amount kaldı';
  }

  @override
  String get targetReached => 'Hedefe ulaşıldı';

  @override
  String get timerOnlyTime =>
      'Canlı sayaç, dakika veya saatle ölçülen alışkanlıklar içindir.';

  @override
  String get pause => 'Duraklat';

  @override
  String get start => 'Başlat';

  @override
  String get resume => 'Devam et';

  @override
  String get addToLog => 'Kayda ekle';

  @override
  String quickAddAmount({required Object amount}) {
    return '$amount ekle, hızlı';
  }

  @override
  String get target => 'Hedef';

  @override
  String fillToTarget({required Object amount}) {
    return 'Hedefe tamamla, $amount';
  }

  @override
  String get clear => 'Temizle';

  @override
  String get clearToZero => 'Sıfırla';

  @override
  String typeAmount({required Object unit}) {
    return 'Bir miktar yaz ($unit)';
  }

  @override
  String get noteOptional => 'Not (isteğe bağlı)';

  @override
  String get timerAndMore => 'Sayaç ve dahası';

  @override
  String get options => 'Seçenekler';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'Adım $step/$total';
  }

  @override
  String get continueButton => 'Devam';

  @override
  String get saveChanges => 'Değişiklikleri kaydet';

  @override
  String get createHabit => 'Alışkanlık oluştur';

  @override
  String get whatTracking => 'Neyi takip ediyorsun?';

  @override
  String get whatTrackingBody =>
      'Bir günün nasıl yapılmış sayılacağını seç. Bunu sonra değiştirebilirsin.';

  @override
  String get typeTick => 'Evet / Hayır';

  @override
  String get typeTickBody => 'Yapıldı ya da yapılmadı, günde bir kez';

  @override
  String get typeMeasurable => 'Ölçülebilir';

  @override
  String get typeMeasurableBody => 'Bir sayı gir: süre, mesafe, sayfa, tekrar';

  @override
  String get direction => 'ALIŞKANLIK TÜRÜ';

  @override
  String get buildIt => 'Edin';

  @override
  String get quitIt => 'Bırak';

  @override
  String get buildBody =>
      'Olumlu bir rutin. Tamamladığın her gün serini uzatır.';

  @override
  String get quitBody =>
      'Bırakmak istediğin bir alışkanlık. Direndiğin her gün serini uzatır; yeniden başlarsan seri sıfırlanır.';

  @override
  String get makeItYours => 'Kendine göre ayarla';

  @override
  String get makeItYoursBody =>
      'Bir bakışta tanıyacağın bir ad, simge ve parıltı.';

  @override
  String get nameHeader => 'AD';

  @override
  String get nameHint => 'örn. Sabah koşusu';

  @override
  String get iconHeader => 'SİMGE';

  @override
  String iconLabel({required Object icon}) {
    return 'Simge: $icon';
  }

  @override
  String get glowHeader => 'PARILTI';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'Limon yeşili',
      'Cyan': 'Camgöbeği',
      'Pink': 'Pembe',
      'Violet': 'Menekşe',
      'Orange': 'Turuncu',
      'Yellow': 'Sarı',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => 'Nasıl ölçüyorsun?';

  @override
  String get howOften => 'Ne sıklıkla?';

  @override
  String get unitHeader => 'BİRİM';

  @override
  String get customUnit => 'Özel birim';

  @override
  String get customUnitHint => 'örn. tur';

  @override
  String get custom => 'Özel';

  @override
  String get dailyTargetHeader => 'GÜNLÜK HEDEF (İSTEĞE BAĞLI)';

  @override
  String get noTargetHint =>
      'Boş bırakırsan girilen her değer yapıldı sayılır.';

  @override
  String get goalHeader => 'HEDEF';

  @override
  String get everyDay => 'Her gün';

  @override
  String get weekly => 'Haftalık';

  @override
  String get monthly => 'Aylık';

  @override
  String get fewerDaysWeek => 'Haftada daha az gün';

  @override
  String get fewerDaysMonth => 'Ayda daha az gün';

  @override
  String get moreDaysWeek => 'Haftada daha fazla gün';

  @override
  String get moreDaysMonth => 'Ayda daha fazla gün';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'gün / hafta',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'gün / ay',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Haftada $count gün işaretle. Boş günler seriyi asla bozmaz.',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ayda $count gün işaretle. Boş günler seriyi asla bozmaz.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Haftada $count gün günlük hedefine ulaş. Boş günler seriyi asla bozmaz.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ayda $count gün günlük hedefine ulaş. Boş günler seriyi asla bozmaz.',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => 'Nereye uyuyor?';

  @override
  String get categoryHeader => 'KATEGORİ';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'Fitness',
      'Health': 'Sağlık',
      'Nutrition': 'Beslenme',
      'Study': 'Ders',
      'Work': 'İş',
      'Music': 'Müzik',
      'Art': 'Sanat',
      'Finances': 'Finans',
      'Social': 'Sosyal',
      'Morning': 'Sabah',
      'Evening': 'Akşam',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => 'Yeni kategori';

  @override
  String get newCategoryHint => 'örn. Farkındalık';

  @override
  String get remindMe => 'Bana hatırlat';

  @override
  String get remindMeBody => 'Seçtiğin saatte küçük bir hatırlatma';

  @override
  String get reminder => 'Hatırlatıcı';

  @override
  String reminderTime({required Object time}) {
    return 'Hatırlatma saati, $time. Değiştir';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'Fitness',
      'Health': 'Sağlık',
      'Mind': 'Zihin',
      'Learn': 'Öğrenme',
      'Work': 'İş',
      'Money': 'Para',
      'Food': 'Yemek',
      'Home': 'Ev',
      'Social': 'Sosyal',
      'Travel': 'Seyahat',
      'Hobbies': 'Hobiler',
      'Quit': 'Bırak',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'Koşu',
      'Gym': 'Spor salonu',
      'Read': 'Okuma',
      'Water': 'Su',
      'Music': 'Müzik',
      'Sleep': 'Uyku',
      'Heart': 'Kalp',
      'Energy': 'Enerji',
      'Focus': 'Odaklanma',
      'Fire': 'Ateş',
      'Quit': 'Bırakma',
      'Money': 'Para',
      'Walk': 'Yürüyüş',
      'Cycle': 'Bisiklet',
      'Swim': 'Yüzme',
      'Yoga': 'Yoga',
      'Hike': 'Doğa yürüyüşü',
      'Sports': 'Spor',
      'Tennis': 'Tenis',
      'Basketball': 'Basketbol',
      'Martialarts': 'Dövüş sanatları',
      'Stretch': 'Esneme',
      'Meds': 'İlaç',
      'Vitamins': 'Vitamin',
      'Weighin': 'Tartılma',
      'Hygiene': 'Hijyen',
      'Sunlight': 'Güneş ışığı',
      'Checkup': 'Sağlık kontrolü',
      'Skincare': 'Cilt bakımı',
      'Rest': 'Dinlenme',
      'Meditate': 'Meditasyon',
      'Journal': 'Günlük',
      'Gratitude': 'Şükran',
      'Mood': 'Ruh hâli',
      'Breathe': 'Nefes',
      'Pray': 'Dua',
      'Study': 'Ders çalışma',
      'Language': 'Dil',
      'Code': 'Kodlama',
      'Podcast': 'Podcast',
      'Idea': 'Fikir',
      'Science': 'Bilim',
      'Write': 'Yazma',
      'Work': 'İş',
      'Tasks': 'Görevler',
      'Inbox': 'Gelen kutusu',
      'Plan': 'Plan',
      'Timer': 'Zamanlayıcı',
      'Desk': 'Masa başı',
      'Goal': 'Hedef',
      'Save': 'Para biriktirme',
      'Budget': 'Bütçe',
      'Invest': 'Yatırım',
      'Nospend': 'Harcamasız gün',
      'Bills': 'Faturalar',
      'Eatwell': 'Sağlıklı beslenme',
      'Cook': 'Yemek yapma',
      'Veggies': 'Sebze',
      'Fruit': 'Meyve',
      'Breakfast': 'Kahvaltı',
      'Coffee': 'Kahve',
      'Tea': 'Çay',
      'Mealprep': 'Yemek hazırlığı',
      'Clean': 'Temizlik',
      'Laundry': 'Çamaşır',
      'Dishes': 'Bulaşık',
      'Makebed': 'Yatak toplama',
      'Plants': 'Bitkiler',
      'Pet': 'Evcil hayvan',
      'Chores': 'Ev işleri',
      'Recycle': 'Geri dönüşüm',
      'Family': 'Aile',
      'Friends': 'Arkadaşlar',
      'Call': 'Arama',
      'Message': 'Mesaj',
      'Kids': 'Çocuklar',
      'Datenight': 'Romantik akşam',
      'Gift': 'Hediye',
      'Volunteer': 'Gönüllülük',
      'Travel': 'Seyahat',
      'Drive': 'Araba sürme',
      'Train': 'Tren',
      'Commute': 'İşe gidiş',
      'Explore': 'Keşif',
      'Luggage': 'Bavul',
      'Map': 'Harita',
      'Beach': 'Plaj',
      'Outdoors': 'Açık hava',
      'Camp': 'Kamp',
      'City': 'Şehir',
      'Sail': 'Yelken',
      'Art': 'Sanat',
      'Photo': 'Fotoğraf',
      'Games': 'Oyunlar',
      'Piano': 'Piyano',
      'Garden': 'Bahçe',
      'Movies': 'Filmler',
      'Craft': 'El işi',
      'Dance': 'Dans',
      'Sing': 'Şarkı söyleme',
      'Puzzle': 'Yapboz',
      'Nosmoking': 'Sigarasız',
      'Noalcohol': 'Alkolsüz',
      'Lessphone': 'Daha az telefon',
      'Nojunkfood': 'Abur cubura son',
      'Nosugar': 'Şekersiz',
      'LessTV': 'Daha az TV',
      'Nosnooze': 'Alarm ertelemek yok',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => 'Ayarlar';

  @override
  String get lookHeader => 'GÖRÜNÜM';

  @override
  String get theme => 'Tema';

  @override
  String get themeNeonDark => 'Koyu neon';

  @override
  String get glowColor => 'Parıltı rengi';

  @override
  String get preferencesHeader => 'TERCİHLER';

  @override
  String get language => 'Dil';

  @override
  String get languageSystem => 'Telefonla aynı';

  @override
  String get weekStartsOn => 'Hafta başlangıcı';

  @override
  String get reminders => 'Hatırlatıcılar';

  @override
  String get remindersOff => 'Tüm alışkanlıklar için kapalı';

  @override
  String get remindersBlocked => 'Bildirimler engelli. İzin vermek için dokun.';

  @override
  String get remindersInexact =>
      'Bir saate kadar gecikebilir. Tam zamanında çalması için dokun.';

  @override
  String get remindersOn => 'Her alışkanlığın saatinde bu telefonda çalar';

  @override
  String get celebrations => 'Kutlamalar';

  @override
  String get celebrationsBody => 'Tüm alışkanlıklar tamamlanınca bir tebrik';

  @override
  String get yourDataHeader => 'VERİLERİN';

  @override
  String get archivedHabits => 'Arşivlenen alışkanlıklar';

  @override
  String addCount({required int count}) {
    return '$count ekle';
  }

  @override
  String get eraseAll => 'Tüm alışkanlıkları sil';

  @override
  String get eraseAllTitle => 'Tüm alışkanlıklar silinsin mi?';

  @override
  String get eraseAllBody =>
      'Tüm alışkanlıklar ve geçmişleri bu cihazdan silinir.';

  @override
  String get erase => 'Sil';

  @override
  String get archivedEmpty =>
      'Arşiv boş. Geçmişini kaybetmeden ara vermek için bir alışkanlığı seçeneklerinden arşivle.';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit, arşivlendi. Seçenekler';
  }

  @override
  String get aboutHeader => 'HAKKINDA';

  @override
  String get version => 'Sürüm';

  @override
  String get backupHeader => 'YEDEKLEME';

  @override
  String get cloudBackup => 'Bulut yedekleme';

  @override
  String get backupUnsupported =>
      'Android ve iPhone uygulamalarında kullanılabilir';

  @override
  String get connected => 'Bağlı';

  @override
  String get backupOff => 'Kapalı. Alışkanlıkların bu telefonda kalır.';

  @override
  String get connecting => 'Bağlanıyor…';

  @override
  String get connect => 'Bağlan';

  @override
  String get disconnect => 'Bağlantıyı kes';

  @override
  String disconnectTitle({required Object provider}) {
    return '$provider bağlantısı kesilsin mi?';
  }

  @override
  String disconnectBody({required Object provider}) {
    return 'Otomatik yedekleme durur. Son yedeğin $provider üzerinde kalır, istediğinde geri yükleyebilirsin.';
  }

  @override
  String get autoBackup => 'Otomatik yedekleme';

  @override
  String get autoBackupOff => 'Yalnızca “Şimdi yedekle” seçeneğine dokununca';

  @override
  String get autoBackupDaily =>
      'Uygulamayı açtığında, son yedek bir günden eskiyse';

  @override
  String get autoBackupWeekly =>
      'Uygulamayı açtığında, son yedek bir haftadan eskiyse';

  @override
  String get frequencyOff => 'Kapalı';

  @override
  String get frequencyDaily => 'Günlük';

  @override
  String get frequencyWeekly => 'Haftalık';

  @override
  String get backUpNow => 'Şimdi yedekle';

  @override
  String get backingUp => 'Yedekleniyor…';

  @override
  String get noBackupYet => 'Henüz yedek yok';

  @override
  String lastBackup({required Object when}) {
    return 'Son yedek: $when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date, $time';
  }

  @override
  String get restoreFromBackup => 'Yedekten geri yükle';

  @override
  String get restoreFromBackupBody =>
      'Bu telefondaki alışkanlıkların yerini alır';

  @override
  String get restoreTitle => 'Yedek geri yüklensin mi?';

  @override
  String restoreBody({required Object when}) {
    return 'Yedek ($when), bu telefondaki tüm alışkanlıkların ve ayarların yerini alır.';
  }

  @override
  String connectedTo({required Object provider}) {
    return '$provider bağlandı.';
  }

  @override
  String get disconnectedNotice => 'Bağlantı kesildi. Yedeğin hâlâ yerinde.';

  @override
  String backedUpTo({required Object provider}) {
    return '$provider yedeği alındı.';
  }

  @override
  String noBackupIn({required Object provider}) {
    return 'Henüz bir $provider yedeği yok.';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Yedeğinden $count alışkanlık geri yüklendi.',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed => 'Yedeklemede bir sorun oluştu. Tekrar dene.';

  @override
  String get backupAccessDenied => 'Google Drive erişimine izin verilmedi.';

  @override
  String get backupSignInCancelled => 'Google oturum açma işlemi iptal edildi.';

  @override
  String get backupSignInFailed => 'Google hesabında oturum açılamadı.';

  @override
  String get backupSignInAgain =>
      'Google Drive için yeniden oturum açman gerekiyor. Ayarlar bölümünü aç ve “Şimdi yedekle” seçeneğine dokun.';

  @override
  String get backupOffline =>
      'Google Drive hizmetine ulaşılamadı. Bağlantını kontrol edip tekrar dene.';

  @override
  String get backupStorageFull => 'Google depolama alanın dolu.';

  @override
  String get backupRefused =>
      'Google Drive erişimi reddetti. Ayarlar bölümünden bağlantıyı kesip yeniden bağlan.';

  @override
  String get backupServerProblem =>
      'Google Drive bir sorun yaşadı. Daha sonra tekrar dene.';

  @override
  String get backupICloudOff =>
      'iCloud kapalı. iPhone Ayarlar uygulamasında iCloud hesabına giriş yap ve iCloud Drive özelliğini aç.';

  @override
  String get backupICloudProblem =>
      'iCloud bir sorun yaşadı. Daha sonra tekrar dene.';

  @override
  String get backupNotOurs => 'Bu bir Neon Habit Tracker yedeği değil.';

  @override
  String get backupNewerVersion =>
      'Bu yedek, uygulamanın daha yeni bir sürümüyle alınmış. Geri yüklemek için uygulamayı güncelle.';

  @override
  String get backupDamaged => 'Yedek dosyası bozuk.';

  @override
  String get ringOnTimeTitle => 'Tam zamanında çalsın mı?';

  @override
  String get ringOnTimeBody =>
      'Tam seçtiğin dakikada çalması için Android, Neon uygulamasına alarm ve hatırlatıcı izni vermeni istiyor. İzin vermezsen hatırlatıcılar bir saate kadar gecikebilir.';

  @override
  String get notNow => 'Şimdi değil';

  @override
  String get allow => 'İzin ver';

  @override
  String get channelName => 'Alışkanlık hatırlatıcıları';

  @override
  String get channelDescription =>
      'Her alışkanlık için seçtiğin saatte küçük bir hatırlatma';

  @override
  String get reminderQuit => 'Yoldan çıkma. Bugünü işaretle.';

  @override
  String reminderAmount({required Object amount}) {
    return '$amount zamanı. Kaydetmek için dokun.';
  }

  @override
  String get reminderCheckIn => 'Bugünü işaretleme zamanı. Serini sürdür.';

  @override
  String get updateTapToCheck => 'Güncellemeleri denetlemek için dokun';

  @override
  String get updateChecking => 'Güncellemeler denetleniyor…';

  @override
  String get updateLatest => 'En son sürümü kullanıyorsun';

  @override
  String get updateAvailable => 'Güncelleme var. Güncellemek için dokun.';

  @override
  String updateVersionOut({required Object version}) {
    return 'Yeni sürüm çıktı: $version. Güncellemek için dokun.';
  }

  @override
  String get updateDownloading => 'Güncelleme indiriliyor…';

  @override
  String get updateDownloaded =>
      'Güncelleme indirildi. Yeniden başlatmak için dokun.';

  @override
  String get updateFailed =>
      'Güncelleme tamamlanmadı. Tekrar denemek için dokun.';

  @override
  String get updateFailedSnack =>
      'Güncelleme tamamlanmadı. Ayarlar bölümünden tekrar deneyebilirsin.';

  @override
  String get updateReadyTitle => 'Güncelleme hazır';

  @override
  String get updateReadyBody =>
      'Yeni Neon sürümü indirildi. Kurulumu bitirmek için yeniden başlat. Alışkanlıkların olduğu gibi kalır.';

  @override
  String get restartNow => 'Yeniden başlat';

  @override
  String get updateNeededTitle => 'Güncelleme gerekli';

  @override
  String get updateNeededBody =>
      'Bu Neon sürümü için önemli bir düzeltme gerekiyor. Alışkanlıklarını takip etmeye devam etmek için güncelle. Alışkanlıkların olduğu gibi kalır.';

  @override
  String get update => 'Güncelle';

  @override
  String get newVersionTitle => 'Yeni sürüm var';

  @override
  String get newVersionBody =>
      'Düzeltme ve iyileştirmeler içeren yeni bir Neon sürümü çıktı. Şimdi güncelle ya da devam et, sonra güncellersin.';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'Neon $version çıktı; düzeltme ve iyileştirmeler içeriyor. Şimdi güncelle ya da devam et, sonra güncellersin.';
  }

  @override
  String get later => 'Sonra';
}
