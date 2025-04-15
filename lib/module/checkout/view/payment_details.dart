import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/Widgets/default_textfield.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/checkout/bloc/checkout_bloc.dart';
import 'package:king_commerce/module/checkout/bloc/checkout_state.dart';
import 'package:king_commerce/theme/app_color.dart';

import '../bloc/checkout_event.dart';

class PaymentDetails extends StatelessWidget {
  CheckoutBloc? bloc;
  
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckoutBloc, CheckoutState>(
      builder: (context, state) {
        bloc ??= BlocProvider.of<CheckoutBloc>(context);
        return Form(
          key: bloc!.formKeys[2],
          child: ListView(
            shrinkWrap: true,
            padding: EdgeInsets.symmetric(horizontal: 16.r),
            children: [
              InkWell(
                onTap: ()=> bloc!.add(ChangeHaveCouponEvent()),
                child: Container(
                  margin: EdgeInsets.all(16.r),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(Assets.tag,color: AppColor.Text_Color,height: 24.r,width: 24.r,),
                      5.horizontalSpace,
                      Text(appLanguage().have_promotion_code,style: appTheme(context).textTheme.bodyLarge!.copyWith(decoration: TextDecoration.underline),),
                    ],
                  ),
                ),
              ),
              16.verticalSpace,
              Visibility(
                visible: state.haveCouponCode,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          child: DefaultTextField(
                            controller: bloc!.couponCode,
                            label: appLanguage().coupon_code,
                          ),
                        ),
                        10.horizontalSpace,
                        DefaultButton(
                          isLoading: state.couponLoading,
                          onTap: ()=> bloc!.add(CheckCouponEvent()),
                          progressbarSize: 20.spMin,
                          padding: EdgeInsets.symmetric(vertical: 14.r,horizontal: 20.r),
                          child: Text(appLanguage().apply,style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                            fontSize: 18.spMin,
                            color: AppColor.White
                          ),),
                        ),
                      ],
                    ),
                    5.verticalSpace,
                    state.couponMessage!=null ? Text(state.couponMessage?.message ?? '',style: appTheme(context).textTheme.bodyLarge!.copyWith(color: state.couponMessage!.status! ? AppColor.Green : AppColor.Red),) : Container()
                  ],
                ),
              ),
              16.verticalSpace,
              Text(appLanguage().price_details,style: appTheme(context).textTheme.headlineMedium,),
              16.verticalSpace,
              singleRow(appLanguage().total_mrp, bloc!.getTotalPrice().price),
              8.verticalSpace,
              singleRow(appLanguage().tax, '${state.state!.tax} %'),
              8.verticalSpace,
              singleRow(appLanguage().shipping_cost, bloc!.getShippingCost().toStringAsFixed(1).price),
              8.verticalSpace,
              singleRow(appLanguage().packaging_cost, bloc!.getPackagingCost().toStringAsFixed(1).price),
              8.verticalSpace,
              Divider(thickness: 1,height: 10.r,color: AppColor.Divider_Color,),
              singleRow(appLanguage().total, bloc!.getFinalPrice().price),
              16.verticalSpace,
              DefaultTextField(
                controller: bloc!.orderNote,
                label: appLanguage().order_note,
                maxLine: 4,
                enableValidation: false
              ),
            ],
          ),
        );
      },
    );
  }

  Widget singleRow(String title,String message){
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: Text(title,style: appTheme().textTheme.bodyLarge,)),
        Expanded(child: Text(message,style: appTheme().textTheme.bodyLarge,textAlign: TextAlign.end,)),
      ],
    );
  }
}
