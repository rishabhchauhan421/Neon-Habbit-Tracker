// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get navToday => 'Hôm nay';

  @override
  String get navWeek => 'Tuần';

  @override
  String get navInsights => 'Thống kê';

  @override
  String get navSettings => 'Cài đặt';

  @override
  String get addHabit => 'Thêm thói quen';

  @override
  String get undo => 'Hoàn tác';

  @override
  String get cancel => 'Hủy';

  @override
  String get save => 'Lưu';

  @override
  String get add => 'Thêm';

  @override
  String get back => 'Quay lại';

  @override
  String get close => 'Đóng';

  @override
  String get today => 'Hôm nay';

  @override
  String get yesterday => 'Hôm qua';

  @override
  String daysCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ngày',
    );
    return '$_temp0';
  }

  @override
  String weeksCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tuần',
    );
    return '$_temp0';
  }

  @override
  String monthsCount({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tháng',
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
      'hr': 'giờ',
      'min': 'phút',
      'km': 'km',
      'mi': 'dặm',
      'pages': 'trang',
      'glasses': 'cốc',
      'reps': 'lần',
      'kcal': 'kcal',
      'words': 'từ',
      'steps': 'bước',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String editingDay({required Object weekday}) {
    return '$weekday · ĐANG SỬA';
  }

  @override
  String get backToToday => 'Về hôm nay';

  @override
  String longestStreakLabel({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chuỗi hiện tại dài nhất, $count ngày',
    );
    return '$_temp0';
  }

  @override
  String get progressRing => 'Vòng tiến độ hôm nay';

  @override
  String doneOfTotal({required int done, required int total}) {
    return 'Đã xong $done/$total';
  }

  @override
  String get onlyMonthlyHint =>
      'Mục tiêu tháng được tính vào tiến độ tháng, bên dưới.';

  @override
  String get addHabitHint => 'Thêm một thói quen để bắt đầu.';

  @override
  String get allDone => 'Xong hết rồi. Tối nay mọi chuỗi đều an toàn.';

  @override
  String habitsLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count thói quen nữa để giữ lửa cho chuỗi.',
    );
    return '$_temp0';
  }

  @override
  String get filterAll => 'Tất cả';

  @override
  String get filterQuitting => 'Đang bỏ';

  @override
  String thisMonthHeader({required Object month}) {
    return 'THÁNG NÀY · $month';
  }

  @override
  String get monthlyNotToday =>
      'Mục tiêu tháng không tính vào tiến độ hôm nay.';

  @override
  String goalThisWeek({required int done, required int goal}) {
    return '$done/$goal tuần này';
  }

  @override
  String goalThisMonth({required int done, required int goal}) {
    return '$done/$goal tháng này';
  }

  @override
  String get quittingStart => 'Đang bỏ · bắt đầu hôm nay';

  @override
  String quittingDay({required int count}) {
    return 'Đang bỏ · đã kiêng $count ngày';
  }

  @override
  String get startStreak => 'Bắt đầu chuỗi từ hôm nay';

  @override
  String dayStreak({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chuỗi $count ngày',
    );
    return '$_temp0';
  }

  @override
  String doneForMonthLabel({required Object habit, required Object month}) {
    return '$habit: đã xong $month';
  }

  @override
  String addAmountTo({required Object amount, required Object habit}) {
    return 'Thêm $amount vào $habit';
  }

  @override
  String markHabitDone({required Object habit}) {
    return 'Đánh dấu $habit đã xong';
  }

  @override
  String markHabitNotDone({required Object habit}) {
    return 'Đánh dấu $habit chưa xong';
  }

  @override
  String get openInsights => 'Mở thống kê';

  @override
  String get logAmount => 'Ghi số lượng';

  @override
  String get habitOptions => 'Tùy chọn thói quen';

  @override
  String doneHeader({required int count}) {
    return 'ĐÃ XONG · $count';
  }

  @override
  String get hide => 'Ẩn';

  @override
  String get show => 'Hiện';

  @override
  String monthMetaLogged({required Object date, required Object month}) {
    return 'Đã xong $month · ghi $date';
  }

  @override
  String monthMetaDays({
    required Object month,
    required int done,
    required int goal,
  }) {
    return 'Đã xong $month · $done/$goal ngày';
  }

  @override
  String monthDoneLogged({
    required Object date,
    required Object habit,
    required Object month,
  }) {
    return '$habit: đã xong $month. Ghi $date.';
  }

  @override
  String monthDoneDays({
    required Object habit,
    required Object month,
    required int done,
    required int goal,
  }) {
    return '$habit: đã xong $month. Đã ghi $done/$goal ngày.';
  }

  @override
  String showDate({required Object date}) {
    return 'Xem $date';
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
    return '$habit: đã ghi một ngày kiêng';
  }

  @override
  String cleanLoggedOn({required Object date, required Object habit}) {
    return '$habit: đã ghi một ngày kiêng ($date)';
  }

  @override
  String cleanRemoved({required Object habit}) {
    return '$habit: đã xóa ngày kiêng';
  }

  @override
  String cleanRemovedOn({required Object date, required Object habit}) {
    return '$habit: đã xóa ngày kiêng ($date)';
  }

  @override
  String markedDone({required Object habit}) {
    return '$habit: đã đánh dấu xong';
  }

  @override
  String markedDoneOn({required Object date, required Object habit}) {
    return '$habit: đã đánh dấu xong ($date)';
  }

  @override
  String markedNotDone({required Object habit}) {
    return '$habit: đã đánh dấu chưa xong';
  }

  @override
  String markedNotDoneOn({required Object date, required Object habit}) {
    return '$habit: đã đánh dấu chưa xong ($date)';
  }

  @override
  String get noHabits => 'Chưa có thói quen nào';

  @override
  String get noHabitsBody =>
      'Xây thói quen tốt hoặc bỏ thói quen xấu. Đánh dấu hoặc ghi con số, và giữ lửa cho chuỗi.';

  @override
  String get createAHabit => 'Tạo thói quen';

  @override
  String get loadSamples => 'Tải thói quen mẫu';

  @override
  String get days => 'Các ngày';

  @override
  String get thisWeek => 'TUẦN NÀY';

  @override
  String get lastWeek => 'TUẦN TRƯỚC';

  @override
  String weeksAgo({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count TUẦN TRƯỚC',
    );
    return '$_temp0';
  }

  @override
  String get previousWeek => 'Tuần trước đó';

  @override
  String get nextWeek => 'Tuần kế tiếp';

  @override
  String get weekScoreSoFar => 'Điểm tuần đến nay';

  @override
  String get weekScore => 'Điểm tuần';

  @override
  String checkInsHit({required int hits, required int total}) {
    return 'Đạt $hits/$total lượt check-in';
  }

  @override
  String daysLeft({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count ngày',
    );
    return '$_temp0';
  }

  @override
  String get weekEmpty =>
      'Thói quen của bạn hiện ở đây, mỗi thói quen một hàng.';

  @override
  String doneInMonth({
    required int done,
    required int goal,
    required Object month,
  }) {
    return '$done/$goal trong $month';
  }

  @override
  String doneOfWeeklyGoal({required int done, required int goal}) {
    return '$done/$goal · mục tiêu tuần';
  }

  @override
  String doneOfSevenDays({required int done}) {
    return '$done/7 ngày';
  }

  @override
  String get legendDone => 'Đã xong';

  @override
  String get legendPartial => 'Một phần';

  @override
  String get legendMissed => 'Bỏ lỡ';

  @override
  String get legendUpcoming => 'Sắp tới';

  @override
  String get legendMonthDone => 'Xong tháng';

  @override
  String get stateDone => 'đã xong';

  @override
  String get stateNotDone => 'chưa xong';

  @override
  String get statePartlyDone => 'xong một phần';

  @override
  String get stateUpcoming => 'sắp tới';

  @override
  String stateDoneForMonth({required Object month}) {
    return 'đã xong $month';
  }

  @override
  String get stateHasNote => 'có ghi chú';

  @override
  String get tapToClear => 'Nhấn để xóa';

  @override
  String get tapToLog => 'Nhấn để ghi';

  @override
  String get insightsHeader => 'THỐNG KÊ';

  @override
  String get insightsEmpty => 'Chưa có gì để hiển thị';

  @override
  String get insightsEmptyBody =>
      'Chuỗi, xu hướng và những ngày tốt nhất sẽ hiện ra khi bạn theo dõi một thói quen.';

  @override
  String get openTimeline => 'Mở dòng thời gian';

  @override
  String get streakUnitDay => 'ngày\nliên tiếp';

  @override
  String get streakUnitWeek => 'tuần\nliên tiếp';

  @override
  String get streakUnitMonth => 'tháng\nliên tiếp';

  @override
  String get bestStreak => 'Chuỗi dài nhất';

  @override
  String get runningSince => 'Bắt đầu từ';

  @override
  String get completion => 'Hoàn thành';

  @override
  String get thisMonth => 'Tháng này';

  @override
  String get allTime => 'Tất cả';

  @override
  String get completionTrend => 'Xu hướng hoàn thành';

  @override
  String rangeDays({required int count}) {
    return '${count}ng';
  }

  @override
  String trendLabel({required int count}) {
    return 'Xu hướng hoàn thành trong $count ngày qua';
  }

  @override
  String get last20Weeks => '20 tuần qua';

  @override
  String get tapDayToEdit => 'Nhấn vào một ngày để sửa';

  @override
  String get heatmapLabel => 'Biểu đồ nhiệt mức hoàn thành trong 20 tuần qua';

  @override
  String get bestDays => 'Ngày tốt nhất';

  @override
  String bestDayWins({required Object weekday}) {
    return '$weekday dẫn đầu';
  }

  @override
  String percentLabel({required Object percent, required Object weekday}) {
    return '$weekday, $percent phần trăm';
  }

  @override
  String get streakHistory => 'Lịch sử chuỗi';

  @override
  String get noStreaks => 'Chưa có chuỗi nào. Chỉ cần một ngày để bắt đầu.';

  @override
  String sinceToday({required Object date}) {
    return '$date – hôm nay';
  }

  @override
  String shortDays({required int count}) {
    return '${count}ng';
  }

  @override
  String shortWeeks({required int count}) {
    return '${count}tu';
  }

  @override
  String shortMonths({required int count}) {
    return '${count}th';
  }

  @override
  String get timeline => 'Dòng thời gian';

  @override
  String get logValue => 'Ghi giá trị';

  @override
  String get editHabit => 'Sửa thói quen';

  @override
  String get restore => 'Khôi phục';

  @override
  String get archive => 'Lưu trữ';

  @override
  String get delete => 'Xóa';

  @override
  String deleteTitle({required Object habit}) {
    return 'Xóa $habit?';
  }

  @override
  String get deleteBody =>
      'Toàn bộ lịch sử cũng sẽ bị xóa. Lưu trữ thì vẫn giữ lại lịch sử.';

  @override
  String get timelineHeader => 'DÒNG THỜI GIAN';

  @override
  String noteFor({required Object date}) {
    return 'Ghi chú cho $date';
  }

  @override
  String editNoteFor({required Object date}) {
    return 'Sửa ghi chú cho $date';
  }

  @override
  String get howDidItGo => 'Bạn thấy thế nào?';

  @override
  String get markDone => 'Đánh dấu đã xong';

  @override
  String get markNotDone => 'Đánh dấu chưa xong';

  @override
  String get editNote => 'Sửa ghi chú';

  @override
  String get addNote => 'Thêm ghi chú';

  @override
  String get removeNote => 'Xóa ghi chú';

  @override
  String get habitNotFound => 'Không tìm thấy thói quen';

  @override
  String get showEarlier => 'Xem các tháng trước';

  @override
  String get addNoteToday => 'Thêm ghi chú cho hôm nay';

  @override
  String get note => 'Ghi chú';

  @override
  String noteLabel({required Object note}) {
    return 'Ghi chú: $note';
  }

  @override
  String get streak => 'Chuỗi';

  @override
  String get daysDone => 'Số ngày đã xong';

  @override
  String get timelineHint =>
      'Nhấn vào một ngày để đánh dấu xong hoặc hoàn tác. Nhấn giữ để thêm ghi chú.';

  @override
  String get timelineHintValues =>
      'Nhấn vào một ngày để đánh dấu xong hoặc hoàn tác. Nhấn giữ để thêm ghi chú và giá trị.';

  @override
  String monthDoneCount({required int count}) {
    return '$count ngày xong';
  }

  @override
  String get habitStarted => 'Bắt đầu thói quen';

  @override
  String dayStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chuỗi $count ngày!',
    );
    return '$_temp0';
  }

  @override
  String weekStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chuỗi $count tuần!',
    );
    return '$_temp0';
  }

  @override
  String monthStreakMilestone({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chuỗi $count tháng!',
    );
    return '$_temp0';
  }

  @override
  String keepItGoing({required Object milestone}) {
    return '$milestone Tiếp tục phát huy nhé.';
  }

  @override
  String targetLine({required Object amount}) {
    return 'mục tiêu $amount';
  }

  @override
  String get enterValue => 'Nhập giá trị';

  @override
  String get liveTimer => 'Bấm giờ trực tiếp';

  @override
  String get quickAdd => 'THÊM NHANH';

  @override
  String get hitTarget => 'Đủ mục tiêu';

  @override
  String get noteHeader => 'GHI CHÚ';

  @override
  String get noteHint => 'Bạn thấy thế nào? (tùy chọn)';

  @override
  String get monthlyGoal => 'Mục tiêu tháng';

  @override
  String get weeklyGoal => 'Mục tiêu tuần';

  @override
  String get currentStreak => 'Chuỗi hiện tại';

  @override
  String doneOfDays({required int done, required int goal}) {
    return '$done/$goal ngày';
  }

  @override
  String saveAmount({required Object amount}) {
    return 'Lưu $amount';
  }

  @override
  String subtractAmount({required Object amount}) {
    return 'Bớt $amount';
  }

  @override
  String addAmount({required Object amount}) {
    return 'Thêm $amount';
  }

  @override
  String get noTarget => 'Không có mục tiêu ngày';

  @override
  String percentOfTarget({required Object percent}) {
    return '$percent% mục tiêu hôm nay';
  }

  @override
  String amountToGo({required Object amount}) {
    return 'Còn $amount';
  }

  @override
  String get targetReached => 'Đã đạt mục tiêu';

  @override
  String get timerOnlyTime =>
      'Bấm giờ trực tiếp dành cho thói quen tính bằng phút hoặc giờ.';

  @override
  String get pause => 'Tạm dừng';

  @override
  String get start => 'Bắt đầu';

  @override
  String get resume => 'Tiếp tục';

  @override
  String get addToLog => 'Thêm vào nhật ký';

  @override
  String quickAddAmount({required Object amount}) {
    return 'Thêm nhanh $amount';
  }

  @override
  String get target => 'Mục tiêu';

  @override
  String fillToTarget({required Object amount}) {
    return 'Điền đủ mục tiêu, $amount';
  }

  @override
  String get clear => 'Xóa';

  @override
  String get clearToZero => 'Đưa về 0';

  @override
  String typeAmount({required Object unit}) {
    return 'Nhập số lượng ($unit)';
  }

  @override
  String get noteOptional => 'Ghi chú (tùy chọn)';

  @override
  String get timerAndMore => 'Bấm giờ & khác';

  @override
  String get options => 'Tùy chọn';

  @override
  String stepOf({required Object step, required Object total}) {
    return 'Bước $step/$total';
  }

  @override
  String get continueButton => 'Tiếp tục';

  @override
  String get saveChanges => 'Lưu thay đổi';

  @override
  String get createHabit => 'Tạo thói quen';

  @override
  String get whatTracking => 'Bạn muốn theo dõi gì?';

  @override
  String get whatTrackingBody =>
      'Chọn cách tính một ngày là đã xong. Bạn có thể đổi sau.';

  @override
  String get typeTick => 'Đánh dấu';

  @override
  String get typeTickBody => 'Xong hoặc chưa xong, mỗi ngày một lần';

  @override
  String get typeMeasurable => 'Đo lường';

  @override
  String get typeMeasurableBody =>
      'Ghi con số: thời gian, quãng đường, số trang, số lần';

  @override
  String get direction => 'LOẠI THÓI QUEN';

  @override
  String get buildIt => 'Xây dựng';

  @override
  String get quitIt => 'Từ bỏ';

  @override
  String get buildBody =>
      'Một thói quen tích cực. Mỗi ngày hoàn thành sẽ nối dài chuỗi.';

  @override
  String get quitBody =>
      'Thói quen bạn muốn bỏ. Mỗi ngày kiêng được sẽ nối dài chuỗi; tái phạm thì chuỗi về 0.';

  @override
  String get makeItYours => 'Tạo dấu ấn riêng';

  @override
  String get makeItYoursBody =>
      'Tên, biểu tượng và màu neon để bạn nhận ra ngay.';

  @override
  String get nameHeader => 'TÊN';

  @override
  String get nameHint => 'vd: Chạy bộ buổi sáng';

  @override
  String get iconHeader => 'BIỂU TƯỢNG';

  @override
  String iconLabel({required Object icon}) {
    return 'Biểu tượng $icon';
  }

  @override
  String get glowHeader => 'MÀU NEON';

  @override
  String colorName({required String color}) {
    String _temp0 = intl.Intl.selectLogic(color, {
      'Lime': 'Xanh chanh',
      'Cyan': 'Xanh lơ',
      'Pink': 'Hồng',
      'Violet': 'Tím',
      'Orange': 'Cam',
      'Yellow': 'Vàng',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get howMeasure => 'Bạn đo bằng cách nào?';

  @override
  String get howOften => 'Bao lâu một lần?';

  @override
  String get unitHeader => 'ĐƠN VỊ';

  @override
  String get customUnit => 'Đơn vị tùy chỉnh';

  @override
  String get customUnitHint => 'vd: vòng';

  @override
  String get custom => 'Tùy chỉnh';

  @override
  String get dailyTargetHeader => 'MỤC TIÊU NGÀY (TÙY CHỌN)';

  @override
  String get noTargetHint => 'Để trống thì ghi giá trị nào cũng tính là xong.';

  @override
  String get goalHeader => 'MỤC TIÊU';

  @override
  String get everyDay => 'Mỗi ngày';

  @override
  String get weekly => 'Hằng tuần';

  @override
  String get monthly => 'Hằng tháng';

  @override
  String get fewerDaysWeek => 'Bớt ngày mỗi tuần';

  @override
  String get fewerDaysMonth => 'Bớt ngày mỗi tháng';

  @override
  String get moreDaysWeek => 'Thêm ngày mỗi tuần';

  @override
  String get moreDaysMonth => 'Thêm ngày mỗi tháng';

  @override
  String daysPerWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ngày mỗi tuần',
    );
    return '$_temp0';
  }

  @override
  String daysPerMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ngày mỗi tháng',
    );
    return '$_temp0';
  }

  @override
  String goalTickWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đánh dấu $count ngày mỗi tuần. Ngày nghỉ không làm đứt chuỗi.',
    );
    return '$_temp0';
  }

  @override
  String goalTickMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đánh dấu $count ngày mỗi tháng. Ngày nghỉ không làm đứt chuỗi.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetWeek({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Đạt mục tiêu $count ngày mỗi tuần. Ngày nghỉ không làm đứt chuỗi.',
    );
    return '$_temp0';
  }

  @override
  String goalTargetMonth({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Đạt mục tiêu $count ngày mỗi tháng. Ngày nghỉ không làm đứt chuỗi.',
    );
    return '$_temp0';
  }

  @override
  String get whereFits => 'Sắp xếp thế nào?';

  @override
  String get categoryHeader => 'DANH MỤC';

  @override
  String categoryName({required String category}) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'Fitness': 'Thể dục',
      'Health': 'Sức khỏe',
      'Nutrition': 'Dinh dưỡng',
      'Study': 'Học tập',
      'Work': 'Công việc',
      'Music': 'Âm nhạc',
      'Art': 'Nghệ thuật',
      'Finances': 'Tài chính',
      'Social': 'Xã hội',
      'Morning': 'Buổi sáng',
      'Evening': 'Buổi tối',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get newCategory => 'Danh mục mới';

  @override
  String get newCategoryHint => 'vd: Chánh niệm';

  @override
  String get remindMe => 'Nhắc tôi';

  @override
  String get remindMeBody => 'Một lời nhắc vào giờ bạn chọn';

  @override
  String get reminder => 'Lời nhắc';

  @override
  String reminderTime({required Object time}) {
    return 'Giờ nhắc, $time. Thay đổi';
  }

  @override
  String iconGroup({required String group}) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'Fitness': 'Thể dục',
      'Health': 'Sức khỏe',
      'Mind': 'Tinh thần',
      'Learn': 'Học tập',
      'Work': 'Công việc',
      'Money': 'Tiền bạc',
      'Food': 'Ăn uống',
      'Home': 'Nhà cửa',
      'Social': 'Xã hội',
      'Travel': 'Du lịch',
      'Hobbies': 'Sở thích',
      'Quit': 'Từ bỏ',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String iconName({required String icon}) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'Run': 'Chạy bộ',
      'Gym': 'Phòng gym',
      'Read': 'Đọc sách',
      'Water': 'Uống nước',
      'Music': 'Âm nhạc',
      'Sleep': 'Giấc ngủ',
      'Heart': 'Trái tim',
      'Energy': 'Năng lượng',
      'Focus': 'Tập trung',
      'Fire': 'Ngọn lửa',
      'Quit': 'Từ bỏ',
      'Money': 'Tiền bạc',
      'Walk': 'Đi bộ',
      'Cycle': 'Đạp xe',
      'Swim': 'Bơi lội',
      'Yoga': 'Yoga',
      'Hike': 'Leo núi',
      'Sports': 'Thể thao',
      'Tennis': 'Quần vợt',
      'Basketball': 'Bóng rổ',
      'Martialarts': 'Võ thuật',
      'Stretch': 'Giãn cơ',
      'Meds': 'Uống thuốc',
      'Vitamins': 'Vitamin',
      'Weighin': 'Cân nặng',
      'Hygiene': 'Vệ sinh cá nhân',
      'Sunlight': 'Tắm nắng',
      'Checkup': 'Khám sức khỏe',
      'Skincare': 'Chăm sóc da',
      'Rest': 'Nghỉ ngơi',
      'Meditate': 'Thiền',
      'Journal': 'Viết nhật ký',
      'Gratitude': 'Biết ơn',
      'Mood': 'Tâm trạng',
      'Breathe': 'Hít thở',
      'Pray': 'Cầu nguyện',
      'Study': 'Học tập',
      'Language': 'Ngôn ngữ',
      'Code': 'Lập trình',
      'Podcast': 'Podcast',
      'Idea': 'Ý tưởng',
      'Science': 'Khoa học',
      'Write': 'Viết',
      'Work': 'Công việc',
      'Tasks': 'Nhiệm vụ',
      'Inbox': 'Hộp thư đến',
      'Plan': 'Lập kế hoạch',
      'Timer': 'Bấm giờ',
      'Desk': 'Làm việc máy tính',
      'Goal': 'Mục tiêu',
      'Save': 'Tiết kiệm',
      'Budget': 'Ngân sách',
      'Invest': 'Đầu tư',
      'Nospend': 'Không tiêu tiền',
      'Bills': 'Hóa đơn',
      'Eatwell': 'Ăn lành mạnh',
      'Cook': 'Nấu ăn',
      'Veggies': 'Rau củ',
      'Fruit': 'Trái cây',
      'Breakfast': 'Bữa sáng',
      'Coffee': 'Cà phê',
      'Tea': 'Trà',
      'Mealprep': 'Chuẩn bị bữa ăn',
      'Clean': 'Dọn dẹp',
      'Laundry': 'Giặt giũ',
      'Dishes': 'Rửa bát',
      'Makebed': 'Dọn giường',
      'Plants': 'Cây cối',
      'Pet': 'Thú cưng',
      'Chores': 'Việc nhà',
      'Recycle': 'Tái chế',
      'Family': 'Gia đình',
      'Friends': 'Bạn bè',
      'Call': 'Gọi điện',
      'Message': 'Nhắn tin',
      'Kids': 'Con cái',
      'Datenight': 'Buổi hẹn hò',
      'Gift': 'Quà tặng',
      'Volunteer': 'Tình nguyện',
      'Travel': 'Du lịch',
      'Drive': 'Lái xe',
      'Train': 'Tàu hỏa',
      'Commute': 'Đi làm',
      'Explore': 'Khám phá',
      'Luggage': 'Hành lý',
      'Map': 'Bản đồ',
      'Beach': 'Bãi biển',
      'Outdoors': 'Ngoài trời',
      'Camp': 'Cắm trại',
      'City': 'Thành phố',
      'Sail': 'Chèo thuyền buồm',
      'Art': 'Nghệ thuật',
      'Photo': 'Chụp ảnh',
      'Games': 'Trò chơi',
      'Piano': 'Đàn piano',
      'Garden': 'Làm vườn',
      'Movies': 'Phim ảnh',
      'Craft': 'Thủ công',
      'Dance': 'Nhảy múa',
      'Sing': 'Ca hát',
      'Puzzle': 'Xếp hình',
      'Nosmoking': 'Không hút thuốc',
      'Noalcohol': 'Không rượu bia',
      'Lessphone': 'Bớt dùng điện thoại',
      'Nojunkfood': 'Không đồ ăn nhanh',
      'Nosugar': 'Không đường',
      'LessTV': 'Bớt xem TV',
      'Nosnooze': 'Không ngủ nướng',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settings => 'Cài đặt';

  @override
  String get lookHeader => 'GIAO DIỆN';

  @override
  String get theme => 'Chủ đề';

  @override
  String get themeNeonDark => 'Neon tối';

  @override
  String get glowColor => 'Màu neon';

  @override
  String get preferencesHeader => 'TÙY CHỌN';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get languageSystem => 'Theo điện thoại';

  @override
  String get weekStartsOn => 'Tuần bắt đầu vào';

  @override
  String get reminders => 'Lời nhắc';

  @override
  String get remindersOff => 'Đang tắt cho mọi thói quen';

  @override
  String get remindersBlocked => 'Thông báo bị chặn. Nhấn để cho phép.';

  @override
  String get remindersInexact =>
      'Có thể trễ tới một giờ. Nhấn để nhắc đúng giờ.';

  @override
  String get remindersOn =>
      'Nhắc trên điện thoại này theo giờ của từng thói quen';

  @override
  String get celebrations => 'Ăn mừng';

  @override
  String get celebrationsBody => 'Chúc mừng khi bạn hoàn thành mọi thói quen';

  @override
  String get yourDataHeader => 'DỮ LIỆU CỦA BẠN';

  @override
  String get archivedHabits => 'Thói quen đã lưu trữ';

  @override
  String addCount({required int count}) {
    return 'Thêm $count';
  }

  @override
  String get eraseAll => 'Xóa mọi thói quen';

  @override
  String get eraseAllTitle => 'Xóa mọi thói quen?';

  @override
  String get eraseAllBody =>
      'Mọi thói quen và lịch sử sẽ bị xóa khỏi thiết bị này.';

  @override
  String get erase => 'Xóa';

  @override
  String get archivedEmpty =>
      'Chưa lưu trữ gì. Lưu trữ thói quen từ phần tùy chọn để tạm dừng mà không mất lịch sử.';

  @override
  String archivedLabel({required Object habit}) {
    return '$habit, đã lưu trữ. Tùy chọn';
  }

  @override
  String get aboutHeader => 'GIỚI THIỆU';

  @override
  String get version => 'Phiên bản';

  @override
  String get backupHeader => 'SAO LƯU';

  @override
  String get cloudBackup => 'Sao lưu đám mây';

  @override
  String get backupUnsupported => 'Có trên ứng dụng Android và iPhone';

  @override
  String get connected => 'Đã kết nối';

  @override
  String get backupOff => 'Đang tắt. Thói quen chỉ nằm trên điện thoại này.';

  @override
  String get connecting => 'Đang kết nối…';

  @override
  String get connect => 'Kết nối';

  @override
  String get disconnect => 'Ngắt kết nối';

  @override
  String disconnectTitle({required Object provider}) {
    return 'Ngắt kết nối $provider?';
  }

  @override
  String disconnectBody({required Object provider}) {
    return 'Sao lưu tự động sẽ dừng. Bản sao lưu gần nhất vẫn nằm trong $provider để bạn khôi phục sau.';
  }

  @override
  String get autoBackup => 'Sao lưu tự động';

  @override
  String get autoBackupOff => 'Chỉ khi bạn nhấn Sao lưu ngay';

  @override
  String get autoBackupDaily =>
      'Khi bạn mở ứng dụng, nếu bản sao lưu gần nhất đã quá một ngày';

  @override
  String get autoBackupWeekly =>
      'Khi bạn mở ứng dụng, nếu bản sao lưu gần nhất đã quá một tuần';

  @override
  String get frequencyOff => 'Tắt';

  @override
  String get frequencyDaily => 'Hằng ngày';

  @override
  String get frequencyWeekly => 'Hằng tuần';

  @override
  String get backUpNow => 'Sao lưu ngay';

  @override
  String get backingUp => 'Đang sao lưu…';

  @override
  String get noBackupYet => 'Chưa có bản sao lưu';

  @override
  String lastBackup({required Object when}) {
    return 'Sao lưu gần nhất: $when';
  }

  @override
  String dateAndTime({required Object date, required Object time}) {
    return '$date, $time';
  }

  @override
  String get restoreFromBackup => 'Khôi phục từ bản sao lưu';

  @override
  String get restoreFromBackupBody =>
      'Thay thế các thói quen trên điện thoại này';

  @override
  String get restoreTitle => 'Khôi phục bản sao lưu?';

  @override
  String restoreBody({required Object when}) {
    return 'Bản sao lưu ($when) sẽ thay thế mọi thói quen và cài đặt trên điện thoại này.';
  }

  @override
  String connectedTo({required Object provider}) {
    return 'Đã kết nối với $provider.';
  }

  @override
  String get disconnectedNotice =>
      'Đã ngắt kết nối. Bản sao lưu của bạn vẫn còn.';

  @override
  String backedUpTo({required Object provider}) {
    return 'Đã sao lưu vào $provider.';
  }

  @override
  String noBackupIn({required Object provider}) {
    return 'Chưa có bản sao lưu nào trong $provider.';
  }

  @override
  String restoredHabits({required num count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã khôi phục $count thói quen từ bản sao lưu.',
    );
    return '$_temp0';
  }

  @override
  String get backupFailed => 'Đã xảy ra lỗi khi sao lưu. Hãy thử lại.';

  @override
  String get backupAccessDenied =>
      'Quyền truy cập Google Drive chưa được cho phép.';

  @override
  String get backupSignInCancelled => 'Đã hủy đăng nhập Google.';

  @override
  String get backupSignInFailed => 'Không thể đăng nhập Google.';

  @override
  String get backupSignInAgain =>
      'Google Drive cần bạn đăng nhập lại. Mở Cài đặt rồi nhấn Sao lưu ngay.';

  @override
  String get backupOffline =>
      'Không thể kết nối Google Drive. Kiểm tra mạng rồi thử lại.';

  @override
  String get backupStorageFull => 'Bộ nhớ Google của bạn đã đầy.';

  @override
  String get backupRefused =>
      'Google Drive từ chối truy cập. Hãy ngắt kết nối rồi kết nối lại trong Cài đặt.';

  @override
  String get backupServerProblem => 'Google Drive gặp sự cố. Hãy thử lại sau.';

  @override
  String get backupICloudOff =>
      'iCloud đang tắt. Đăng nhập iCloud và bật iCloud Drive trong ứng dụng Cài đặt của iPhone.';

  @override
  String get backupICloudProblem => 'iCloud gặp sự cố. Hãy thử lại sau.';

  @override
  String get backupNotOurs =>
      'Đây không phải bản sao lưu của Neon Habit Tracker.';

  @override
  String get backupNewerVersion =>
      'Bản sao lưu này được tạo từ phiên bản mới hơn. Hãy cập nhật ứng dụng để khôi phục.';

  @override
  String get backupDamaged => 'Tệp sao lưu bị hỏng.';

  @override
  String get ringOnTimeTitle => 'Nhắc đúng giờ?';

  @override
  String get ringOnTimeBody =>
      'Để nhắc đúng phút bạn chọn, Android cần bạn cho phép Neon đặt chuông báo và lời nhắc. Nếu không, lời nhắc có thể trễ tới một giờ.';

  @override
  String get notNow => 'Để sau';

  @override
  String get allow => 'Cho phép';

  @override
  String get channelName => 'Lời nhắc thói quen';

  @override
  String get channelDescription =>
      'Một lời nhắc vào giờ bạn đặt cho từng thói quen';

  @override
  String get reminderQuit => 'Vững vàng nhé. Check-in cho hôm nay thôi.';

  @override
  String reminderAmount({required Object amount}) {
    return 'Đến giờ cho $amount rồi. Nhấn để ghi lại.';
  }

  @override
  String get reminderCheckIn => 'Đến giờ check-in rồi. Giữ chuỗi của bạn nhé.';

  @override
  String get updateTapToCheck => 'Nhấn để kiểm tra bản cập nhật';

  @override
  String get updateChecking => 'Đang kiểm tra bản cập nhật…';

  @override
  String get updateLatest => 'Bạn đang dùng phiên bản mới nhất';

  @override
  String get updateAvailable => 'Có bản cập nhật. Nhấn để cập nhật.';

  @override
  String updateVersionOut({required Object version}) {
    return 'Đã có phiên bản $version. Nhấn để cập nhật.';
  }

  @override
  String get updateDownloading => 'Đang tải bản cập nhật…';

  @override
  String get updateDownloaded => 'Đã tải bản cập nhật. Nhấn để khởi động lại.';

  @override
  String get updateFailed => 'Cập nhật chưa hoàn tất. Nhấn để thử lại.';

  @override
  String get updateFailedSnack =>
      'Cập nhật chưa hoàn tất. Bạn có thể thử lại trong Cài đặt.';

  @override
  String get updateReadyTitle => 'Bản cập nhật đã sẵn sàng';

  @override
  String get updateReadyBody =>
      'Đã tải phiên bản Neon mới. Khởi động lại để cài đặt xong. Thói quen của bạn vẫn giữ nguyên.';

  @override
  String get restartNow => 'Khởi động lại ngay';

  @override
  String get updateNeededTitle => 'Cần cập nhật';

  @override
  String get updateNeededBody =>
      'Phiên bản Neon này cần một bản sửa lỗi quan trọng. Hãy cập nhật để tiếp tục theo dõi thói quen. Thói quen của bạn vẫn giữ nguyên.';

  @override
  String get update => 'Cập nhật';

  @override
  String get newVersionTitle => 'Có phiên bản mới';

  @override
  String get newVersionBody =>
      'Neon có phiên bản mới với các bản sửa lỗi và cải tiến. Cập nhật ngay, hoặc cứ dùng tiếp và cập nhật sau.';

  @override
  String newVersionNamedBody({required Object version}) {
    return 'Neon $version đã ra mắt với các bản sửa lỗi và cải tiến. Cập nhật ngay, hoặc cứ dùng tiếp và cập nhật sau.';
  }

  @override
  String get later => 'Để sau';
}
