import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/circular_progress.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/Widgets/list_animation.dart';
import 'package:king_commerce/Widgets/network_image.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/app_helper/helper.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/order_details/data/order_details.dart';
import 'package:king_commerce/module/order_details/view/timeline_view.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:king_commerce/utils/design_component.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../bloc/order_details_bloc.dart';
import '../bloc/order_details_event.dart';
import '../bloc/order_details_state.dart';

class OrderDetailsPage extends StatelessWidget {
  OrderDetailsBloc? bloc;
  
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => OrderDetailsBloc()..add(InitEvent(context)),
      child: BlocBuilder<OrderDetailsBloc,OrderDetailsState>(builder: (context,state) => _buildPage(context,state)),
    );
  }

  Widget _buildPage(BuildContext context, OrderDetailsState state) {
    bloc ??= BlocProvider.of<OrderDetailsBloc>(context);

    return Scaffold(
      appBar: DefaultAppbar(title: appLanguage().order_details),
      body: state.orderDetails != null ? mainView(context,state) : CircularProgress(height: 1.sh),
    );
  }

  Widget mainView(BuildContext context, OrderDetailsState state) {
    return Stack(
      children: [
        Positioned.fill(
          child: ListView(
            shrinkWrap: true,
            padding: EdgeInsets.only(top: 120.r),
            children: [
              10.verticalSpace,
              Container(
                color: AppColor.White,
                padding: EdgeInsets.all(10.r),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: RichText(
                          text: TextSpan(
                              style: appTheme(context).textTheme.bodyLarge!.copyWith(fontSize: 20.spMin,height: 1.5),
                              text: appLanguage(context).invoice.toUpperCase(),
                              children: [
                                TextSpan(
                                  text: '\n#${state.orderDetails!.data!.number!.toUpperCase()}',
                                  recognizer: TapGestureRecognizer()..onTap=(){
                                    Helper.copyText(state.orderDetails!.data!.number!);
                                  },
                                  style: appTheme(context).textTheme.bodyLarge!.copyWith(color: AppColor.Primary,fontSize: 16.spMin),
                                )
                              ]
                          )
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(Helper.getFormatDate('dd MMM,yyyy',state.orderDetails!.data!.createdAt!),style: appTheme(context).textTheme.bodyLarge,textAlign: TextAlign.end,),
                    )
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 10.r),
                color: AppColor.White,
                child: ListView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(10.r).copyWith(bottom: 0),
                      child: Text(appLanguage(context).product,style: appTheme(context).textTheme.bodyLarge!.copyWith(fontSize: 20.spMin),),
                    ),
                    ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.symmetric(horizontal:10.r),
                        itemCount: state.orderDetails!.data!.orderedProducts!.length,
                        itemBuilder: (context,index){
                          return ListAnimation(child: productList(state.orderDetails!.data!.orderedProducts![index], index), index: index);
                        }
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 10.r),
                color: AppColor.White,
                child: ListView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 10.r),
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.r),
                      child: Text(appLanguage(context).order_summary,style: appTheme(context).textTheme.bodyLarge!.copyWith(fontSize: 20.spMin),),
                    ),
                    singleRow(appLanguage(context).sub_total, state.orderDetails!.data!.total),
                    singleRow(appLanguage(context).paid_amount, state.orderDetails!.data!.paidAmount),
                    singleRow(appLanguage(context).shipping_cost, state.orderDetails!.data!.shippingCost),
                    singleRow(appLanguage(context).packaging_cost, state.orderDetails!.data!.packingCost),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 10.r),
                color: AppColor.White,
                child: ListView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 10.r),
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.r),
                      child: Row(
                        children: [
                          Expanded(child: Text(appLanguage(context).payment_status,style: appTheme(context).textTheme.bodyLarge!.copyWith(fontSize: 20.spMin),)),
                          Container(
                            decoration: BoxDecoration(
                              color:state.orderDetails!.data!.paymentStatus==AppConstant.Completed ? AppColor.Green : AppColor.Red,
                              borderRadius: BorderRadius.circular(5)
                            ),
                            padding: EdgeInsets.symmetric(horizontal:10.r,vertical: 5.r),
                            child: Text(state.orderDetails!.data!.paymentStatus==AppConstant.Completed ? appLanguage(context).paid : appLanguage(context).unpaid,style: appTheme(context).textTheme.bodyLarge!.copyWith(color: AppColor.White),),
                          ),
                        ],
                      ),
                    ),
                    if(state.orderDetails!.data!.paymentMethod!=null && state.orderDetails!.data!.paymentStatus==AppConstant.Completed)
                      Column(
                        children: [
                          singleRow(appLanguage(context).payment_method, state.orderDetails!.data!.paymentMethod),
                          if(state.orderDetails!.data!.transactionId != null)
                            singleRow(appLanguage(context).transaction_id, state.orderDetails!.data!.transactionId,valueFlex: 2),
                        ],
                      ),
                    if(state.orderDetails!.data!.paymentStatus!=AppConstant.Completed && ((state.orderDetails!.data!.paymentMethod ?? '').toLowerCase()) != 'cash on delivery')
                      InkWell(
                        onTap: ()async{
                          var response = await goToPage(Routes.PAYMENT_PAGE, arguments: {
                            AppConstant.url:state.orderDetails!.data!.paymentUrl,
                          });
                          if(response!=null && response==true) {
                            bloc!.add(InitEvent(context));
                          }
                        },
                        child: Container(
                          margin: EdgeInsets.only(bottom: 10.r),
                          padding: EdgeInsets.all(10.r).copyWith(left: 20.r,right: 20.r),
                          decoration: BoxDecoration(
                              color: AppColor.Primary,
                              borderRadius: BorderRadius.circular(5.r)
                          ),
                          child: Text(appLanguage(context).pay_now,style: appTheme(context).textTheme.bodyLarge!.copyWith(color: AppColor.White),textAlign: TextAlign.center,),
                        ),
                      ),
                    if(((state.orderDetails!.data!.paymentMethod ?? '').toLowerCase()) == 'cash on delivery')
                      singleRow(appLanguage(context).payment_method, state.orderDetails!.data!.paymentMethod),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 10.r),
                color: AppColor.White,
                child: ListView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 10.r),
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.r),
                      child: Text(appLanguage(context).billing_address,style: appTheme(context).textTheme.bodyLarge!.copyWith(fontSize: 20.spMin),),
                    ),
                    singleRow(appLanguage(context).email, state.orderDetails!.data!.customerEmail),
                    singleRow(appLanguage(context).phone_number, state.orderDetails!.data!.customerPhone),
                    singleRow(appLanguage(context).address, state.orderDetails!.data!.customerAddress),
                    singleRow(appLanguage(context).city, state.orderDetails!.data!.customerCity),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 10.r),
                color: AppColor.White,
                child: ListView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 10.r),
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.r),
                      child: Text(appLanguage(context).shipping_address,style: appTheme(context).textTheme.bodyLarge!.copyWith(fontSize: 20.spMin),),
                    ),
                    singleRow(appLanguage(context).email, state.orderDetails!.data!.shippingEmail),
                    singleRow(appLanguage(context).phone_number, state.orderDetails!.data!.shippingPhone),
                    singleRow(appLanguage(context).address, state.orderDetails!.data!.shippingAddress),
                    singleRow(appLanguage(context).city, state.orderDetails!.data!.shippingCity),
                  ],
                ),
              ),
              Dimension.bottomSpace
            ],
          ),
        ),
        IgnorePointer(
          ignoring: true,
          child: Container(
            height: 120.r,
            decoration: BoxDecoration(
              color: AppColor.White,
              boxShadow: DesignComponent.dropShadow
            ),
          ),
        ),
        IgnorePointer(
          ignoring: true,
          child: TimelineView(),
        ),
      ],
    );
  }

  Widget singleRow(String key,String? value,{int keyFlex=1,int valueFlex=1}){
    return Container(
      padding: EdgeInsets.only(bottom: 10.r,),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: keyFlex,
            child: Text('$key : ',style: appTheme().textTheme.bodyLarge,),
          ),
          Expanded(
            flex: valueFlex,
            child: Text(value!,style: appTheme().textTheme.bodyLarge!.copyWith(fontWeight: Dimension.textBold),textAlign: TextAlign.right,),
          ),
        ],
      ),
    );
  }

  Widget productList(OrderedProducts date,int index){
    return Stack(
      children: [
        Card(
          elevation: Dimension.cardElevation,
          clipBehavior: Clip.antiAlias,
          color: AppColor.White,
          margin: EdgeInsets.only(top: index == 0 ? 10.r : 0,bottom: 10.r),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CachedImage(
                imageUrl: date.item!.photo,
                height: 120.r,
              ),
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(5.r).copyWith(right: 10.r),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text((date.item?.price??0).toString().price,style: appTheme().textTheme.headlineLarge,),
                          ),
                          Visibility(
                            visible: (date.size ?? "").isNotEmpty,
                            child: Container(
                              height: 20,
                              padding: EdgeInsets.symmetric(horizontal: 5.r),
                              margin: EdgeInsets.symmetric(horizontal: 5.r),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColor.White,
                                border: Border.all(color: AppColor.Primary ,width: 1)
                              ),
                              child: Text(date.size.toString(),style: appTheme().textTheme.headlineSmall,),
                            ),
                          ),
                          if((date.color ?? '').isNotEmpty)
                            Container(
                              height: 20,
                              width: 20,
                              margin: EdgeInsets.symmetric(horizontal: 5.r),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColor.getColorFromColorCode('#${date.color}'),
                                shape: BoxShape.circle
                              ),
                            )
                        ],
                      ),
                      5.verticalSpace,
                      Text(date.item!.name??"",style: appTheme().textTheme.headlineMedium,maxLines: 2,overflow: TextOverflow.ellipsis,),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
            right: 16.r,
            bottom: 16.r,
            child: Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                  color: AppColor.White,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColor.Green,width: 1)
              ),
              child: Text('${date.qty}',style: appTheme().textTheme.bodyLarge!.copyWith(color: AppColor.Green),),
            )
        )
      ],
    );
  }
}
