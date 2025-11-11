import 'package:block_app/Provider/Auth_provider.dart';
import 'package:block_app/Screens/Home_screen.dart';
import 'package:block_app/Screens/SignUp_screen.dart';
import 'package:block_app/Widgets/Custom_Textfield.dart';
import 'package:block_app/Widgets/Custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class LoginScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
      final  auth = Provider.of<AuthProvider> (context);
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
                    obsecureText: true,
                    ),
                    SizedBox(
                      height: 50,
                    ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(double.maxFinite, 50),
                          backgroundColor: Color(0XFFE36527),
                        ),
                  onPressed: auth.isLoading
                      ? null
                      : () async {
                          final res = await auth.login(email: emailController.text.trim(), password: passwordController.text.trim());
                          if (res['success']) {
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) =>  HomeScreen()));
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res['message'])));
                          }
                        },
                  child: auth.isLoading ? CircularProgressIndicator(color: Colors.white,) :  Text("Login",style: TextStyle(
                    color: Colors.white,fontSize: 18,fontWeight: FontWeight.w600
                  ),),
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
