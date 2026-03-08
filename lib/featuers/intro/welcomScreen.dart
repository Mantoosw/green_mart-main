import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:green_mart/core/Styles/text_style.dart';
import 'package:green_mart/core/functions/assets.dart';
import 'package:green_mart/core/functions/colors.dart';
import 'package:green_mart/core/functions/navigator.dart';
import 'package:green_mart/core/widget/onbottun.dart';
import 'package:green_mart/featuers/main/main_app_screen.dart';

class Welcomscreen extends StatelessWidget {
  const Welcomscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        //image
        children: [
          Image.asset(
            AppImage.welcome,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.fill,
          ),

          //text>> center
          Welcom_backage(context),
        ],
      ),
    );
  }

  Center Welcom_backage(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            //image
            SvgPicture.asset(Appicons.carrotW),
            SizedBox(height: 15),
            Text(
              "Welcome\n to our store",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: appcolors.backcolor,
                fontSize: 40,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "Ger your groceries in as fast as one hour",
              style: AppText.undertitel,
            ),
            SizedBox(height: 35),
            OnBottun(
              titel: 'Get Started',
              ontap: () {
                AppNavigator.pushReplacement(context, MainAppScreen());
                // AppNavigator.pushReplacement(context, LoginScreen());
              },
            ),
            SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}
