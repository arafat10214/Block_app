import 'package:block_app/Provider/Auth_provider.dart';
import 'package:block_app/Screens/Login_screen.dart';
import 'package:block_app/Widgets/Custom_Textfield.dart';
import 'package:block_app/Widgets/Custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatelessWidget {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomAppbar(tittle: "Create Account", isShowBackButton: true),
                ///////////////// ---------------- Username field ------------------------------------///////////
                SizedBox(height: 20),
                Text(
                  "Username",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontFamily: "Inter",
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 10),
                CustomTextfield(
                  hinttext: "Enter Your Username",
                  controller: usernameController,
                ),
                ////////////////////--------------------- Email Field ------------------------------------//////////////////
                SizedBox(height: 15),
                Text(
                  "Email",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontFamily: "Inter",
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 10),
                CustomTextfield(
                  hinttext: "Enter Your Email",
                  controller: emailController,
                ),
                SizedBox(height: 15),
                Text(
                  "Phone",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    fontFamily: "Inter",
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 10),
                CustomTextfield(
                  hinttext: "Enter Your Phone Number",
                  controller: phoneController,
                ),
                SizedBox(height: 15),
                Text(
                  "Password",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontFamily: "Inter",
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 10),
                CustomTextfield(
                  hinttext: "Enter Your Password",
                  controller: passwordController,
                  obsecureText: true,
                ),
                SizedBox(height: 15),
                Text(
                  "Confrim Password",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontFamily: "Inter",
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 10),
                CustomTextfield(
                  hinttext: "Enter Your Confrim Password",
                  controller: confirmPasswordController,
                  obsecureText: true,
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(double.maxFinite, 50),
                    backgroundColor: Color(0XFFE36527),
                  ),
                  onPressed: auth.isLoading
                      ? null
                      : () async {
                          final res = await auth.register(
                            name: usernameController.text.trim(),
                            email: emailController.text.trim(),
                            password: passwordController.text.trim(),
                            phone: phoneController.text.trim(),
                          );
                          print(res);
                          if (res['success'] == true) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => LoginScreen()),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Registration Successful!"),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  res['message'] ?? "Registration failed",
                                ),
                              ),
                            );
                          }
                        },
                  child: auth.isLoading
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text(
                          "Register",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
