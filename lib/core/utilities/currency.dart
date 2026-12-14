/// Formats a whole NGN amount without a third-party package.
String formatNaira(int amount) {
  final digits = amount.abs().toString();
  final grouped = StringBuffer();
  for (var index = 0; index < digits.length; index++) {
    if (index > 0 && (digits.length - index) % 3 == 0) {
      grouped.write(',');
    }
    grouped.write(digits[index]);
  }
  final sign = amount < 0 ? '-' : '';
  return '$sign\u20a6$grouped';
}
