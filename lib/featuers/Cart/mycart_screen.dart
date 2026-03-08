import 'package:flutter/material.dart';
import 'package:green_mart/core/Styles/text_style.dart';
import 'package:green_mart/core/functions/assets.dart';
import 'package:green_mart/core/functions/colors.dart';
import 'package:green_mart/core/widget/onbottun.dart';

class MyCartScreen extends StatefulWidget {
  MyCartScreen({super.key});

  @override
  State<MyCartScreen> createState() => _MyCartScreenState();
}

class _MyCartScreenState extends State<MyCartScreen> {
  List<String> cartlist = [
    AppImage.pepper,
    AppImage.eggsRed,
    AppImage.bananas,
    AppImage.ginger,
  ];

  List<String> cartname = [
    'Bell Pepper Red',
    'Egg Chicken Red',
    'Organic Bananas',
    'Ginger',
  ];

  List<String> cartweight = [
    '1Kg, Price',
    '4pcs, Price',
    '1Kg, Price',
    '250gm, Price',
  ];

  List<double> cartprice = [4.99, 1.99, 3.00, 2.99];
  List<int> number = [1, 1, 1, 1];
  List<double> totalprice = [0.0, 0.0, 0.0, 0.0];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('My Cart', style: AppText.appbartitel))),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(
                height: 700,
                width: double.infinity,
                child: ListView.separated(
                  itemBuilder: (context, index) {
                    return SizedBox(
                      height: 120,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                height: 90,
                                width: 50,
                                child: Image.asset(
                                  cartlist[index],
                                  width: 25,
                                  height: 50,
                                ),
                              ),
                              SizedBox(width: 20),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        cartname[index],
                                        style: AppText.subtitelBlack,
                                      ),
                                      // Spacer(),
                                      IconButton(
                                        onPressed: () {},
                                        icon: Icon(
                                          Icons.cancel_outlined,
                                          color: Color(0xffB3B3B3),
                                          size: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    cartweight[index],
                                    style: AppText.weight,
                                  ),
                                  SizedBox(height: 10),
                                  Row(
                                    children: [
                                      castum_icon(
                                        icon: Icons.remove,
                                        color: Color(0xffB3B3B3),
                                        ontap: () {
                                          setState(() {
                                            number[index] > 1 ? number[index]-- : number[index] = 1;
                                          });
                                        },
                                      ),
                                      SizedBox(width: 10),
                                      Text('${number[index]}', style: AppText.subtitelBlack),
                                      SizedBox(width: 10),
                                      castum_icon(
                                        icon: Icons.add,
                                        color: appcolors.maincolor,
                                        ontap: () {
                                          setState(() {
                                            number[index]++;
                                          });
                                        },
                                      ),
                                      SizedBox(width: 70),
                                      Text(
                                         
                                        '\$${(cartprice[index] * number[index]).toStringAsFixed(2)}',

                                        style: AppText.subtitelBlack,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return Divider(height: 1);
                  },
                  itemCount: 4,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: OnBottun(
        titel: 'Go to Checkout',
        ontap: () {},
        cartprice: cartprice,
      ),
    );
  }
}

class castum_icon extends StatelessWidget {
  const castum_icon({
    super.key,
    required this.icon,
    required this.ontap,
    required this.color,
  });
  final IconData icon;
  final Function() ontap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        height: 42,
        width: 42,
        decoration: BoxDecoration(
          color: appcolors.backcolor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Color(0xffE2E2E2)),
        ),
        child: Icon(icon, color: color),
      ),
    );
  }
}
