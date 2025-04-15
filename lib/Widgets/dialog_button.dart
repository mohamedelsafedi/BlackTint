import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/theme/app_color.dart';

Widget DialogButton({String? negativeButton,String? positiveButton,required Function(bool) onTap,Color? positiveButtonColor,Color? positiveButtonTextColor,bool isLoading = false}){
  return Container(
      margin: EdgeInsets.only(bottom: 16.r),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          TextButton(
              onPressed: ()=>onTap(false),
              child: Text(negativeButton ?? appLanguage().cancel,style: appTheme().textTheme.headlineLarge!.copyWith(color: AppColor.Grey),)
          ),
          16.horizontalSpace,
          DefaultButton(
              isLoading: isLoading,
              onTap: ()=>onTap(true),
              backgroundColor: positiveButtonColor ?? AppColor.Primary,
              padding: EdgeInsets.symmetric(vertical:10.r,horizontal: 12.r),
              borderRadius: 5.r,
              child: Container(
                  constraints: BoxConstraints(
                    minWidth: 0.2.sw
                  ),
                  alignment: Alignment.center,
                  child: Text(positiveButton ?? appLanguage().ok,style: appTheme().textTheme.headlineLarge!.copyWith(color: positiveButtonTextColor ?? AppColor.White),)
              )
          ),
        ],
      )
  );
}