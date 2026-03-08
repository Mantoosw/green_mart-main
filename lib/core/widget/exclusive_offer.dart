import 'package:flutter/material.dart';
import 'package:green_mart/core/Styles/text_style.dart';
import 'package:green_mart/core/functions/assets.dart';
import 'package:green_mart/core/functions/colors.dart';

class exclusive_offer extends StatelessWidget {
  const exclusive_offer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20  ),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            Text('Exclusive Offer',style: AppText.titel,),
            TextButton(onPressed: (){}, child: Text('See all',style: AppText.textbottun,))
          ],),
        ),
        SizedBox(height: 10,),
        SizedBox(
          height: 255,
          
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 20),
            itemBuilder: (context, index) { 
            return SingleChildScrollView(
              child: Container(
                width: 150,
                height: 250,
                decoration: BoxDecoration(
                  border: Border.all(color: appcolors.inputbox,width: 1),
                  color: appcolors.backcolor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Color(0xff555E58).withValues(alpha: .1), blurRadius: 5, offset: Offset(0, 2))],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, 
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(AppImage.apple,),
                    SizedBox(height: 20,),
                    Text('Red Apple', style: AppText.titelitem,),
                    SizedBox(height: 8,),
                    Text('1Kg', style: AppText.undertitel,),
                    SizedBox(height: 18,),
                    Row(
                      children: [
                        Text('\$4.99', style: AppText.titelitem,),
                        Spacer(),
                        SizedBox(height: 38, width: 38,
                          child: FloatingActionButton.small(onPressed: (){},
                          backgroundColor: appcolors.maincolor,
                          child: Icon(Icons.add, size: 18,color: appcolors.backcolor,),),
                        )
                      ],
                    ),
                  ],),
                ),
            ),
            );
            
            },
            separatorBuilder: ( context,  index) { return SizedBox(width: 10); },
            itemCount: 5,),
        ),
      ],
    );
  }
}