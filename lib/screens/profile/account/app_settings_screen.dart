import 'package:flutter/material.dart';
import 'package:evolskillsapp/themes/app_colors.dart';
import 'package:evolskillsapp/themes/text_styles.dart';

class AppSettingsScreen extends StatefulWidget {
  const AppSettingsScreen({super.key});

  @override
  State<AppSettingsScreen> createState() => _AppSettingsScreenState();
}

class _AppSettingsScreenState extends State<AppSettingsScreen> {
  //-----------------------------------------
  /// STATE
  //-----------------------------------------

  bool darkMode = true;
  bool pushNotifications = true;
  bool emailNotifications = true;
  bool jobAlerts = true;
  bool dailyVocab = false;
  bool twoFactor = false;
  bool activityStatus = true;

  String language = "English";
  String fontSize = "Medium";
  String profileVisibility = "Everyone";

  //-----------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text("App Settings", style: AppTextStyles.title),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          //-----------------------------------------
          /// GENERAL
          //-----------------------------------------
          _sectionTitle("GENERAL"),

          _settingsCard([
            _dropdownTile(
              icon: Icons.language,
              title: "Language",
              subtitle: "Select your preferred language",
              value: language,
              options: const ["English", "Hindi"],
              onChanged: (v) => setState(() => language = v),
            ),

            _switchTile(
              icon: Icons.dark_mode,
              title: "Dark Mode",
              subtitle: "Always use dark theme",
              value: darkMode,
              onChanged: (v) => setState(() => darkMode = v),
            ),

            _dropdownTile(
              icon: Icons.text_fields,
              title: "Font Size",
              subtitle: "Adjust text size",
              value: fontSize,
              options: const ["Small", "Medium", "Large"],
              onChanged: (v) => setState(() => fontSize = v),
            ),
          ]),

          const SizedBox(height: 24),

          //-----------------------------------------
          /// NOTIFICATIONS
          //-----------------------------------------
          _sectionTitle("NOTIFICATIONS"),

          _settingsCard([
            _switchTile(
              icon: Icons.notifications,
              title: "Push Notifications",
              subtitle: "Receive alerts on your device",
              value: pushNotifications,
              onChanged: (v) => setState(() => pushNotifications = v),
            ),

            _switchTile(
              icon: Icons.email,
              title: "Email Notifications",
              subtitle: "Receive updates via email",
              value: emailNotifications,
              onChanged: (v) => setState(() => emailNotifications = v),
            ),

            _switchTile(
              icon: Icons.work,
              title: "Job Alerts",
              subtitle: "New job matching your profile",
              value: jobAlerts,
              onChanged: (v) => setState(() => jobAlerts = v),
            ),

            _switchTile(
              icon: Icons.menu_book,
              title: "Daily Vocabulary",
              subtitle: "Word of the day reminder",
              value: dailyVocab,
              onChanged: (v) => setState(() => dailyVocab = v),
            ),
          ]),

          const SizedBox(height: 24),

          //-----------------------------------------
          /// PRIVACY
          //-----------------------------------------
          _sectionTitle("PRIVACY & SECURITY"),

          _settingsCard([
            _dropdownTile(
              icon: Icons.visibility,
              title: "Profile Visibility",
              subtitle: "Who can see your profile",
              value: profileVisibility,
              options: const ["Everyone", "Only Me"],
              onChanged: (v) => setState(() => profileVisibility = v),
            ),

            _switchTile(
              icon: Icons.lock,
              title: "Two-Factor Auth",
              subtitle: "Add extra security",
              value: twoFactor,
              onChanged: (v) => setState(() => twoFactor = v),
            ),

            _switchTile(
              icon: Icons.chat,
              title: "Show Activity Status",
              subtitle: "Let others see when you're online",
              value: activityStatus,
              onChanged: (v) => setState(() => activityStatus = v),
            ),
          ]),

          const SizedBox(height: 24),

          //-----------------------------------------
          /// DATA
          //-----------------------------------------
          _sectionTitle("DATA & STORAGE"),

          _settingsCard([
            _arrowTile(
              icon: Icons.cleaning_services,
              title: "Clear Cache",
              subtitle: "Free up storage space",
              trailing: "24 MB",
              onTap: () {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text("Cache cleared")));
              },
            ),

            _arrowTile(
              icon: Icons.delete_forever,
              title: "Delete Account",
              subtitle: "Permanently remove your data",
              isDanger: true,
              onTap: _deleteDialog,
            ),
          ]),

          const SizedBox(height: 30),

          //-----------------------------------------
          /// FOOTER
          //-----------------------------------------
          const Center(
            child: Column(
              children: [
                Text("EvolSkills v2.1.0", style: TextStyle(color: Colors.grey)),

                SizedBox(height: 6),

                Text(
                  "Made with ❤️ in India",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //-----------------------------------------
  /// WIDGETS
  //-----------------------------------------

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.grey,
          letterSpacing: 1.2,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  //-----------------------------------------

  Widget _settingsCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(children: children),
    );
  }

  //-----------------------------------------
  /// SWITCH TILE
  //-----------------------------------------

  Widget _switchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return SwitchListTile(
      value: value,
      onChanged: onChanged,
      activeThumbColor: AppColors.primary,
      title: Text(title, style: AppTextStyles.cardTitle),
      subtitle: Text(subtitle, style: AppTextStyles.cardSubtitle),
      secondary: Icon(icon, color: AppColors.primary),
    );
  }

  //-----------------------------------------
  /// DROPDOWN TILE
  //-----------------------------------------

  Widget _dropdownTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required String value,
    required List<String> options,
    required Function(String) onChanged,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title, style: AppTextStyles.cardTitle),
      subtitle: Text(subtitle, style: AppTextStyles.cardSubtitle),
      trailing: DropdownButton<String>(
        value: value,
        dropdownColor: AppColors.card,
        underline: const SizedBox(),
        style: const TextStyle(color: Colors.white),
        items: options
            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
            .toList(),
        onChanged: (v) => onChanged(v!),
      ),
    );
  }

  //-----------------------------------------
  /// ARROW TILE
  //-----------------------------------------

  Widget _arrowTile({
    required IconData icon,
    required String title,
    required String subtitle,
    String? trailing,
    bool isDanger = false,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Icon(
        icon,
        color: isDanger ? Colors.redAccent : AppColors.primary,
      ),
      title: Text(
        title,
        style: AppTextStyles.cardTitle.copyWith(
          color: isDanger ? Colors.redAccent : Colors.white,
        ),
      ),
      subtitle: Text(subtitle, style: AppTextStyles.cardSubtitle),
      trailing: trailing != null
          ? Text(trailing, style: const TextStyle(color: Colors.grey))
          : const Icon(Icons.arrow_forward_ios, size: 16),
    );
  }

  //-----------------------------------------
  /// DELETE DIALOG
  //-----------------------------------------

  void _deleteDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text("Delete Account"),
        content: const Text(
          "Are you sure you want to permanently delete your account?",
        ),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Delete"),
            onPressed: () {
              Navigator.pop(context);

              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text("Account deleted")));
            },
          ),
        ],
      ),
    );
  }
}
