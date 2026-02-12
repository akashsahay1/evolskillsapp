import 'package:shared_preferences/shared_preferences.dart';

class PaymentStatus {
  static const String _key = "epcn_paid";

  /// MARK PAID
  static Future<void> setPaid() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, true);
  }

  /// CHECK PAYMENT
  static Future<bool> isPaid() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_key) ?? false;
  }

  /// RESET (for testing)
  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
