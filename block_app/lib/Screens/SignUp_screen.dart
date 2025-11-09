import 'package:block_app/Screens/Login_screen.dart';
import 'package:block_app/Widgets/Custom_Textfield.dart';
import 'package:block_app/Widgets/Custom_appbar.dart';
import 'package:block_app/Widgets/Custom_button.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
    final TextEditingController usernameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    final TextEditingController confirmPasswordController = TextEditingController();

   SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomAppbar(
                  tittle: "Create Account",isShowBackButton: true,
                  ),
///////////////// ---------------- Username field ------------------------------------///////////                  
                  SizedBox(
                    height: 20,
                  ),
                Text("Username",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontFamily: "Inter",
                  fontWeight: FontWeight.w700
                ),
                ),
                SizedBox(
                  height: 10,
                ),
                CustomTextfield(
                  hinttext: "Enter Your Username", 
                  controller: usernameController,
                ),
////////////////////--------------------- Email Field ------------------------------------//////////////////                
                SizedBox(
                    height: 15,
                  ),
                Text("Email",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontFamily: "Inter",
                  fontWeight: FontWeight.w500
                ),
                ),
                SizedBox(
                  height: 10,
                ),
                CustomTextfield(
                  hinttext: "Enter Your Email", 
                  controller: emailController,
                ),
                SizedBox(
                    height: 15,
                  ),
                Text("PassWord",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  fontFamily: "Inter",
                  fontWeight: FontWeight.w500
                ),
                ),
                SizedBox(
                  height: 10,
                ),
                CustomTextfield(
                  hinttext: "Enter Your Password", 
                  controller: passwordController,
                  ),
                  SizedBox(
                    height: 15,
                  ),
                Text("Confrim Password",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontFamily: "Inter",
                  fontWeight: FontWeight.w500
                ),
                ),
                SizedBox(
                  height: 10,
                ),
                CustomTextfield(
                  hinttext: "Confrim Your Password", 
                  controller: confirmPasswordController,
                ),
                SizedBox(
                  height: 20,
                ),
                CustomButton(
                  text: 'Register', 
                  onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginScreen()));
                  })
              ],        
            ),
          )
        )),
    );
  }
}