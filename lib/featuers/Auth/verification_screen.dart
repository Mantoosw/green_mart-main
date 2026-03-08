import 'package:flutter/material.dart';
import 'package:green_mart/core/Styles/text_style.dart';
import 'package:green_mart/core/functions/colors.dart';
import 'package:green_mart/core/functions/navigator.dart';
import 'package:green_mart/core/widget/onbottun.dart';
import 'package:green_mart/featuers/Auth/login_screen.dart';
import 'package:green_mart/featuers/Auth/mobile_number_screen.dart';
import 'package:pinput/pinput.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appcolors.backcolor,
      appBar: AppBar(backgroundColor: appcolors.backcolor),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Form(
            // key: formkey,
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 100),
                Text(
                  'Enter your verification code',
                  style: TextStyle(
                    color: appcolors.darkgraycolor,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 7),
                Text(
                  'We have sent SMS to: 01XXXXXXXXXX',
                  style: AppText.undertitel,
                ),
                SizedBox(height: 28),
                verify_code(),
                SizedBox(height: 31),
                Row(
                  children: [
                    TextButton(
                      style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      onPressed: () {},
                      child: Text(
                        'Resend OTP',
                        style: TextStyle(
                          color: appcolors.orange,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    Spacer(),
                    TextButton(
                      style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      child: Text(
                        'Change Phone Number',
                        style: AppText.undertitel,
                      ),
                      onPressed: () {
                        AppNavigator.pushReplacement(context, MobileNumberScreen());
                      },
                    ),
                  ],
                ),
                SizedBox(height: 27),
                OnBottun(
                  titel: 'Confirm',
                  ontap: () {
                    // if (formkey.currentState?.validate() == true) {
                    AppNavigator.pushReplacement(context, LoginScreen());
                    // }
                  },
                ),
                SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Pinput verify_code() {
    return Pinput(
      length: 5,
      keyboardType: TextInputType.number,
      focusedPinTheme: PinTheme(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: appcolors.inputbox,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: appcolors.darkcolor),
        ),
      ),
      defaultPinTheme: PinTheme(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: appcolors.inputbox,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
