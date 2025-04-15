import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/theme/app_color.dart';

Decoration CardShadow({double? borderRadius}){
  return BoxDecoration(
    color: AppColor.White,
    borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
    boxShadow: [
      BoxShadow(
        color: AppColor.Shadow_Color,
        blurRadius: 10.r,
        offset: const Offset(0.0,1),
      ),
    ],
  );
}