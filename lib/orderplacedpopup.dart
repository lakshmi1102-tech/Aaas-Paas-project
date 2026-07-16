// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:my_projext/checkoutscreen.dart';



// class OrderPlacedPopupScreen extends StatefulWidget {
//   const OrderPlacedPopupScreen({super.key});

//   @override
//   State<OrderPlacedPopupScreen> createState() =>
//       _OrderPlacedPopupScreenState();
// }

// class _OrderPlacedPopupScreenState
//     extends State<OrderPlacedPopupScreen> {
//   @override
//   void initState() {
//     super.initState();

//     // after 2 sec need to go checkout page
//     Timer(const Duration(seconds: 2), () {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (context) =>CheckOutScreen(),
//         ),
//       );
//     });
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor:Colors.transparent,
//       body: Center(
//         child: Container(
//           width: 250,
//           padding: const EdgeInsets.symmetric(
//             horizontal: 20,
//             vertical: 25,
//           ),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(25),
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               /// Green circle icon
//               Container(
//                 height: 70,
//                 width: 70,
//                 decoration: const BoxDecoration(
//                   color: Color(0xFF0A6B3A),
//                   shape: BoxShape.circle,
//                 ),
//                 child: const Icon(
//                   Icons.check,
//                   color: Colors.white,
//                   size: 40,
//                 ),
//               ),

//               const SizedBox(height: 20),

//               /// Order placed text
//               const Text(
//                 "Order Placed! 🎉",
//                 style: TextStyle(
//                   fontSize: 22,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),

//               const SizedBox(height: 8),

//               const Text(
//                 "Your order is confirmed and\nbeing prepared.",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: Colors.grey,
//                   fontSize: 14,
//                 ),
//               ),

//               const SizedBox(height: 20),

//               /// Order ID box
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.symmetric(
//                   vertical: 14,
//                 ),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFF8F1E7),
//                   borderRadius: BorderRadius.circular(14),
//                 ),
//                 child: const Column(
//                   children: [
//                     Text(
//                       "Order ID",
//                       style: TextStyle(
//                         color: Colors.grey,
//                         fontSize: 12,
//                       ),
//                     ),
//                     SizedBox(height: 4),
//                     Text(
//                       "#ORD-7231",
//                       style: TextStyle(
//                         color: Colors.deepOrange,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 18),

//               const Text(
//                 "Redirecting to tracking...",
//                 style: TextStyle(
//                   color: Colors.grey,
//                   fontSize: 13,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }