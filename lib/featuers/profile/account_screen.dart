import 'package:flutter/material.dart';
import 'package:green_mart/core/Styles/text_style.dart';
import 'package:green_mart/core/functions/colors.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appcolors.backcolor,
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 17),
              Row(
                children: [
                  CircleAvatar(),
                  Column(children: [Text('User Name'), Text('User Email')]),
                ],
              ),
              SizedBox(height: 30),
              CustmListTile(title: 'Orders', leadingIcon: Icons.shopping_bag_outlined),
              Divider(height: 1,),
              CustmListTile(title: 'My Details', leadingIcon: Icons.person_outline),
              Divider(height: 1,),
              CustmListTile(title: 'Delivery Address', leadingIcon: Icons.location_on_outlined),
              Divider(height: 1,),
              CustmListTile(title: 'Payment Methods', leadingIcon: Icons.payment_outlined),
              Divider(height: 1,),
              CustmListTile(title: 'Promo Code', leadingIcon: Icons.local_offer_outlined),
              Divider(height: 1,),
              CustmListTile(title: 'Notifications', leadingIcon: Icons.notifications_outlined),
              Divider(height: 1,),
              CustmListTile(title: 'Help', leadingIcon: Icons.help_outline),
              Divider(height: 1,),
              CustmListTile(title: 'About', leadingIcon: Icons.info_outline),
              SizedBox(height: 45),
              InkWell(
               onTap:(){},
               
               hoverColor: Colors.transparent,
               highlightColor: Colors.transparent,
               splashColor: Colors.transparent,
              
                // ontap,
               child: Container(
                // margin: EdgeInsets.symmetric(horizontal: 20),
               height: 55,
               decoration: BoxDecoration(
                color: appcolors.inputbox,
                borderRadius: BorderRadius.circular(20),
              ),
               child: Center(child:
                Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout,color: appcolors.maincolor,),
                     SizedBox(width: 10),
                    Text('Logout', style: TextStyle(color: appcolors.maincolor,fontSize: 16,fontWeight: FontWeight.w600)),
                  ],
                )),
              ),
                ),
          
            ],
          ),
        ),
      ),
    );
  }
}

class CustmListTile extends StatelessWidget {
  const CustmListTile({super.key, required this.title, this.leadingIcon});
  final String title;
  final IconData? leadingIcon;
  @override
  Widget build(BuildContext context) => ListTile(
    title: Text(title,style: AppText.subtitelBlack,),
    leading: Icon(leadingIcon,color: appcolors.darkgraycolor,),
    trailing: 
    // IconButton(child: 
    Icon(Icons.arrow_forward_ios,size: 18,color: appcolors.darkgraycolor,)
    // ),
    
  );
  
}
