import 'dart:convert';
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

      /// SAVE TOKEN
      if (data["token"] != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("token", data["token"]);
      }

      return data;
    } catch (e) {
      return {"status": 0, "message": "Server error. Try again."};
    }
  }

  //--------------------------------
  /// SIGNUP
  //--------------------------------

  static Future<Map<String, dynamic>> signup(Map<String, dynamic> body) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/signup"),
        headers: {"Accept": "application/json"},
        body: body,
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
