import 'package:intl/intl.dart';

class JsonUtils {
  static DateTime? parseDateTime(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    if (value is String) {
      try {
        return DateTime.parse(value);
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  static String? formatDateTime(DateTime? date) {
    if (date == null) return null;
    return date.toIso8601String();
  }

  static String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  static String formatDateTimeFull(DateTime date) {
    return DateFormat('dd/MM/yyyy HH:mm').format(date);
  }
}

