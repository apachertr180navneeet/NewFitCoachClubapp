import 'package:intl/intl.dart';

class DateUtil {
  // Convert ISO string to "yyyy-MM"
  static String toYearMonth(String isoDate) {
    if (isoDate.isEmpty) return "";
    try {
      final date = DateTime.parse(isoDate);
      return DateFormat('yyyy-MM').format(date);
    } catch (e) {
      return "";
    }
  }

  // Convert ISO string to "dd-MM-yyyy"
  static String toDayMonthYear(String isoDate) {
    if (isoDate.isEmpty) return "";
    try {
      final date = DateTime.parse(isoDate);
      return DateFormat('dd-MM-yyyy').format(date);
    } catch (e) {
      return "";
    }
  }

  // Convert ISO string to "MMMM yyyy" (e.g., November 2025)
  static String toMonthYearName(String isoDate) {
    if (isoDate.isEmpty) return "";
    try {
      final date = DateTime.parse(isoDate);
      return DateFormat('MMMM yyyy').format(date);
    } catch (e) {
      return "";
    }
  }

  // Convert ISO string to time format "hh:mm a"
  static String toTime(String isoDate) {
    if (isoDate.isEmpty) return "";
    try {
      final date = DateTime.parse(isoDate);
      return DateFormat('hh:mm a').format(date);
    } catch (e) {
      return "";
    }
  }

  // Generic formatter
  static String format(String isoDate, String pattern) {
    if (isoDate.isEmpty) return "";
    try {
      final date = DateTime.parse(isoDate);
      return DateFormat(pattern).format(date);
    } catch (e) {
      return "";
    }
  }
}
