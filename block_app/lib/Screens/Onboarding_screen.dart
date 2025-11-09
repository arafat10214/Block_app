import 'package:block_app/Screens/Login_screen.dart';
import 'package:block_app/Widgets/Custom_button.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: Image.asset(
                "assets/images/Onboarding.png",
                height: 400, 
                width: MediaQuery.of(context).size.width, 
                fit: BoxFit.cover, 
              ),
            ),
        
             SizedBox(height: 20),
        
             Text(
              "Welcome to Your Personal \n Blog Space",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontFamily: "Newsreader",
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: 10,
            ),
            Text("Discover articles, save your favorites, and engage \n with the community.",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontFamily: "Newsreader",
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
            ),
            SizedBox(
              height: 280,
            ),
            CustomButton(
              text: "Get Started",
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginScreen()));
              })
          ],
        ),
      ),
    );
  }
}