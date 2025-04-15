import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';


void SuccessMessage({required String message,Function? then}){
  Flushbar(
    messageText: Text(message, style: appTheme().textTheme.bodyLarge!.copyWith(fontWeight: Dimension.textMedium),),
    icon: Icon(Icons.check_circle,color: AppColor.Text_Color,),
    backgroundColor: AppColor.Green,
    duration: const Duration(seconds: 2),
    flushbarPosition: FlushbarPosition.TOP,
  ).show(appContext).then((value) {
    if(then!=null) {
      then();
    }
  });
}
void ErrorMessage({required var message,Function? then}){
  Flushbar(
    messageText: Text(message, style: appTheme().textTheme.bodyLarge!.copyWith(fontWeight: Dimension.textMedium),),
    icon: Icon(Icons.cancel,color: AppColor.Text_Color,),
    backgroundColor: AppColor.Red,
    duration: const Duration(seconds: 2),
    flushbarPosition: FlushbarPosition.TOP,
  ).show(appContext).then((value) {
    if(then!=null) {
      then();
    }
  });
}