// import 'package:flutter/material.dart';
// import '../themes/app_colors.dart';
// import '../themes/text_styles.dart';
// import 'payment_screen.dart';

// class PlanScreen extends StatelessWidget {
//   const PlanScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,

//       appBar: AppBar(
//         backgroundColor: AppColors.background,
//         elevation: 0,
//         title: const Text("Choose Plan", style: AppTextStyles.title),
//       ),

//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             /// PLAN CARD
//             Container(
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: AppColors.card,
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Column(
//                 children: [
//                   const Text(
//                     "EPCN Assessment",
//                     style: AppTextStyles.sectionTitle,
//                   ),

//                   const SizedBox(height: 10),

//                   const Text(
//                     "₹199 Only",
//                     style: TextStyle(
//                       fontSize: 28,
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.primary,
//                     ),
//                   ),

//                   const SizedBox(height: 10),

//                   const Text(
//                     "One time payment • Lifetime report",
//                     style: AppTextStyles.subtitle,
//                   ),

//                   const SizedBox(height: 20),

//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const PaymentScreen(),
//                           ),
//                         );
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: AppColors.primary,
//                       ),
//                       child: const Text(
//                         "Continue to Payment",
//                         style: AppTextStyles.button,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
