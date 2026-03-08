import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:green_mart/core/Styles/text_style.dart';
import 'package:green_mart/core/functions/assets.dart';
import 'package:green_mart/core/functions/colors.dart';
import 'package:green_mart/core/functions/navigator.dart';
import 'package:green_mart/core/widget/input_box.dart';
import 'package:green_mart/core/widget/onbottun.dart';
import 'package:green_mart/featuers/Auth/login_screen.dart';
import 'package:green_mart/featuers/Auth/mobile_number_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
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
                Text('Sign Up', style: AppText.titel),
                SizedBox(height: 8),
                Text(
                  'Enter your credentials to continue',
                  style: AppText.undertitel,
                ),
                SizedBox(height: 38),
                Text('Name', style: AppText.subtitel),
                SizedBox(height: 7),
                InputBox(
                  hint: 'Mahmoud Abdelkader',
                  validator: (value) {
                    if (value?.isEmpty == true) {
                      return 'please enter your name';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 12),
                Text('Email', style: AppText.subtitel),
                SizedBox(height: 7),
                InputBox(
                  hint: 'example@gmail.com',
                  keyboardtype: TextInputType.emailAddress,
                  validator: (value) {
                    if (value?.isEmpty == true) {
                      return 'please enter your email';
                    } else if (!value!.contains('@')) {
                      return 'please enter a falid email';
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
                SizedBox(height: 30),
                OnBottun(
                  titel: 'Sign Up',
                  ontap: () {
                    if (formkey.currentState?.validate() == true) {
                      AppNavigator.push(context, MobileNumberScreen());
                    }
                  },
                ),
                SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account?',
                      style: AppText.befortextbottun,
                    ),
                    TextButton(
                      style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      onPressed: () {
                        AppNavigator.pushReplacement(context, LoginScreen());
                      },
                      child: Text('Login', style: AppText.textbottun),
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
