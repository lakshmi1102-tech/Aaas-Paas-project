import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_projext/homescreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Otpscreen extends StatefulWidget {
  const Otpscreen({super.key});

  @override
  State<Otpscreen> createState() => _OtpscreenState();
}

class _OtpscreenState extends State<Otpscreen> {
  final  otp1Controller=TextEditingController();
  final  otp2Controller=TextEditingController();
  final  otp3Controller=TextEditingController();
  final  otp4Controller=TextEditingController();
  final  otp5Controller=TextEditingController();
  final  otp6Controller=TextEditingController();

  @override
   void dispose(){
    otp1Controller.dispose();
    otp2Controller.dispose();
    otp3Controller.dispose();
    otp4Controller.dispose();
    otp5Controller.dispose();
    otp6Controller.dispose();
    super.dispose();
   }

   Future<void> saveLogin() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool("isLoggedIn", true);
}

   
   Widget otpBox (TextEditingController controller){
    return SizedBox(
      width: 50,
      height: 60,
      child:TextField(
                controller:controller,
                textAlign: .center,
                keyboardType:TextInputType.number,
                maxLength: 1,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                counterText: "",
                filled: true,
                fillColor: Color(0xFFF5F5F5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  ),

                focusedBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(15),
                   borderSide: BorderSide(color: Color(0xFF0A6B3A),
                      width: 2,
                    ),
                  ),
                ),
                onChanged: (value){
                  if (value.length==1){
                    FocusScope.of(context).nextFocus();
                  }
                },
              ),
    );
   }


Future<void> verifyotp() async {
  String otp = otp1Controller.text +
      otp2Controller.text +
      otp3Controller.text +
      otp4Controller.text +
      otp5Controller.text +
      otp6Controller.text;

  if (otp.length != 6) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Please enter valid 6-digit OTP"),
      ),
    );
    return;
  }

  // Save login status
  await saveLogin();

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => Homescreen(),
    ),
  );
}

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
            backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.all(20),
          
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start, 
             children: [
               IconButton(
                  padding: EdgeInsets.zero,
                  alignment:.centerLeft,
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_back,
                    size: 30,  
                  ),
                ),
              

              const SizedBox(height: 20),

              const Text(
                "Verify OTP",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                "We sent a 6-digit code to +\n914567890567 ",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 40),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
               otpBox(otp1Controller),
               otpBox(otp2Controller),
               otpBox(otp3Controller),
               otpBox(otp4Controller),
               otpBox(otp5Controller),
               otpBox(otp6Controller),
              ],
            ),
            
             SizedBox(height: 25),

              Center(
                child: Text(
                  "Resend OTP in 00:45",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),

               SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 60,

                child: ElevatedButton(
                  onPressed:verifyotp,
                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:  Color(0xFF154212),
                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(35),
                    ),
                  ),

                  child: const Row(
                    mainAxisAlignment:
                        MainAxisAlignment.center,
                    children: [
                      Text(
                        "Verify & Continue",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(
                        Icons.arrow_forward,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25,),
              Center(
                child: Row(
                  mainAxisSize: .min,
                  children: [
                    Icon(Icons.lock,
                    size: 16,
                    color: Colors.grey,
                    ),
                    SizedBox(width:5,),
                    Text("Secured by Aas-Pass",
                    style: TextStyle(
                      color: Colors.grey
                    ),
                    ),
                  ],
                ),
              ),
            ],
          ),
      ),
      ),
    );
              
  }
}
    