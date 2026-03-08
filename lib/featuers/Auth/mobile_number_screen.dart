import 'package:flutter/material.dart';
import 'package:green_mart/core/Styles/text_style.dart';
import 'package:green_mart/core/functions/colors.dart';
import 'package:green_mart/core/functions/navigator.dart';
import 'package:green_mart/core/widget/input_box.dart';
import 'package:green_mart/core/widget/onbottun.dart';
import 'package:green_mart/featuers/Auth/verification_screen.dart';

class MobileNumberScreen extends StatefulWidget {
  const MobileNumberScreen({super.key});

  @override
  State<MobileNumberScreen> createState() => _MobileNumberScreenState();
}

class _MobileNumberScreenState extends State<MobileNumberScreen> {
  var formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: appcolors.backcolor),
      backgroundColor: appcolors.backcolor,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Form(
            key: formkey,
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 100),
                Text(
                  'Enter your mobile number',
                  style: TextStyle(
                    color: appcolors.darkgraycolor,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 7),
                Text(
                  'We need to verify you. We will send you a one\ntime verification code.',
                  style: AppText.undertitel,
                ),
                SizedBox(height: 42),
                InputBox(
                  hint: '01xxxxxxxxx',
                  keyboardtype: TextInputType.phone,
                  validator: (value) {
                    if (value?.length != 11) {
                      return 'please enter a valid mobile number';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 45),
                OnBottun(
                  titel: 'Next',
                  ontap: () {
                    if (formkey.currentState?.validate() == true) {
                      AppNavigator.push(context, VerificationScreen());
                    }
                  },
                ),
                SizedBox(height: 24),
                Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      // textAlign: TextAlign.center,
                      'Resend confirmation code (1:23)',
                      style: TextStyle(
                        color: appcolors.darkcolor,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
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
