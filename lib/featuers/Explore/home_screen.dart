import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:green_mart/core/functions/assets.dart';
import 'package:green_mart/core/functions/colors.dart';
import 'package:green_mart/core/functions/navigator.dart';
import 'package:green_mart/core/widget/best_selling.dart';
import 'package:green_mart/core/widget/exclusive_offer.dart';
import 'package:green_mart/core/widget/input_box.dart';
import 'package:green_mart/featuers/Explore/search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: appcolors.backcolor,
        title: Padding(
          padding: const EdgeInsets.only(top: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(Appicons.carrotG, height: 42, width: 36),
              SizedBox(width: 10),
              SvgPicture.asset(Appicons.logoG, height: 27),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(20),
              child: InputBox(
                hint: '  Search for products',
                prefix: Icon(Icons.search),
                enable: false,
                ontap: () {
                  setState(() {
                    AppNavigator.push(context, SearchScreen());
                  });
                },
              ),
            ),

            SizedBox(height: 15),
            exclusive_offer(),
            SizedBox(height: 15),
            BestSelling(),
          ],
        ),
      ),
    );
  }
}
