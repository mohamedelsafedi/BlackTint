import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_bloc.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_state.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:king_commerce/utils/design_component.dart';

class RequiredLoginView extends StatelessWidget {
  final String message;
  const RequiredLoginView({required this.message, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bloc = BlocProvider.of<Product_detailsBloc>(context);
    return BlocBuilder<Product_detailsBloc,Product_detailsState>(builder: (context,state){
      return Center(
        child: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: appLanguage(context).login,
                style: appTheme(context).textTheme.headlineLarge!.merge(DesignComponent.textUnderline()),
                recognizer: TapGestureRecognizer()
                  ..onTap = ()=> goToPage(Routes.SIGN_IN,arguments: {
                    AppConstant.page : appLanguage().products
                  })
              ),
              TextSpan(
                text: ' $message',
                style: appTheme(context).textTheme.bodyLarge!.copyWith(fontSize: 16.spMin)
              )
            ]
          )
        ),
      );
    });
  }
}
