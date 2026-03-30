import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:evolskillsapp/models/faq.dart';
import 'package:evolskillsapp/models/vocab.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const baseUrl = "https://evolbees.evolskills.com/api";

  //--------------------------------
  /// LOGIN
  //--------------------------------

  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/login"),
        headers: {"Accept": "application/json"},
        body: {"email": email, "password": password},
      );

      final data = jsonDecode(response.body);

      /// SAVE TOKEN + USER DATA
      if (data["token"] != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("token", data["token"]);

        if (data["user"] != null) {
          final user = data["user"];
          await prefs.setString("user_name", "${user["first_name"] ?? ""} ${user["last_name"] ?? ""}".trim());
          await prefs.setString("user_email", user["user_email"] ?? "");
        }
      }

      return data;
    } catch (e) {
      return {"status": 0, "message": "Server error. Try again."};
    }
  }

  static Future<Map<String, dynamic>> signup(Map<String, dynamic> body) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/signup"),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
        body: jsonEncode(body),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {"status": 0, "message": "Signup failed"};
    }
  }

  //--------------------------------
  /// TOKEN
  //--------------------------------

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }

  //--------------------------------
  /// AUTH HEADERS
  //--------------------------------

  static Future<Map<String, String>> getHeaders() async {
    final token = await getToken();

    return {"Authorization": "Bearer $token", "Accept": "application/json"};
  }

  //--------------------------------
  /// LOGOUT
  //--------------------------------

  static Future logout() async {
    final headers = await getHeaders();

    await http.post(Uri.parse("$baseUrl/logout"), headers: headers);

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("token");
    await prefs.remove("user_name");
    await prefs.remove("user_email");
  }

  //--------------------------------
  /// CHANGE PASSWORD
  //--------------------------------

  static Future<String?> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final headers = await getHeaders();

      final response = await http.post(
        Uri.parse("$baseUrl/change-password"),
        headers: {...headers, "Content-Type": "application/json"},
        body: jsonEncode({
          "current_password": currentPassword,
          "new_password": newPassword,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return null;
      } else {
        return data["message"] ?? "Password change failed";
      }
    } catch (e) {
      return "Server error. Try again.";
    }
  }

  //--------------------------------
  /// Vocabulary
  //--------------------------------

  static Future<List<Vocab>> getvocabs() async {
    try {
      final headers = await getHeaders();

      final response = await http.get(
        Uri.parse("$baseUrl/getvocab"),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        if (decoded['status'] == 1) {
          List list = decoded['vocabs'];

          return list.map((e) => Vocab.fromJson(e)).toList();
        }
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  //--------------------------------
  /// GET PSYCHOMETRIC QUESTIONS
  //--------------------------------

  static Future<Map<String, dynamic>> getPsychometricQuestions() async {
    try {
      final headers = await getHeaders();

      final response = await http.get(
        Uri.parse("$baseUrl/psychometric-test"),
        headers: headers,
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {"status": 0, "message": "Failed to load questions"};
    }
  }

  //--------------------------------
  /// GET USER PROFILE
  //--------------------------------

  static Future<Map<String, dynamic>> getUserProfile() async {
    try {
      final headers = await getHeaders();

      final response = await http.get(
        Uri.parse("$baseUrl/user"),
        headers: headers,
      );

      final data = jsonDecode(response.body);

      // Also update local cache
      if (data["first_name"] != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("user_name", "${data["first_name"] ?? ""} ${data["last_name"] ?? ""}".trim());
        await prefs.setString("user_email", data["user_email"] ?? "");
      }

      return {"status": 1, "user": data};
    } catch (e) {
      return {"status": 0, "message": "Failed to load profile"};
    }
  }

  //--------------------------------
  /// UPDATE USER PROFILE
  //--------------------------------

  static Future<Map<String, dynamic>> updateUserProfile(Map<String, dynamic> data) async {
    try {
      final headers = await getHeaders();

      debugPrint('[UPDATE] Sending: ${jsonEncode(data)}');

      final response = await http.post(
        Uri.parse("$baseUrl/update"),
        headers: {...headers, "Content-Type": "application/json"},
        body: jsonEncode(data),
      );

      debugPrint('[UPDATE] Status: ${response.statusCode}');
      debugPrint('[UPDATE] Response: ${response.body}');

      final result = jsonDecode(response.body);

      // Update local cache on success
      if (result["status"] == 1 && result["user"] != null) {
        final user = result["user"];
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("user_name", "${user["first_name"] ?? ""} ${user["last_name"] ?? ""}".trim());
        await prefs.setString("user_email", user["user_email"] ?? "");
      }

      return result;
    } catch (e) {
      return {"status": 0, "message": "Update failed: $e"};
    }
  }

  //--------------------------------
  /// GET EPCN PRICING
  //--------------------------------

  static Future<Map<String, dynamic>> getEpcnPricing() async {
    try {
      final headers = await getHeaders();

      final response = await http.get(
        Uri.parse("$baseUrl/epcn-pricing"),
        headers: headers,
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {"status": 0, "message": "Failed to fetch pricing"};
    }
  }

  //--------------------------------
  /// INITIATE PAYMENT
  //--------------------------------

  static Future<Map<String, dynamic>> initiatePayment() async {
    try {
      final headers = await getHeaders();

      final response = await http.post(
        Uri.parse("$baseUrl/initiate-payment"),
        headers: headers,
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {"status": 0, "message": "Payment initiation failed"};
    }
  }

  //--------------------------------
  /// CHECK PAYMENT STATUS
  //--------------------------------

  static Future<Map<String, dynamic>> checkPaymentStatus() async {
    try {
      final headers = await getHeaders();

      final response = await http.get(
        Uri.parse("$baseUrl/payment-status"),
        headers: headers,
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {"status": 0, "message": "Status check failed"};
    }
  }

  //--------------------------------
  /// FAQ
  //--------------------------------

  static Future<List<Faq>> getfaqs() async {
    try {
      final headers = await getHeaders();

      final response = await http.get(
        Uri.parse("$baseUrl/getfaq"),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        if (decoded['status'] == 1) {
          List list = decoded['faqs'];
          return list.map((e) => Faq.fromJson(e)).toList();
        }
      }
      return [];
    } catch (e) {
      return [];
    }
  }
}
