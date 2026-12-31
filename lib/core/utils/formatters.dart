/// Formatting helpers for prices and craft metrics across Weavora.
abstract final class AppFormatters {
  static String formatInr(double amount) {
    final rounded = amount.round().toString();
    if (rounded.length <= 3) return '₹$rounded';
    final lastThree = rounded.substring(rounded.length - 3);
    final remaining = rounded.substring(0, rounded.length - 3);
    final formattedPrefix = remaining.replaceAllMapped(
      RegExp(r'(\d)(?=(\d{2})+$)'),
      (match) => '${match[1]},',
    );
    return '₹$formattedPrefix,$lastThree';
  }

  static String formatLoomHours(int hours) => '$hours hrs loom craft';
}
