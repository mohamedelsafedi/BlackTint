import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/Widgets/default_dialog.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/theme/app_color.dart';

Future MessageDialog({required String title,required String message,String? buttonName,VoidCallback? onTap,Color? buttonColor}) async {
  return await showDialog(
    context:appContext,
    builder:(context){
     return DefaultDialog(
       title: title,
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [
           Text(message,style: appTheme().textTheme.bodyLarge,),
           Container(
             margin: EdgeInsets.only(bottom: 10.r,top: 20.r),
             child: Row(
               mainAxisAlignment: MainAxisAlignment.end,
               crossAxisAlignment: CrossAxisAlignment.center,
               children: [
                 DefaultButton(
                     onTap: onTap ?? (){
                       backPage();
                     },
                     backgroundColor:buttonColor??AppColor.Primary,
                     padding: EdgeInsets.all(16.r).copyWith(top: 12.r,bottom: 12.r),
                     child: Container(
                         constraints: BoxConstraints(
                             minWidth: 0.2.sw
                         ),
                         alignment: Alignment.center,
                         child: Text(buttonName ?? appLanguage().ok,style: appTheme().textTheme.headlineLarge!.copyWith(color: AppColor.White),)
                     )
                 ),
               ],
             ),
           ),
           10.verticalSpace
         ],
       ),
     );
    }
  );
}