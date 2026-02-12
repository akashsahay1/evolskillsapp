import 'package:flutter/material.dart';

// Widgets
import '../widgets/app_footer.dart';

// Screens
import 'home.dart';
import 'epcn/epcn_test.dart';
import 'career/browse_jobs.dart';
import 'vocab/vocab_screen.dart';
import 'profile/profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  //--------------------------------------------------
  /// IMPORTANT:
  /// Do NOT use const List here.
  /// IndexedStack keeps screens alive.
  //--------------------------------------------------

  final List<Widget> pages = [
    const HomeScreen(),
    const EpcnScreen(),
    const BrowseJobsScreen(),
    const VocabScreen(),
    const ProfileScreen(), // ⭐ FIXED (Career tab)
    // const Center(
    // child: Text("Vocab", style: TextStyle(color: Colors.white)),
    const VocabScreen(),
    // ),
    const Center(
      child: Text("Profile", style: TextStyle(color: Colors.white)),
    ),
  ];

  //--------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// ⭐ Senior-level navigation pattern
      /// Prevents rebuild when switching tabs
      body: IndexedStack(index: currentIndex, children: pages),

      bottomNavigationBar: AppFooter(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
