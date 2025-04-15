import 'package:flutter/material.dart';
import 'package:king_commerce/theme/app_color.dart';

Widget DividerList({required Widget child,bool showDivider=true,Color? color}){
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      child,
      Visibility(visible:showDivider,child: Divider(height: 1,thickness: 1,color: color ?? AppColor.Divider_Color,))
    ],
  );
}