import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/routes/route_transition.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

AppTheme(){
  return ThemeData(
    colorScheme: const ColorScheme.light().copyWith(
      primary: AppColor.Primary,
    ),
    primaryColor: AppColor.Primary_Lite,
    primaryColorDark: AppColor.Primary,
    primaryColorLight: AppColor.Primary_Lite,
    scaffoldBackgroundColor: AppColor.Background,
    dividerColor: Colors.transparent,
    appBarTheme: AppBarTheme(
      color: AppColor.Primary,
      titleTextStyle: TextStyle(color: AppColor.Primary,fontSize: 18.spMin,fontWeight: Dimension.textBold),
      surfaceTintColor: Colors.transparent
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Colors.white,
    ),
    cardTheme: CardTheme(
      shadowColor: AppColor.Card_Shadow,
      surfaceTintColor: Colors.transparent
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: AppColor.Primary2,
    ),
    iconTheme: IconThemeData(
      color: AppColor.Icon_Color
    ),
    textTheme: TextTheme(
        headlineLarge: TextStyle(
            color: AppColor.Text_Color,
            fontSize: 16.spMin,
            fontWeight: Dimension.textBold),
        headlineMedium: TextStyle(
            color: AppColor.Text_Color,
            fontSize: 14.spMin,
            fontWeight: Dimension.textBold
        ),
        headlineSmall: TextStyle(
            color: AppColor.Text_Color,
            fontSize: 12.spMin,
            fontWeight: Dimension.textBold
        ),
        labelLarge: TextStyle(
            color: AppColor.Text_Color,
            fontSize: 18.spMin,
            fontWeight: Dimension.textBold
        ),
        titleMedium: TextStyle(
            color: AppColor.Text_Color, fontSize: 14.spMin,fontWeight: Dimension.textRegular),
        bodyLarge: TextStyle(
            color: AppColor.Text_Color, fontSize: 14.spMin,fontWeight: Dimension.textRegular,height: 1.3,),
        bodyMedium: TextStyle(
            color: AppColor.Text_Color,
            fontSize: 12.spMin,fontWeight: Dimension.textRegular),),
        pageTransitionsTheme: const PageTransitionsTheme(builders: {
          TargetPlatform.iOS: RouteTransition(),
          TargetPlatform.android: RouteTransition()
        }),
    //fontFamily: AppConstant.font_Poppins
  );
}