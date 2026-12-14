/// Pure date-based streak calculation safe across month and year boundaries.
class StreakCalculator {
  static String formatYmd(DateTime d) {
    final y = d.year.toString().padLeft(4, '0');
    final m = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '$y-$m-$day';
  }

  static DateTime parseYmd(String ymd) {
    final parts = ymd.split('-');
    if (parts.length != 3) {
      throw FormatException('Invalid YYYY-MM-DD date: $ymd');
    }
    final y = int.parse(parts[0]);
    final m = int.parse(parts[1]);
    final d = int.parse(parts[2]);
    return DateTime.utc(y, m, d);
  }

  static ({int currentStreak, int bestStreak}) compute(
    Iterable<String> doneYmds,
    String todayYmd,
  ) {
    final uniqueDates = doneYmds.map(parseYmd).toSet().toList()..sort();
    if (uniqueDates.isEmpty) {
      return (currentStreak: 0, bestStreak: 0);
    }

    final dateSet = uniqueDates.toSet();
    final today = parseYmd(todayYmd);

    var cursor = dateSet.contains(today)
        ? today
        : today.subtract(const Duration(days: 1));
    var current = 0;
    while (dateSet.contains(cursor)) {
      current += 1;
      cursor = DateTime.utc(cursor.year, cursor.month, cursor.day - 1);
    }

    var best = 1;
    var run = 1;
    for (var i = 1; i < uniqueDates.length; i++) {
      final prev = uniqueDates[i - 1];
      final expectedNext = DateTime.utc(prev.year, prev.month, prev.day + 1);
      if (uniqueDates[i] == expectedNext) {
        run += 1;
        if (run > best) best = run;
      } else {
        run = 1;
      }
    }

    return (currentStreak: current, bestStreak: best);
  }
}
