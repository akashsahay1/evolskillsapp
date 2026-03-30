import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:evolskillsapp/themes/app_colors.dart';
import 'package:evolskillsapp/services/api_service.dart';

import 'package:evolskillsapp/screens/profile/account/edit_profile_screen.dart';
import 'package:evolskillsapp/screens/profile/account/change_password_screen.dart';
import 'package:evolskillsapp/screens/profile/account/app_settings_screen.dart';

import 'package:evolskillsapp/screens/profile/support/help_faq_screen.dart';
import 'package:evolskillsapp/screens/profile/support/support_contact_screen.dart';
import 'package:evolskillsapp/screens/profile/support/terms_privacy_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String userName = "";
  String userEmail = "";

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString("user_name") ?? "User";
      userEmail = prefs.getString("user_email") ?? "";
    });
  }

  void _go(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  Future<void> _logout() async {
    await ApiService.logout();
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final avatarLetter = userName.isNotEmpty ? userName[0].toUpperCase() : "U";

    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          children: [
            //--------------------------------------------------
            /// PROFILE HEADER
            //--------------------------------------------------
            const SizedBox(height: 10),

            Center(
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primary,
                      AppColors.primary.withValues(alpha: 0.7),
                    ],
                  ),
                ),
                child: Center(
                  child: Text(
                    avatarLetter,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Center(
              child: Text(
                userName,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
            ),

            const SizedBox(height: 4),

            Center(
              child: Text(
                userEmail,
                style: const TextStyle(fontSize: 13, color: AppColors.grey),
              ),
            ),

            const SizedBox(height: 16),

            //--------------------------------------------------
            /// STATS ROW
            //--------------------------------------------------
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: const Row(
                children: [
                  Expanded(child: _StatItem("68", "Words")),
                  _VerticalDivider(),
                  Expanded(child: _StatItem("7", "Streak")),
                  _VerticalDivider(),
                  Expanded(child: _StatItem("85%", "EPCN")),
                ],
              ),
            ),

            const SizedBox(height: 24),

            //--------------------------------------------------
            /// ACCOUNT SECTION
            //--------------------------------------------------
            const Padding(
              padding: EdgeInsets.only(left: 4, bottom: 10),
              child: Text(
                "ACCOUNT",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.grey,
                  letterSpacing: 1.2,
                ),
              ),
            ),

            _menuCard([
              _menuItem(
                Icons.person_outline,
                "Edit Profile",
                () => _go(context, const EditProfileScreen()),
              ),
              _menuItem(
                Icons.lock_outline,
                "Change Password",
                () => _go(context, const ChangePasswordScreen()),
              ),
              _menuItem(
                Icons.tune,
                "App Settings",
                () => _go(context, const AppSettingsScreen()),
                isLast: true,
              ),
            ]),

            const SizedBox(height: 20),

            //--------------------------------------------------
            /// SUPPORT SECTION
            //--------------------------------------------------
            const Padding(
              padding: EdgeInsets.only(left: 4, bottom: 10),
              child: Text(
                "SUPPORT",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.grey,
                  letterSpacing: 1.2,
                ),
              ),
            ),

            _menuCard([
              _menuItem(
                Icons.help_outline,
                "Help & FAQ",
                () => _go(context, const HelpFaqScreen()),
              ),
              _menuItem(
                Icons.chat_bubble_outline,
                "Contact Support",
                () => _go(context, const SupportContactScreen()),
              ),
              _menuItem(
                Icons.shield_outlined,
                "Terms & Privacy",
                () => _go(context, const TermsPrivacyScreen()),
                isLast: true,
              ),
            ]),

            const SizedBox(height: 28),

            //--------------------------------------------------
            /// LOGOUT
            //--------------------------------------------------
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton.icon(
                onPressed: _logout,
                icon: const Icon(Icons.logout, color: Colors.redAccent, size: 20),
                label: const Text(
                  "Logout",
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.redAccent, width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            //--------------------------------------------------
            /// APP VERSION
            //--------------------------------------------------
            const Center(
              child: Text(
                "EvolSkills v1.0.0",
                style: TextStyle(fontSize: 11, color: AppColors.grey),
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  //--------------------------------------------------
  /// MENU CARD
  //--------------------------------------------------

  Widget _menuCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(children: children),
    );
  }

  //--------------------------------------------------
  /// MENU ITEM
  //--------------------------------------------------

  Widget _menuItem(
    IconData icon,
    String title,
    VoidCallback onTap, {
    bool isLast = false,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: isLast
              ? const BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                )
              : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: AppColors.primary, size: 20),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: AppColors.white,
                    ),
                  ),
                ),

                const Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: AppColors.grey,
                ),
              ],
            ),
          ),
        ),
        if (!isLast)
          const Padding(
            padding: EdgeInsets.only(left: 68),
            child: Divider(height: 1, color: AppColors.border),
          ),
      ],
    );
  }
}

//--------------------------------------------------
/// STAT ITEM
//--------------------------------------------------

class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: AppColors.grey),
        ),
      ],
    );
  }
}

//--------------------------------------------------
/// VERTICAL DIVIDER
//--------------------------------------------------

class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 30,
      color: AppColors.border,
    );
  }
}
