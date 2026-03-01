import 'package:amazon_clone/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppLogo extends StatelessWidget{
  double? width ;
  double? height;
  BoxFit? fit;
  AppLogo({super.key, this.height, this.width, this.fit}) ;
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return SvgPicture.asset(AssetPaths.mainLogo, height: height, width: width, fit: fit?? BoxFit.none,);
  }
  
}