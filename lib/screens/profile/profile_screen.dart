import 'package:flutter/material.dart';
import 'package:evolskillsapp/themes/app_colors.dart';
import 'package:evolskillsapp/themes/text_styles.dart';

import 'package:evolskillsapp/screens/profile/account/edit_profile_screen.dart';
import 'package:evolskillsapp/screens/profile/account/change_password_screen.dart';
import 'package:evolskillsapp/screens/profile/account/app_settings_screen.dart';

import 'package:evolskillsapp/screens/profile/support/help_faq_screen.dart';
import 'package:evolskillsapp/screens/profile/support/support_contact_screen.dart';
import 'package:evolskillsapp/screens/profile/support/terms_privacy_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  //--------------------------------------------------
  /// NAVIGATION HELPER (Senior Level Practice)
  //--------------------------------------------------

  void _go(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  //--------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text("Profile", style: AppTextStyles.title),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          //--------------------------------------------------
          /// PROFILE CARD
          //--------------------------------------------------
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: AppColors.primary,
                  child: Icon(Icons.person, size: 40, color: Colors.black),
                ),

                const SizedBox(height: 12),

                const Text("Akash Sahay", style: AppTextStyles.cardTitle),

                const SizedBox(height: 4),

                const Text("akash@.com", style: AppTextStyles.cardSubtitle),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    _StatItem("68", "Words Learned"),
                    _StatItem("7", "Day Streak"),
                    _StatItem("85%", "EPCN Score"),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          //--------------------------------------------------
          /// ACCOUNT
          //--------------------------------------------------
          const Text("Account", style: AppTextStyles.cardTitle),

          const SizedBox(height: 12),

          _menuCard([
            _menuItem(
              context,
              Icons.person,
              "Edit Profile",
              "Update your personal information",
              () => _go(context, const EditProfileScreen()),
            ),
            _menuItem(
              context,
              Icons.lock,
              "Change Password",
              "Update your security credentials",
              () => _go(context, const ChangePasswordScreen()),
            ),
            _menuItem(
              context,
              Icons.settings,
              "App Settings",
              "Language, theme & display",
              () => _go(context, const AppSettingsScreen()),
            ),
          ]),

          const SizedBox(height: 24),

          //--------------------------------------------------
          /// SUPPORT
          //--------------------------------------------------
          const Text("Support", style: AppTextStyles.cardTitle),

          const SizedBox(height: 12),

          _menuCard([
            _menuItem(
              context,
              Icons.help_outline,
              "Help & FAQ",
              "Get answers to common questions",
              () => _go(context, const HelpFaqScreen()),
            ),
            _menuItem(
              context,
              Icons.support_agent,
              "Contact Support",
              "Reach out to our team",
              () => _go(context, const SupportContactScreen()),
            ),
            _menuItem(
              context,
              Icons.description,
              "Terms & Privacy",
              "Read our policies",
              () => _go(context, const TermsPrivacyScreen()),
            ),
          ]),

          const SizedBox(height: 30),

          //--------------------------------------------------
          /// LOGOUT
          //--------------------------------------------------
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/welcome',
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFFFD700),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text("Logout", style: AppTextStyles.button),
            ),
          ),
        ],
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
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(children: children),
    );
  }

  //--------------------------------------------------
  /// MENU ITEM (FIXED VERSION)
  //--------------------------------------------------

  Widget _menuItem(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return Column(
      children: [
        ListTile(
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: .15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),
          title: Text(title, style: AppTextStyles.cardTitle),
          subtitle: Text(subtitle, style: AppTextStyles.cardSubtitle),
          trailing: const Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: Colors.grey,
          ),
          onTap: onTap, // ⭐⭐⭐ FIXED
        ),
        const Divider(height: 1, color: AppColors.border),
      ],
    );
  }
}

////////////////////////////////////////////////////////////
/// STAT WIDGET
////////////////////////////////////////////////////////////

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
        const SizedBox(height: 4),
        Text(label, style: AppTextStyles.cardSubtitle),
      ],
    );
  }
}
