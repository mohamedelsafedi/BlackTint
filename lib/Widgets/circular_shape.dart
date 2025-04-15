import 'package:flutter/material.dart';
import 'package:king_commerce/theme/app_color.dart';


Widget CircularShape({required double size,Color? color,Widget? child}) {
  return Container(
    height: size,
    width: size,
    alignment: Alignment.center,
    decoration: BoxDecoration(
        color: color ?? AppColor.Grey.withOpacity(0.5),
        shape: BoxShape.circle
    ),
    child: child,
  );
}