import 'package:block_app/Screens/Home_screen.dart';
import 'package:block_app/Screens/SignUp_screen.dart';
import 'package:block_app/Widgets/Custom_Textfield.dart';
import 'package:block_app/Widgets/Custom_appbar.dart';
import 'package:block_app/Widgets/Custom_button.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(10),
          child: SingleChildScrollView(
            child: Column(
              children: [
                CustomAppbar(
                  tittle: "Sign in", 
                  isShowBackButton: true
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Text("Welcome Back.!",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    fontFamily: "Inter",
                  ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  CustomTextfield(
                    hinttext: "Email or Usernname", 
                    controller: emailController
                    ),
                  SizedBox(
                    height: 15,
                  ),
                  CustomTextfield(
                    hinttext: "Passsword", 
                    controller: passwordController,
                    ),
                    SizedBox(
                      height: 50,
                    ),
                    CustomButton(
                      text: "Sign in", onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> HomeScreen()));
                      },
                      ),
                      SizedBox(
                        height: 450,
                      ),
                Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Text(
                    "Don’t have an account?",
                    style: TextStyle(color: Colors.white70),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => SignupScreen()),
                      );
                    },
                    child:  Text(
                      "Sign up",
                      style: TextStyle(color: Colors.orange),
                    ),
                  ),
                ],
              ),  
                  ],
            ),
          ),
        ),
      ),
    );
  }
}
