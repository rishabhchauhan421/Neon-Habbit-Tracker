// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get navToday => 'Hari ini';

  @override
  String get navWeek => 'Minggu';

  @override
  String get navInsights => 'Statistik';

  @override
  String get navSettings => 'Setelan';

  @override
  String get addHabit => 'Tambah kebiasaan';

  @override
  String get undo => 'Urungkan';

  @override
  String get cancel => 'Batal';

  @override
  String get save => 'Simpan';

  @override
  String get add => 'Tambah';

  @override
  String get back => 'Kembali';

  @override
  String get close => 'Tutup';

  @override
  String get today => 'Hari ini';

  @override
  String get yesterday => 'Kemarin';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minggu',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bulan',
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
      'hr': 'jam',
      'min': 'mnt',
      'km': 'km',
      'mi': 'mil',
      'pages': 'halaman',
      'glasses': 'gelas',
      'reps': 'repetisi',
      'kcal': 'kkal',
      'words': 'kata',
      'steps': 'langkah',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · MENGEDIT';
  }

  @override
  String get backToToday => 'Kembali ke hari ini';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Streak aktif terpanjang, $count hari',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => 'Cincin progres hari ini';

  @override
  String doneOfTotal({required int done, required int total}) {
    return '$done dari $total selesai';
  }

  @override
  String get onlyMonthlyHint =>
      'Sasaran bulanan dihitung untuk bulan ini, di bawah.';

  @override
  String get addHabitHint => 'Tambah kebiasaan untuk memulai.';

  @override
  String get allDone => 'Semua selesai. Semua streak aman malam ini.';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kebiasaan lagi agar streak tetap menyala.',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Semua';

  @override
  String get filterQuitting => 'Berhenti';

  @override
  String thisMonthHeader({required Object month}) {
    return 'BULAN INI · $month';
  }

  @override
  String get monthlyNotToday =>
      'Sasaran bulanan tidak dihitung dalam progres hari ini.';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return '$done dari $goal minggu ini';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return '$done dari $goal bulan ini';
  }

  @override
  String get quittingStart => 'Berhenti · mulai hari ini';

  @override
  String quittingDay({required int count}) {
    return 'Berhenti · $count hari bersih';
  }

  @override
  String get startStreak => 'Mulai streak hari ini';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Streak $count hari',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '$habit selesai untuk $month';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return 'Tambah $amount ke $habit';
  }

  @override
  String markHabitDone({required Object habit}) {
    return 'Tandai $habit selesai';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return 'Tandai $habit belum selesai';
  }

  @override
  String get openInsights => 'Buka statistik';

  @override
  String get logAmount => 'Catat jumlah';

  @override
  String get habitOptions => 'Opsi kebiasaan';

  @override
  String doneHeader({required int count}) {
    return 'SELESAI · $count';
  }

  @override
  String get hide => 'Sembunyikan';

  @override
  String get show => 'Tampilkan';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return 'Selesai untuk $month · dicatat $date';
  }

  @override
  String monthMetaDays({
    required Object month,
    required int done,
    required int goal,
  }) {
    return 'Selesai untuk $month · $done dari $goal hari';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '$habit selesai untuk $month. Dicatat $date.';
  }

  @override
  String monthDoneDays({
    required Object habit,
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$habit selesai untuk $month. $done dari $goal hari dicatat.';
  }

  @override
  String showDate({required Object date}) {
    return 'Tampilkan $date';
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
    return '$habit: $amount untuk $date';
  }

  @override
  String cleanLogged({required Object habit}) {
    return '$habit: hari bersih dicatat';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit: hari bersih dicatat untuk $date';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit: hari bersih dihapus';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit: hari bersih dihapus untuk $date';
  }

  @override
  String markedDone({required Object habit}) {
    return '$habit ditandai selesai';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '$habit ditandai selesai untuk $date';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '$habit ditandai belum selesai';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '$habit ditandai belum selesai untuk $date';
  }

  @override
  String get noHabits => 'Belum ada kebiasaan';

  @override
  String get noHabitsBody =>
      'Bentuk rutinitas atau hentikan kebiasaan buruk. Centang atau catat angkanya, dan jaga streak tetap menyala.';

  @override
  String get createAHabit => 'Buat kebiasaan';

  @override
  String get loadSamples => 'Muat contoh kebiasaan';

  @override
  String get days => 'Hari';

  @override
  String get thisWeek => 'MINGGU INI';

  @override
  String get lastWeek => 'MINGGU LALU';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count MINGGU LALU',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => 'Minggu sebelumnya';

  @override
  String get nextWeek => 'Minggu berikutnya';

  @override
  String get weekScoreSoFar => 'Skor minggu ini sejauh ini';

  @override
  String get weekScore => 'Skor mingguan';

  @override
  String checkInsHit({required int hits, required int total}) {
    return '$hits dari $total check-in tercapai';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari lagi',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty =>
      'Kebiasaanmu muncul di sini, satu baris per kebiasaan.';

  @override
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  }) {
    return '$done dari $goal di $month';
  }

  @override
  String doneOfWeeklyGoal({required int done, required int goal}) {
    return '$done dari $goal · sasaran mingguan';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '$done dari 7 hari';
  }

  @override
  String get legendDone => 'Selesai';

  @override
  String get legendPartial => 'Sebagian';

  @override
  String get legendMissed => 'Terlewat';

  @override
  String get legendUpcoming => 'Mendatang';

  @override
  String get legendMonthDone => 'Bulan selesai';

  @override
  String get stateDone => 'selesai';

  @override
  String get stateNotDone => 'belum selesai';

  @override
  String get statePartlyDone => 'selesai sebagian';

  @override
  String get stateUpcoming => 'mendatang';

  @override
  String stateDoneForMonth({required Object month}) {
    return 'selesai untuk $month';
  }

  @override
  String get stateHasNote => 'ada catatan';

  @override
  String get tapToClear => 'Ketuk untuk menghapus';

  @override
  String get tapToLog => 'Ketuk untuk mencatat';

  @override
  String get insightsHeader => 'STATISTIK';

  @override
  String get insightsEmpty => 'Belum ada yang ditampilkan';

  @override
  String get insightsEmptyBody =>
      'Streak, tren, dan hari terbaikmu muncul setelah kamu melacak kebiasaan.';

  @override
  String get openTimeline => 'Buka linimasa';

  @override
  String get streakUnitDay => 'hari\nstreak';

  @override
  String get streakUnitWeek => 'minggu\nstreak';

  @override
  String get streakUnitMonth => 'bulan\nstreak';

  @override
  String get bestStreak => 'Streak terbaik';

  @override
  String get runningSince => 'Berjalan sejak';

  @override
  String get completion => 'Penyelesaian';

  @override
  String get thisMonth => 'Bulan ini';

  @override
  String get allTime => 'Sepanjang waktu';

  @override
  String get completionTrend => 'Tren penyelesaian';

  @override
  String rangeDays({required int count}) {
    return '${count}h';
  }

  @override
  String trendLabel({required int count}) {
    return 'Tren penyelesaian $count hari terakhir';
  }

  @override
  String get last20Weeks => '20 minggu terakhir';

  @override
  String get tapDayToEdit => 'Ketuk hari untuk mengedit';

  @override
  String get heatmapLabel => 'Peta panas penyelesaian 20 minggu terakhir';

  @override
  String get bestDays => 'Hari terbaik';

  @override
  String bestDayWins({required Object weekday}) {
    return '$weekday juaranya';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday, $percent persen';
  }

  @override
  String get streakHistory => 'Riwayat streak';

  @override
  String get noStreaks => 'Belum ada streak. Cukup satu hari untuk memulai.';

  @override
  String sinceToday({required Object date}) {
    return '$date – hari ini';
  }

  @override
  String shortDays({required int count}) {
    return '${count}h';
  }

  @override
  String shortWeeks({required int count}) {
    return '${count}mgg';
  }

  @override
  String shortMonths({required int count}) {
    return '${count}bln';
  }

  @override
  String get timeline => 'Linimasa';

  @override
  String get logValue => 'Catat nilai';

  @override
  String get editHabit => 'Edit kebiasaan';

  @override
  String get restore => 'Pulihkan';

  @override
  String get archive => 'Arsipkan';

  @override
  String get delete => 'Hapus';

  @override
  String deleteTitle({required Object habit}) {
    return 'Hapus $habit?';
  }

  @override
  String get deleteBody =>
      'Semua riwayatnya ikut terhapus. Arsipkan jika ingin menyimpan riwayatnya.';

  @override
  String get timelineHeader => 'LINIMASA';

  @override
  String noteFor({required Object date}) {
    return 'Catatan untuk $date';
  }

  @override
  String editNoteFor({required Object date}) {
    return 'Edit catatan untuk $date';
  }

  @override
  String get howDidItGo => 'Bagaimana hasilnya?';

  @override
  String get markDone => 'Tandai selesai';

  @override
  String get markNotDone => 'Tandai belum selesai';

  @override
  String get editNote => 'Edit catatan';

  @override
  String get addNote => 'Tambah catatan';

  @override
  String get removeNote => 'Hapus catatan';

  @override
  String get habitNotFound => 'Kebiasaan tidak ditemukan';

  @override
  String get showEarlier => 'Tampilkan bulan sebelumnya';

  @override
  String get addNoteToday => 'Tambah catatan untuk hari ini';

  @override
  String get note => 'Catatan';

  @override
  String noteLabel({required Object note}) {
    return 'Catatan: $note';
  }

  @override
  String get streak => 'Streak';

  @override
  String get daysDone => 'Hari selesai';

  @override
  String get timelineHint =>
      'Ketuk hari untuk menandai selesai atau membatalkannya. Tekan lama untuk catatan.';

  @override
  String get timelineHintValues =>
      'Ketuk hari untuk menandai selesai atau membatalkannya. Tekan lama untuk catatan dan nilai.';

  @override
  String monthDoneCount({required int count}) {
    return '$count selesai';
  }

  @override
  String get habitStarted => 'Kebiasaan dimulai';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Streak $count Hari!',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Streak $count Minggu!',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Streak $count Bulan!',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone Pertahankan terus.';
  }

  @override
  String targetLine({required Object amount}) {
    return 'target $amount';
  }

  @override
  String get enterValue => 'Masukkan nilai';

  @override
  String get liveTimer => 'Timer langsung';

  @override
  String get quickAdd => 'TAMBAH CEPAT';

  @override
  String get hitTarget => 'Capai target';

  @override
  String get noteHeader => 'CATATAN';

  @override
  String get noteHint => 'Bagaimana hasilnya? (opsional)';

  @override
  String get monthlyGoal => 'Sasaran bulanan';

  @override
  String get weeklyGoal => 'Sasaran mingguan';

  @override
  String get currentStreak => 'Streak saat ini';

  @override
  String doneOfDays({required int done, required int goal}) {
    return '$done dari $goal hari';
  }

  @override
  String saveAmount({required Object amount}) {
    return 'Simpan $amount';
  }

  @override
  String subtractAmount({required Object amount}) {
    return 'Kurangi $amount';
  }

  @override
  String addAmount({required Object amount}) {
    return 'Tambah $amount';
  }

  @override
  String get noTarget => 'Tanpa target harian';

  @override
  String percentOfTarget({required Object percent}) {
    return '$percent% dari target hari ini';
  }

  @override
  String amountToGo({required Object amount}) {
    return '$amount lagi';
  }

  @override
  String get targetReached => 'Target tercapai';

  @override
  String get timerOnlyTime =>
      'Timer langsung hanya untuk kebiasaan yang diukur dalam menit atau jam.';

  @override
  String get pause => 'Jeda';

  @override
  String get start => 'Mulai';

  @override
  String get resume => 'Lanjutkan';

  @override
  String get addToLog => 'Tambahkan ke catatan';

  @override
  String quickAddAmount({required Object amount}) {
    return 'Tambah cepat $amount';
  }

  @override
  String get target => 'Target';

  @override
  String fillToTarget({required Object amount}) {
    return 'Isi sampai target, $amount';
  }

  @override
  String get clear => 'Hapus';

  @override
  String get clearToZero => 'Kembalikan ke nol';

  @override
  String typeAmount({required Object unit}) {
    return 'Ketik jumlah dalam $unit';
  }

  @override
  String get noteOptional => 'Catatan (opsional)';

  @override
  String get timerAndMore => 'Timer & lainnya';

  @override
  String get options => 'Opsi';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'Langkah $step dari $total';
  }

  @override
  String get continueButton => 'Lanjut';

  @override
  String get saveChanges => 'Simpan perubahan';

  @override
  String get createHabit => 'Buat kebiasaan';

  @override
  String get whatTracking => 'Apa yang ingin kamu lacak?';

  @override
  String get whatTrackingBody =>
      'Pilih kapan suatu hari dianggap selesai. Bisa kamu ubah nanti.';

  @override
  String get typeTick => 'Centang';

  @override
  String get typeTickBody => 'Selesai atau belum, sekali sehari';

  @override
  String get typeMeasurable => 'Terukur';

  @override
  String get typeMeasurableBody =>
      'Catat angka: waktu, jarak, halaman, repetisi';

  @override
  String get direction => 'JENIS KEBIASAAN';

  @override
  String get buildIt => 'Bentuk';

  @override
  String get quitIt => 'Hentikan';

  @override
  String get buildBody =>
      'Rutinitas positif. Setiap hari yang selesai menambah streak-mu.';

  @override
  String get quitBody =>
      'Kebiasaan yang ingin kamu hentikan. Setiap hari kamu berhasil menahan diri menambah streak-mu; kalau kambuh, streak diulang dari nol.';

  @override
  String get makeItYours => 'Jadikan milikmu';

  @override
  String get makeItYoursBody =>
      'Nama, ikon, dan warna neon yang langsung kamu kenali.';

  @override
  String get nameHeader => 'NAMA';

  @override
  String get nameHint => 'mis. Lari pagi';

  @override
  String get iconHeader => 'IKON';

  @override
  String iconLabel({required Object icon}) {
    return 'Ikon $icon';
  }

  @override
  String get glowHeader => 'WARNA NEON';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'Hijau limau',
      'Cyan': 'Sian',
      'Pink': 'Merah muda',
      'Violet': 'Ungu',
      'Orange': 'Oranye',
      'Yellow': 'Kuning',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => 'Bagaimana cara mengukurnya?';

  @override
  String get howOften => 'Seberapa sering?';

  @override
  String get unitHeader => 'SATUAN';

  @override
  String get customUnit => 'Satuan khusus';

  @override
  String get customUnitHint => 'mis. putaran';

  @override
  String get custom => 'Khusus';

  @override
  String get dailyTargetHeader => 'TARGET HARIAN (OPSIONAL)';

  @override
  String get noTargetHint =>
      'Biarkan kosong, dan nilai berapa pun yang dicatat dianggap selesai.';

  @override
  String get goalHeader => 'SASARAN';

  @override
  String get everyDay => 'Setiap hari';

  @override
  String get weekly => 'Mingguan';

  @override
  String get monthly => 'Bulanan';

  @override
  String get fewerDaysWeek => 'Kurangi hari per minggu';

  @override
  String get fewerDaysMonth => 'Kurangi hari per bulan';

  @override
  String get moreDaysWeek => 'Tambah hari per minggu';

  @override
  String get moreDaysMonth => 'Tambah hari per bulan';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hari per minggu',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hari per bulan',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Centang $count hari seminggu. Hari libur tidak memutus streak.',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Centang $count hari sebulan. Hari libur tidak memutus streak.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Capai target $count hari seminggu. Hari libur tidak memutus streak.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Capai target $count hari sebulan. Hari libur tidak memutus streak.',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => 'Cocoknya di mana?';

  @override
  String get categoryHeader => 'KATEGORI';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'Kebugaran',
      'Health': 'Kesehatan',
      'Nutrition': 'Nutrisi',
      'Study': 'Belajar',
      'Work': 'Kerja',
      'Music': 'Musik',
      'Art': 'Seni',
      'Finances': 'Keuangan',
      'Social': 'Sosial',
      'Morning': 'Pagi',
      'Evening': 'Malam',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => 'Kategori baru';

  @override
  String get newCategoryHint => 'mis. Mindfulness';

  @override
  String get remindMe => 'Ingatkan saya';

  @override
  String get remindMeBody => 'Pengingat di waktu yang kamu pilih';

  @override
  String get reminder => 'Pengingat';

  @override
  String reminderTime({required Object time}) {
    return 'Waktu pengingat, $time. Ubah';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'Kebugaran',
      'Health': 'Kesehatan',
      'Mind': 'Pikiran',
      'Learn': 'Belajar',
      'Work': 'Kerja',
      'Money': 'Uang',
      'Food': 'Makanan',
      'Home': 'Rumah',
      'Social': 'Sosial',
      'Travel': 'Perjalanan',
      'Hobbies': 'Hobi',
      'Quit': 'Berhenti',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'Lari',
      'Gym': 'Gym',
      'Read': 'Membaca',
      'Water': 'Minum air',
      'Music': 'Musik',
      'Sleep': 'Tidur',
      'Heart': 'Hati',
      'Energy': 'Energi',
      'Focus': 'Fokus',
      'Fire': 'Api',
      'Quit': 'Berhenti',
      'Money': 'Uang',
      'Walk': 'Jalan kaki',
      'Cycle': 'Bersepeda',
      'Swim': 'Berenang',
      'Yoga': 'Yoga',
      'Hike': 'Mendaki',
      'Sports': 'Olahraga',
      'Tennis': 'Tenis',
      'Basketball': 'Basket',
      'Martialarts': 'Bela diri',
      'Stretch': 'Peregangan',
      'Meds': 'Obat',
      'Vitamins': 'Vitamin',
      'Weighin': 'Timbang badan',
      'Hygiene': 'Kebersihan diri',
      'Sunlight': 'Sinar matahari',
      'Checkup': 'Cek kesehatan',
      'Skincare': 'Perawatan kulit',
      'Rest': 'Istirahat',
      'Meditate': 'Meditasi',
      'Journal': 'Jurnal',
      'Gratitude': 'Bersyukur',
      'Mood': 'Suasana hati',
      'Breathe': 'Bernapas',
      'Pray': 'Berdoa',
      'Study': 'Belajar',
      'Language': 'Bahasa',
      'Code': 'Ngoding',
      'Podcast': 'Podcast',
      'Idea': 'Ide',
      'Science': 'Sains',
      'Write': 'Menulis',
      'Work': 'Kerja',
      'Tasks': 'Tugas',
      'Inbox': 'Kotak masuk',
      'Plan': 'Rencana',
      'Timer': 'Timer',
      'Desk': 'Kerja di komputer',
      'Goal': 'Sasaran',
      'Save': 'Menabung',
      'Budget': 'Anggaran',
      'Invest': 'Investasi',
      'Nospend': 'Tanpa belanja',
      'Bills': 'Tagihan',
      'Eatwell': 'Makan sehat',
      'Cook': 'Memasak',
      'Veggies': 'Sayuran',
      'Fruit': 'Buah',
      'Breakfast': 'Sarapan',
      'Coffee': 'Kopi',
      'Tea': 'Teh',
      'Mealprep': 'Siapkan makanan',
      'Clean': 'Bersih-bersih',
      'Laundry': 'Cuci baju',
      'Dishes': 'Cuci piring',
      'Makebed': 'Rapikan tempat tidur',
      'Plants': 'Tanaman',
      'Pet': 'Hewan peliharaan',
      'Chores': 'Pekerjaan rumah',
      'Recycle': 'Daur ulang',
      'Family': 'Keluarga',
      'Friends': 'Teman',
      'Call': 'Telepon',
      'Message': 'Pesan',
      'Kids': 'Anak-anak',
      'Datenight': 'Kencan malam',
      'Gift': 'Hadiah',
      'Volunteer': 'Relawan',
      'Travel': 'Perjalanan',
      'Drive': 'Menyetir',
      'Train': 'Kereta',
      'Commute': 'Perjalanan kerja',
      'Explore': 'Menjelajah',
      'Luggage': 'Koper',
      'Map': 'Peta',
      'Beach': 'Pantai',
      'Outdoors': 'Alam terbuka',
      'Camp': 'Berkemah',
      'City': 'Kota',
      'Sail': 'Berlayar',
      'Art': 'Seni',
      'Photo': 'Foto',
      'Games': 'Gim',
      'Piano': 'Piano',
      'Garden': 'Berkebun',
      'Movies': 'Film',
      'Craft': 'Kerajinan',
      'Dance': 'Menari',
      'Sing': 'Bernyanyi',
      'Puzzle': 'Puzzle',
      'Nosmoking': 'Tanpa rokok',
      'Noalcohol': 'Tanpa alkohol',
      'Lessphone': 'Kurangi main HP',
      'Nojunkfood': 'Tanpa junk food',
      'Nosugar': 'Tanpa gula',
      'LessTV': 'Kurangi nonton TV',
      'Nosnooze': 'Tanpa tunda alarm',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => 'Setelan';

  @override
  String get lookHeader => 'TAMPILAN';

  @override
  String get theme => 'Tema';

  @override
  String get themeNeonDark => 'Neon gelap';

  @override
  String get glowColor => 'Warna neon';

  @override
  String get preferencesHeader => 'PREFERENSI';

  @override
  String get language => 'Bahasa';

  @override
  String get languageSystem => 'Sama dengan HP';

  @override
  String get weekStartsOn => 'Awal minggu';

  @override
  String get reminders => 'Pengingat';

  @override
  String get remindersOff => 'Nonaktif untuk semua kebiasaan';

  @override
  String get remindersBlocked =>
      'Notifikasi diblokir. Ketuk untuk mengizinkan.';

  @override
  String get remindersInexact =>
      'Bisa terlambat hingga satu jam. Ketuk agar tepat waktu.';

  @override
  String get remindersOn => 'Berbunyi di HP ini sesuai waktu tiap kebiasaan';

  @override
  String get celebrations => 'Perayaan';

  @override
  String get celebrationsBody => 'Sorakan saat semua kebiasaan selesai';

  @override
  String get yourDataHeader => 'DATA KAMU';

  @override
  String get archivedHabits => 'Kebiasaan yang diarsipkan';

  @override
  String addCount({required int count}) {
    return 'Tambah $count';
  }

  @override
  String get eraseAll => 'Hapus semua kebiasaan';

  @override
  String get eraseAllTitle => 'Hapus semua kebiasaan?';

  @override
  String get eraseAllBody =>
      'Semua kebiasaan dan riwayatnya dihapus dari perangkat ini.';

  @override
  String get erase => 'Hapus';

  @override
  String get archivedEmpty =>
      'Belum ada arsip. Arsipkan kebiasaan dari opsinya untuk menjedanya tanpa kehilangan riwayat.';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit, diarsipkan. Opsi';
  }

  @override
  String get aboutHeader => 'TENTANG';

  @override
  String get version => 'Versi';

  @override
  String get backupHeader => 'CADANGAN';

  @override
  String get cloudBackup => 'Cadangan cloud';

  @override
  String get backupUnsupported => 'Tersedia di aplikasi Android dan iPhone';

  @override
  String get connected => 'Terhubung';

  @override
  String get backupOff => 'Nonaktif. Kebiasaanmu tetap di HP ini.';

  @override
  String get connecting => 'Menghubungkan…';

  @override
  String get connect => 'Hubungkan';

  @override
  String get disconnect => 'Putuskan';

  @override
  String disconnectTitle({required Object provider}) {
    return 'Putuskan $provider?';
  }

  @override
  String disconnectBody({required Object provider}) {
    return 'Pencadangan otomatis berhenti. Cadangan terakhirmu tetap ada di $provider, jadi bisa dipulihkan nanti.';
  }

  @override
  String get autoBackup => 'Pencadangan otomatis';

  @override
  String get autoBackupOff => 'Hanya saat kamu mengetuk Cadangkan sekarang';

  @override
  String get autoBackupDaily =>
      'Saat kamu membuka aplikasi, jika cadangan terakhir lebih dari sehari';

  @override
  String get autoBackupWeekly =>
      'Saat kamu membuka aplikasi, jika cadangan terakhir lebih dari seminggu';

  @override
  String get frequencyOff => 'Nonaktif';

  @override
  String get frequencyDaily => 'Harian';

  @override
  String get frequencyWeekly => 'Mingguan';

  @override
  String get backUpNow => 'Cadangkan sekarang';

  @override
  String get backingUp => 'Mencadangkan…';

  @override
  String get noBackupYet => 'Belum ada cadangan';

  @override
  String lastBackup({required Object when}) {
    return 'Cadangan terakhir: $when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date, $time';
  }

  @override
  String get restoreFromBackup => 'Pulihkan dari cadangan';

  @override
  String get restoreFromBackupBody => 'Mengganti kebiasaan di HP ini';

  @override
  String get restoreTitle => 'Pulihkan cadangan?';

  @override
  String restoreBody({required Object when}) {
    return 'Cadangan dari $when akan mengganti semua kebiasaan dan setelan di HP ini.';
  }

  @override
  String connectedTo({required Object provider}) {
    return 'Terhubung ke $provider.';
  }

  @override
  String get disconnectedNotice => 'Koneksi diputus. Cadanganmu masih ada.';

  @override
  String backedUpTo({required Object provider}) {
    return 'Dicadangkan ke $provider.';
  }

  @override
  String noBackupIn({required Object provider}) {
    return 'Belum ada cadangan di $provider.';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kebiasaan dipulihkan dari cadanganmu.',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed => 'Terjadi masalah dengan pencadangan. Coba lagi.';

  @override
  String get backupAccessDenied => 'Akses Google Drive tidak diizinkan.';

  @override
  String get backupSignInCancelled => 'Login Google dibatalkan.';

  @override
  String get backupSignInFailed => 'Tidak bisa login ke Google.';

  @override
  String get backupSignInAgain =>
      'Google Drive memintamu login lagi. Buka Setelan dan ketuk Cadangkan sekarang.';

  @override
  String get backupOffline =>
      'Tidak bisa terhubung ke Google Drive. Periksa koneksimu dan coba lagi.';

  @override
  String get backupStorageFull => 'Penyimpanan Google kamu penuh.';

  @override
  String get backupRefused =>
      'Google Drive menolak akses. Putuskan lalu hubungkan lagi di Setelan.';

  @override
  String get backupServerProblem =>
      'Google Drive sedang bermasalah. Coba lagi nanti.';

  @override
  String get backupICloudOff =>
      'iCloud nonaktif. Masuk ke iCloud dan aktifkan iCloud Drive di aplikasi Pengaturan iPhone.';

  @override
  String get backupICloudProblem =>
      'iCloud sedang bermasalah. Coba lagi nanti.';

  @override
  String get backupNotOurs => 'Ini bukan cadangan Neon Habit Tracker.';

  @override
  String get backupNewerVersion =>
      'Cadangan ini dibuat oleh versi aplikasi yang lebih baru. Perbarui aplikasi untuk memulihkannya.';

  @override
  String get backupDamaged => 'File cadangan rusak.';

  @override
  String get ringOnTimeTitle => 'Berbunyi tepat waktu?';

  @override
  String get ringOnTimeBody =>
      'Agar berbunyi tepat di menit yang kamu pilih, Android perlu izinmu untuk alarm dan pengingat bagi Neon. Tanpa itu, pengingat bisa terlambat hingga satu jam.';

  @override
  String get notNow => 'Nanti saja';

  @override
  String get allow => 'Izinkan';

  @override
  String get channelName => 'Pengingat kebiasaan';

  @override
  String get channelDescription =>
      'Pengingat di waktu yang kamu atur untuk tiap kebiasaan';

  @override
  String get reminderQuit => 'Tetap di jalur. Check-in untuk hari ini.';

  @override
  String reminderAmount({required Object amount}) {
    return 'Waktunya $amount. Ketuk untuk mencatat.';
  }

  @override
  String get reminderCheckIn => 'Waktunya check-in. Jaga terus streak-mu.';

  @override
  String get updateTapToCheck => 'Ketuk untuk memeriksa pembaruan';

  @override
  String get updateChecking => 'Memeriksa pembaruan…';

  @override
  String get updateLatest => 'Kamu sudah memakai versi terbaru';

  @override
  String get updateAvailable => 'Pembaruan tersedia. Ketuk untuk memperbarui.';

  @override
  String updateVersionOut({required Object version}) {
    return 'Versi $version sudah rilis. Ketuk untuk memperbarui.';
  }

  @override
  String get updateDownloading => 'Mengunduh pembaruan…';

  @override
  String get updateDownloaded =>
      'Pembaruan terunduh. Ketuk untuk memulai ulang.';

  @override
  String get updateFailed =>
      'Pembaruan tidak selesai. Ketuk untuk mencoba lagi.';

  @override
  String get updateFailedSnack =>
      'Pembaruan tidak selesai. Kamu bisa coba lagi di Setelan.';

  @override
  String get updateReadyTitle => 'Pembaruan siap';

  @override
  String get updateReadyBody =>
      'Versi baru Neon sudah diunduh. Mulai ulang untuk menyelesaikan pemasangan. Kebiasaanmu tetap seperti semula.';

  @override
  String get restartNow => 'Mulai ulang sekarang';

  @override
  String get updateNeededTitle => 'Perlu diperbarui';

  @override
  String get updateNeededBody =>
      'Versi Neon ini memerlukan perbaikan penting. Perbarui untuk terus melacak kebiasaanmu. Kebiasaanmu tetap seperti semula.';

  @override
  String get update => 'Perbarui';

  @override
  String get newVersionTitle => 'Versi baru tersedia';

  @override
  String get newVersionBody =>
      'Versi baru Neon sudah rilis dengan perbaikan dan peningkatan. Perbarui sekarang, atau lanjut dulu dan perbarui nanti.';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'Neon $version sudah rilis dengan perbaikan dan peningkatan. Perbarui sekarang, atau lanjut dulu dan perbarui nanti.';
  }

  @override
  String get later => 'Nanti';
}
