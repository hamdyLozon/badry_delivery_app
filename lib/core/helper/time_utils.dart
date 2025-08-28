import 'package:easy_localization/easy_localization.dart';

class TimeUtils {
  static String timeAgoSinceDate(DateTime? date, {bool numericDates = true}) {
    if (date == null) {
      return 'never	';
    }
    final date2 = DateTime.now();
    final difference = date2.difference(date);

    if (difference.inSeconds < 5) {
      return 'الآن';
    } else if (difference.inSeconds < 60) {
      return 'منذ ${difference.inSeconds} ثواني';
    } else if (difference.inMinutes < 60) {
      return (difference.inMinutes == 1)
          ? 'منذ دقيقة واحدة'
          : 'منذ ${difference.inMinutes} دقائق';
    } else if (difference.inHours < 24) {
      return (difference.inHours == 1)
          ? 'منذ ساعة واحدة'
          : 'منذ ${difference.inHours} ساعات';
    } else if (difference.inDays < 7) {
      return (difference.inDays == 1)
          ? 'منذ يوم واحد'
          : 'منذ ${difference.inDays} أيام';
    } else {
      // For older dates, show the actual date
      return DateFormat.yMMMd().format(date);
    }
  }
}
