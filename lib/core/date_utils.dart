class DateUtils {
  static int calculateYearsWorked(String joiningDate) {
    try {
      final joined = DateTime.parse(joiningDate);
      final now = DateTime.now();
      int years = now.year - joined.year;

      // adjust if anniversary hasn't occurred yet this year
      if (now.month < joined.month ||
          (now.month == joined.month && now.day < joined.day)) {
        years--;
      }
      return years;
    } catch (e) {
      return 0;
    }
  }

  static bool isEligibleForBadge(String joiningDate, bool isActive) {
    final years = calculateYearsWorked(joiningDate);
    return years >= 5 && isActive;
  }

  static String formatDate(String joiningDate) {
    try {
      final date = DateTime.parse(joiningDate);
      const months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ];
      return '${months[date.month - 1]} ${date.day}, ${date.year}';
    } catch (e) {
      return joiningDate;
    }
  }
}
