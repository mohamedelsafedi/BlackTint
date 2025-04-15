import 'package:avatars/avatars.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/config/dependency.dart';
import 'package:king_commerce/data/auth.dart';
import 'package:king_commerce/theme/app_color.dart';


Widget ImagePlaceHolder({double? height,double? width,BoxFit? fit}){
  return Container(
    color: AppColor.White,
    child: Image.asset(Assets.empty,fit: fit ?? BoxFit.cover,height: height,width: width,),
  );
}
Widget UserImagePlaceHolder({required double height,BoxFit? fit,double? width}){
  Auth? user;
  try{
    user = instance.get<Auth>();
  }catch(e){}
  return Container(
    color: Colors.transparent,
    child: user!=null ? Avatar(
      name: '${user.data!.user!.fullName}',
      placeholderColors: [
        AppColor.Primary.withOpacity(0.85)
      ],
      shape: AvatarShape.circle(height/2.5),
    ) :  SvgPicture.asset(Assets.user,height: height,width: width??height,fit: fit ?? BoxFit.none,),
  );
}