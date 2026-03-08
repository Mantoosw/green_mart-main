import 'package:flutter/material.dart';
import 'package:green_mart/core/Styles/text_style.dart';
import 'package:green_mart/core/functions/colors.dart';

class OnBottun extends StatelessWidget {
  const OnBottun({super.key, required this.titel, required this.ontap, this.cartprice});
  final String titel;
  final List<double>? cartprice;
  final Function() ontap;
  @override
  Widget build(BuildContext context) {
  num totalprice = 0;
   if (cartprice != null) {
    for (var price in cartprice!) {
      totalprice += price;
    }}
    return InkWell(
      onTap: ontap,
      child: Container(
        // margin: EdgeInsets.symmetric(horizontal: 20),
        height: 55,
        decoration: BoxDecoration(
          color: appcolors.maincolor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(titel, style: AppText.bottun),
            Text(cartprice != null ? '  \$$totalprice' : '', style: AppText.bottun),
          ],
        ),
      ),
    );
  }
}