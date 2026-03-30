import 'package:flutter/material.dart';
import 'package:evolskillsapp/screens/welcome.dart';

class SignupSuccessScreen extends StatelessWidget {
  final Map<String, dynamic> userData;

  const SignupSuccessScreen({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    String firstName = userData['first_name'] ?? "";
    String lastName = userData['last_name'] ?? "";
    String name = "$firstName $lastName".trim();
    String role = userData['user_role'] ?? "";
    String email = userData['email_address'] ?? "";

    String avatarLetter = firstName.isNotEmpty ? firstName.substring(0, 1) : "";

    return Scaffold(
      backgroundColor: const Color(0xff0F0F0F),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              children: [
                const SizedBox(height: 40),

                /// SOFT GLOW SUCCESS ICON
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.green.withValues(alpha: 0.08),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withValues(alpha: 0.25),
                        blurRadius: 18,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 90,
                  ),
                ),

                const SizedBox(height: 15),

                const Text(
                  "Account Created Successfully",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Welcome aboard! Your account is ready.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),

                const SizedBox(height: 40),

                /// PROFILE CARD
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: const Color(0xff1C1C1C),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: const Color(0xffFFD400),
                        child: Text(
                          avatarLetter,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        role,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        email,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                Column(
                  children: const [
                    Text(
                      "Profile Setup Complete",
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                    SizedBox(height: 10),
                    LinearProgressIndicator(
                      value: 1,
                      minHeight: 6,
                      backgroundColor: Color(0xff2A2A2A),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xffFFD400),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 60),

                /// BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffFFD400),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Welcome(), // <- fixed
                        ),
                        (route) => false,
                      );
                    },
                    child: const Text(
                      "Go to Login",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
