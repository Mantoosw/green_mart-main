// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:green_mart/core/functions/assets.dart';
import 'package:green_mart/core/functions/colors.dart';
import 'package:green_mart/featuers/Cart/mycart_screen.dart';
import 'package:green_mart/featuers/Explore/favorites_screen.dart';
import 'package:green_mart/featuers/Explore/home_screen.dart';
import 'package:green_mart/featuers/profile/account_screen.dart';

class MainAppScreen extends StatefulWidget {
  const MainAppScreen({super.key});

  @override
  State<MainAppScreen> createState() => _MainAppScreenState();
}

class _MainAppScreenState extends State<MainAppScreen> {
  int index = 0;
   List<Widget> screens = [
    HomeScreen(),
    Center(child: Text('Explore Screen')),
    MyCartScreen(),
    FavoritesScreen(),
    AccountScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: appcolors.backcolor,
      body: screens[index],
      bottomNavigationBar: Container(decoration: BoxDecoration(
        
        color: appcolors.backcolor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Color(0xff555E58).withValues(alpha: .1), blurRadius: 10, offset: Offset(0, -5))],
          ),
        padding: EdgeInsets.only(top: 10),
         
        child: BottomNavigationBar(
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          selectedItemColor: appcolors.maincolor,
          unselectedItemColor: appcolors.graycolor,
          selectedLabelStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          unselectedLabelStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
          currentIndex: index,
          onTap: (index){
            setState(() {
              this.index = index;
            });
            // Handle navigation logic here
          },
          items: [
            BottomNavigationBarItem(icon:SvgPicture.asset(Appicons.shop, height: 22, width: 22,), label: 'Shop',
            activeIcon: SvgPicture.asset(Appicons.shop, height: 22, width: 22, color: appcolors.maincolor,)),
            BottomNavigationBarItem(icon:SvgPicture.asset(Appicons.explor, height: 22, width: 22,), label: 'Explore',
            activeIcon: SvgPicture.asset(Appicons.explor, height: 22, width: 22, color: appcolors.maincolor,)),
            BottomNavigationBarItem(icon:SvgPicture.asset(Appicons.cart, height: 22, width: 22,), label: 'Cart',
            activeIcon: SvgPicture.asset(Appicons.cart, height: 22, width: 22, color: appcolors.maincolor,)),
            BottomNavigationBarItem(icon:SvgPicture.asset(Appicons.heart, height: 22, width: 22,), label: 'Favourite',
            activeIcon: SvgPicture.asset(Appicons.heart, height: 22, width: 22, color: appcolors.maincolor,)),
            BottomNavigationBarItem(icon:SvgPicture.asset(Appicons.acount, height: 22, width: 22,), label: 'Account', 
            activeIcon: SvgPicture.asset(Appicons.acount, height: 22, width: 22, color: appcolors.maincolor,)),   
          ],
        ),
      ),
    );
  }
}