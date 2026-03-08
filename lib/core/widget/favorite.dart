import 'package:flutter/material.dart';
import 'package:green_mart/core/Styles/text_style.dart';
import 'package:green_mart/core/functions/assets.dart';
import 'package:green_mart/core/functions/colors.dart';

class Favorite extends StatefulWidget {
   Favorite({super.key});

  @override
  State<Favorite> createState() => _FavoriteState();
}

class _FavoriteState extends State<Favorite> {
  List<String> favlist = [
    AppImage.spritcan,
    AppImage.dietcoke,
    AppImage.cocaColaCan,
    AppImage.appleJuice,
    AppImage.pepsican,
  ];

  List<String> favname = [
    'Sprite Can',
    'Diet Coke',
    'Coca Cola Can',
    'Apple Juice',
    'Pepsi Can',
  ];

  List<String> favweight = [
    '330ml',
    '330ml',
    '330ml',
    '2L',
    '330ml',
  ];

  List<String> favprice = [
    '\$1.50',
    '\$1.99',
    '\$15.50',
    '\$4.99',
    '\$4.99',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 700,
      child: ListView.separated(
        itemBuilder: (context, index) {
         return SizedBox(height: 80,
           child: Column(mainAxisAlignment: MainAxisAlignment.center,
             children: [  
               Row(
                 children: [
                   Image.asset( favlist[index], width: 25, height: 50,),
                    SizedBox(width: 20,),
                    Column(crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(favname[index], style:AppText.subtitelBlack),
                        SizedBox(width: 6,),
                        Text(favweight[index], style:AppText.weight),
                      ],
                    ),
                    Spacer(),
                    Text(favprice[index], style:AppText.subtitelBlack),
                    IconButton(onPressed: (){}, icon: Icon(Icons.favorite,color: appcolors.darkcolor,))
                 ],
               ),
             ],
           ),
         );
         
        },
        separatorBuilder: (context, index) {
          return Divider(height: 2, color: appcolors.inputbox);
        },
        itemCount: 5,
      ),
    );
  }
}
