import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

Widget AppBackground({required Widget child,bool visibleWarning = true}){
  return Container(
    /*decoration: BoxDecoration(
      image: DecorationImage(
        opacity: 0.5,
        image: AssetImage(Assets.background1),
        fit: BoxFit.cover,
      ),
    ),*/
    child: Column(
      children: [
        Expanded(child: child),
      ],
    ),
  );
}