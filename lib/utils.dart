import 'package:intl/intl.dart';

class FormattingUtils {
  /// Format time in hours and minutes (e.g., 5:30 PM)
  static String formatTime(DateTime time) {
    return DateFormat.jm().format(time);
  }

  /// Format a number with commas (e.g., 1,000 steps)
  static String formatNumber(int number) {
    return NumberFormat("#,##0").format(number);
  }

  /// Convert milliseconds to hours and minutes
  static String durationToHoursMinutes(int durationInMillis) {
    Duration duration = Duration(milliseconds: durationInMillis);
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    return "${twoDigits(duration.inHours)}:${twoDigits(duration.inMinutes.remainder(60))}";
  }
}
