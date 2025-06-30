import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/checkout/view/order_info.dart';
import 'package:king_commerce/module/checkout/view/order_step.dart';
import 'package:king_commerce/module/checkout/view/payment_details.dart';
import 'package:king_commerce/module/checkout/view/products.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../../../app_helper/enums.dart';
import '../bloc/checkout_bloc.dart';
import '../bloc/checkout_event.dart';
import '../bloc/checkout_state.dart';

class CheckoutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => CheckoutBloc()..add(InitEvent(context)),
      child: BlocBuilder<CheckoutBloc,CheckoutState>(builder: (context,state) => _buildPage(context,state)),
    );
  }

  Widget _buildPage(BuildContext context, CheckoutState state) {
    final bloc = BlocProvider.of<CheckoutBloc>(context);
    return Scaffold(
      appBar: DefaultAppbar(
        title: appLanguage(context).checkout,
        onBack: bloc.back
      ),
      body: WillPopScope(
        onWillPop: bloc.back,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 56.h,
              alignment: Alignment.center,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children:bloc.tabs.asMap().map((index,e) => MapEntry(
                    index,
                    SizedBox(
                      height: 40.h,
                      width: 0.32.sw,
                      child: OrderStep(
                        image: e.image,
                        title: e.title,
                        isSelected: e.isSelected,
                        index: "${index+1}",
                      ),
                    )
                )).values.toList(),
              ),
            ),
            Expanded(
              child: PageView(
                controller: bloc.pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  OrderInfo(),
                  Products(),
                  PaymentDetails(),
                ],
              )
            ),
            Container(
              height: 60.h+Dimension.paddingBottom,
              padding: EdgeInsets.symmetric(horizontal: 16.r,vertical: 10.r).copyWith(
                bottom: Dimension.paddingBottom+10.r
              ),
              decoration: BoxDecoration(
                color: AppColor.White,
                boxShadow: [
                 BoxShadow(
                    blurRadius: 5.0,
                    offset: const Offset(2.0, 0),
                    color: AppColor.Shadow_Color,
                  ),
                ]
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children:[
                  Visibility(
                    visible: state.currentPage>0 && !state.placeOrderLoading,
                    child: DefaultButton(
                      isLoading: false,
                      onTap: ()=>bloc.add(ChangeTabEvent(-1)),
                      backgroundColor: AppColor.Primary,
                      padding: EdgeInsets.zero,
                      child: Container(
                        width: 0.3.sw,
                        alignment: Alignment.center,
                        child: Text(appLanguage().previous,style: appTheme(context).textTheme.headlineLarge!.copyWith(color: AppColor.White),),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(),
                  ),
                  DefaultButton(
                    isLoading: state.placeOrderLoading,
                    onTap: (){
                      log("NNOOOOOOOOO");
                      if(state.currentPage == 0){
                        log("Countries:  ${state.countries?.status}");
                       
                        if(state.countries != null) 
                        {
                           log("HHHHHH");
                          bloc.add(ChangeTabEvent(1));
                        }
                      } else {
                        // log("HHHHHH");
                        bloc.add(ChangeTabEvent(1));
                      }
                    },
                    padding: EdgeInsets.symmetric(vertical: 10.r,horizontal: 16.r),
                    progressbarSize: 16.r,
                    child: Container(
                      width: 0.3.sw,
                      alignment: Alignment.center,
                      child: Text(state.currentPage<2 ? appLanguage().next : appLanguage().confirm ,style: appTheme(context).textTheme.headlineLarge!.copyWith(color: AppColor.White),),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

