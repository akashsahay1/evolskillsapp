// import 'package:flutter/material.dart';

// class AppFooter extends StatelessWidget {
//   final int currentIndex;
//   final Function(int) onTap;

//   const AppFooter({super.key, required this.currentIndex, required this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return BottomNavigationBar(
//       type: BottomNavigationBarType.fixed, // REQUIRED for 5 items
//       currentIndex: currentIndex,
//       onTap: onTap,

//       backgroundColor: Colors.black,
//       selectedItemColor: const Color(0xFFFFD600),
//       unselectedItemColor: Colors.grey,
//       showUnselectedLabels: true,

//       items: const [
//         BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
//         BottomNavigationBarItem(icon: Icon(Icons.public), label: 'EPCN'),
//         BottomNavigationBarItem(icon: Icon(Icons.work), label: 'Career'),
//         BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Vocab'),
//         BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../themes/app_colors.dart';
import '../themes/text_styles.dart';

class AppFooter extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppFooter({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed, // REQUIRED for 5 items
      currentIndex: currentIndex,
      onTap: onTap,

      backgroundColor: AppColors.card,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.grey,

      // ✅ THIS IS WHAT YOU WERE MISSING
      selectedLabelStyle: AppTextStyles.footerActive,
      unselectedLabelStyle: AppTextStyles.footerInactive,

      showUnselectedLabels: true,

      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.public), label: 'EPCN'),
        BottomNavigationBarItem(icon: Icon(Icons.work), label: 'Career'),
        BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Vocab'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
    );
  }
}
