// import 'dart:convert';
// import 'package:http/http.dart' as http;

// class AuthService {
//   /// CHANGE PASSWORD API
//   static Future<String?> changePassword({
//     required String currentPassword,
//     required String newPassword,
//   }) async {
//     /// 🔥 CHANGE THIS TO YOUR API
//     final url = Uri.parse("https://yourapi.com/change-password");

//     try {
//       final response = await http.post(
//         url,
//         headers: {
//           "Content-Type": "application/json",
//           // "Authorization": "Bearer YOUR_TOKEN", // if login system exists
//         },
//         body: jsonEncode({
//           "current_password": currentPassword,
//           "new_password": newPassword,
//         }),
//       );

//       final data = jsonDecode(response.body);

//       if (response.statusCode == 200) {
//         return null; // SUCCESS
//       } else {
//         return data["message"] ?? "Password change failed";
//       }
//     } catch (e) {
//       return "Server error. Please try again.";
//     }
//   }
// }

import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  static const String baseUrl = "http://10.0.2.2:8000/api";

  //--------------------------------
  /// CHANGE PASSWORD
  //--------------------------------

  static Future<String?> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final url = Uri.parse("$baseUrl/change-password");

    try {
      final response = await http.post(
        url,
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "current_password": currentPassword,
          "new_password": newPassword,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return null; // SUCCESS
      } else {
        return data["message"] ?? "Password change failed";
      }
    } catch (e) {
      return "Server error. Try again.";
    }
  }
}
