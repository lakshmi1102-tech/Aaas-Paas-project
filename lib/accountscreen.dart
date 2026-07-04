import 'package:flutter/material.dart';
import 'package:my_projext/languages.dart';
import 'package:my_projext/loginscreen.dart';
import 'package:shared_preferences/shared_preferences.dart';



class Accountscreen extends StatefulWidget {
  const Accountscreen({super.key});

  @override
  State<Accountscreen> createState() => _AccountscreenState();
}

class _AccountscreenState extends State<Accountscreen> {

 Future<void> logout() async {
  final prefs = await SharedPreferences.getInstance();

  // Clear login status
  await prefs.setBool("isLoggedIn", false);

  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(
      builder: (context) => const LanguageSelectionScreen(),
    ),
    (route) => false,
  );
}
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("profile"),
      ),
      body: Center(
  child: SizedBox(
    width: 220,
    height: 55,
    child: ElevatedButton.icon(
      onPressed: () async {
        await logout();
      },
      icon: Icon(
        Icons.logout_outlined,
        color: Colors.white,
      ),
      label: Text(
        "Logout",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF154212),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        elevation: 5,
      ),
    ),
  ),
)
  
    );
  }
}
