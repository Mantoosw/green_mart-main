import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CoustmSvg extends StatefulWidget {
  const CoustmSvg({super.key});

  @override
  State<CoustmSvg> createState() => _CoustmSvgState();
}

class _CoustmSvgState extends State<CoustmSvg> {
  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset('Assets/Icons/welcom.svg',colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn) ,);
  }
}