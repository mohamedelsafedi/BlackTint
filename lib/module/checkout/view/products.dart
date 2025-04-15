import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/list_animation.dart';
import 'package:king_commerce/Widgets/network_image.dart';
import 'package:king_commerce/Widgets/rating_view.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/data/product_details.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/checkout/bloc/checkout_bloc.dart';
import 'package:king_commerce/module/checkout/bloc/checkout_state.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:king_commerce/utils/dimension.dart';

class Products extends StatelessWidget {
  CheckoutBloc? bloc;
  
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckoutBloc, CheckoutState>(
      builder: (context, state) {
        bloc ??= BlocProvider.of<CheckoutBloc>(context);
        return Form(
          key: bloc!.formKeys[1],
          child: ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            itemCount: bloc!.cartBloc!.state.groupWiseProduct!.length,
            itemBuilder: (BuildContext context, int index) {
              return ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemCount: bloc!.cartBloc!.state.groupWiseProduct![index].length,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (BuildContext context, int idx) {
                  return ListAnimation(
                      index: idx,
                      child: cartList(bloc!.cartBloc!.state.groupWiseProduct![index][idx],index, idx)
                  );
                },
              );
            },
          )
        );
      },
    );
  }

  Widget cartList(ProductDetailsData data, int index, int idx) {
    return Stack(
      children: [
        Card(
          elevation: 5,
          clipBehavior: Clip.antiAlias,
          color: AppColor.White,
          margin: EdgeInsets.only(left: 16.r,right: 16.r,top: 16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CachedImage(
                    imageUrl: data.thumbnail ?? '',
                    height: 120.h,
                  ),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(5.r),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(bloc!.cartBloc!.getProductCalculatedPrice(index,idx).price,style: appTheme().textTheme.headlineLarge,),
                              Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 5.r),
                                    margin: EdgeInsets.only(top: 5.r),
                                    decoration: BoxDecoration(
                                        color: AppColor.White,
                                        border: Border.all(color: AppColor.Primary,width: 1)
                                    ),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(bloc!.cartBloc!.getSubtotalPrice(index,idx)[AppConstant.total].toString().price,style: appTheme().textTheme.bodyLarge,),
                                        Visibility(
                                            visible: bloc!.cartBloc!.getSubtotalPrice(index,idx)[AppConstant.item_discount].toString().toDouble!=0,
                                            child: Text(' - ${bloc!.cartBloc!.getSubtotalPrice(index,idx)[AppConstant.item_discount].toString().toDouble.toStringAsFixed(0)}%',style: appTheme().textTheme.bodyLarge,)
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          5.verticalSpace,
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsets.only(bottom: 3.r),
                                  child: RatingView(rating: data.rating!.toDouble,iconSize: 12.r),
                                ),
                              ),
                              if(data.sizeData!.isNotEmpty)
                                Container(
                                  height: 20,
                                  width: 20,
                                  margin: EdgeInsets.symmetric(horizontal: 5.r),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      color: AppColor.White,
                                      border: Border.all(color: AppColor.Primary ,width: 1)
                                  ),
                                  child: Text(data.sizeData![data.selectedSize!].name!,style: appTheme().textTheme.bodyMedium!.copyWith(color: AppColor.Primary,fontWeight: Dimension.textMedium),),
                                ),
                              if(data.colors!.isNotEmpty)
                                Container(
                                  height: 20,
                                  width: 20,
                                  margin: EdgeInsets.symmetric(horizontal: 5.r),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: data.colors![data.selectedColor!].toColor,
                                    shape: BoxShape.circle
                                  ),
                                )
                            ],
                          ),
                          Text(data.title!,style: appTheme().textTheme.bodyMedium,maxLines: 1,overflow: TextOverflow.ellipsis,),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
               if(data.attributes!=null)
                 Container(
                    padding: EdgeInsets.all(5.r),
                    child: Wrap(
                      children: data.attributes!.attribute!.asMap().map((index,e) => MapEntry(
                          index,
                          RichText(
                            text: TextSpan(
                                style: appTheme().textTheme.bodyLarge,
                                text: '${data.attributes!.name![index].replaceAll('_', ' ').toUpperCase()} : ',
                                children: [
                                  TextSpan(
                                    style: appTheme().textTheme.bodyLarge!.copyWith(color: AppColor.Primary,fontWeight: Dimension.textBold),
                                    text: data.attributes!.attribute![index].prices![data.attributes!.attribute![index].selected!.indexOf(true)].price,
                                  ),
                                  TextSpan(
                                      text: index!=(data.attributes!.attribute!.length-1) ? ' ,': ''
                                  )
                                ]
                            ),
                          )
                      )).values.toList(),
                    ),
                )
            ],
          ),
        ),
        Positioned(
            right: 26,
            top: 20,
            child: Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                  color: AppColor.White,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColor.Green,width: 1)
              ),
              child: Text('${data.count!}',style: appTheme().textTheme.bodyLarge!.copyWith(color: AppColor.Green),),
            )
        )
      ],
    );
  }
}
