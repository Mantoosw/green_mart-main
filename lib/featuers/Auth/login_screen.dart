import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:green_mart/core/Styles/text_style.dart';
import 'package:green_mart/core/functions/assets.dart';
import 'package:green_mart/core/functions/colors.dart';
import 'package:green_mart/core/functions/navigator.dart';
import 'package:green_mart/core/widget/input_box.dart';
import 'package:green_mart/core/widget/onbottun.dart';
import 'package:green_mart/featuers/Auth/sign_up_screen.dart';
import 'package:green_mart/featuers/main/main_app_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var formkey = GlobalKey<FormState>();
  bool? acteivscure = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appcolors.backcolor,
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: SingleChildScrollView(
          child: Form(
            key: formkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 60),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(Appicons.carrot, width: 45, height: 50),
                  ],
                ),
                SizedBox(height: 20),
                Text('Login', style: AppText.titel),
                SizedBox(height: 8),
                Text(
                  'Enter your email and password',
                  style: AppText.undertitel,
                ),
                SizedBox(height: 38),
                Text('Email', style: AppText.subtitel),
                SizedBox(height: 7),
                InputBox(
                  hint: 'example@gmail.com',
                  keyboardtype: TextInputType.emailAddress,
                  validator: (value) {
                    if (value?.isEmpty == true) {
                      return 'please enter your email';
                    } else if (!value!.contains('@')) {
                      return 'please enter a valid email';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 12),
                Text('Password', style: AppText.subtitel),
                SizedBox(height: 7),
                InputBox(
                  hint: '***********',
                  validator: (value) {
                    if (value?.isEmpty == true) {
                      return 'please enter your password';
                    }
                    return null;
                  },
                  scure: acteivscure,
                  action: IconButton(
                    onPressed: () {
                      setState(() {
                        acteivscure = !acteivscure!;
                      });
                    },
                    icon: Icon(Icons.visibility),
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Forgot Password?',
                        style: AppText.textbottun,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40),
                OnBottun(
                  titel: 'Log in',
                  ontap: () {
                    if (formkey.currentState?.validate() == true) {}
                    AppNavigator.pushReplacement(context, MainAppScreen());
                  },
                ),
                SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Dont have an account?',
                      style: AppText.befortextbottun,
                    ),
                    TextButton(
                      style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      onPressed: () {
                        AppNavigator.pushReplacement(context, SignUpScreen());
                      },
                      child: Text('Singup', style: AppText.textbottun),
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
