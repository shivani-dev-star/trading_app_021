
class MoneyUtils {
  static String format(int amountPaise) {
    final rupees = amountPaise / 100;
    return '₹${rupees.toStringAsFixed(2)}';
  }
}
