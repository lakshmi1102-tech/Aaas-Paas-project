import 'dart:async';

import 'package:flutter/material.dart';
import 'package:my_projext/homescreen.dart';
import 'package:my_projext/languages.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';
void main(){
  runApp(Myapp());
}
class Myapp extends StatelessWidget {
  const Myapp ({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home:SplashScreen() ,debugShowCheckedModeBanner:false,
    theme: ThemeData(
      useMaterial3: true,
      fontFamily:GoogleFonts.lexend().fontFamily,
      textTheme: GoogleFonts.lexendTextTheme(),
    ),
    );
  }
  
}



class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
      void initState(){
        super.initState();
        checkLogin();
      }
      

  Future<void> checkLogin() async {
    // Get SharedPreferences object
    final prefs = await SharedPreferences.getInstance();

    // Read login status
    bool isLoggedIn = prefs.getBool("isLoggedIn") ?? false;

    // Wait for 3 seconds (Splash Screen)
    Timer(const Duration(seconds: 3), () {

      if (isLoggedIn) {
        // User already logged in
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Homescreen(),
          ), 
        );

      } else {
        // User not logged in
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => LanguageSelectionScreen(),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFF154212),
        body: Stack(
          children:[ 
            Container(  
                width: double.infinity, 
                child: Column(  
                mainAxisAlignment: MainAxisAlignment.center,  
                children: [  
          CircleAvatar(  
            radius: 60,  
            backgroundColor:Color(0XFFBCF0AE),  
            child: Text(  
              "A",  
              style: TextStyle(  
                fontSize: 50,  
                fontWeight: FontWeight.bold,  
                color: Color(0xFF0A6B3A),  
              ),  
            ),  
          ),  
          
          SizedBox(height: 20),  
          
          Text(  
            "Aas-Paas",  
            style: TextStyle(  
              color: Colors.white,  
              fontSize: 38,  
              fontWeight: FontWeight.bold,  
            ),  
          ),  
          
          SizedBox(height: 8),  
          
          Text(  
            "Your Neighbourhood, Delivered",  
            style: TextStyle(  
              color: Colors.white70,  
              fontSize: 16,  
            ),  
          ),  
                ],  
              ),  
            ),
            Positioned(
              top: -60,
              right: -50,
              child:Container(
                height: 240,
                width: 240,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.09)
                ),
              ),
              ),
           Positioned(
              bottom:100,
              left: -20,
              child:Container(
                height: 140,
                width: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.09)
                ),
              ),),


          ],
        ),  
);
  }
}
