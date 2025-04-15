import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/divider_list.dart';
import 'package:king_commerce/data/product_details.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

class WholeSell extends StatelessWidget {
  final ProductDetails? product;
  WholeSell(this.product, {Key? key}) : super(key: key);
  
  PageController pageController = PageController(initialPage: 0);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: AppColor.Primary.withAlpha(20),
          borderRadius: BorderRadius.circular(10.r)
      ),
      padding: EdgeInsets.symmetric(vertical: 10.r),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          DividerList(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10.r).copyWith(bottom: 10.r),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(appLanguage().quantity,style: appTheme().textTheme.bodyLarge!.copyWith(fontWeight: Dimension.textMedium),),
                    Text(appLanguage().discount,style: appTheme().textTheme.bodyLarge!.copyWith(fontWeight: Dimension.textMedium),),
                  ],
                ),
              )
          ),
          ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: product!.data!.wholeSellQuantity!.length,
              itemBuilder: (context,index){
                return DividerList(
                    showDivider: index < product!.data!.wholeSellQuantity!.length-1,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.r,vertical: 5.r),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('${product!.data!.wholeSellQuantity![index]} +',style: appTheme(context).textTheme.bodyLarge,),
                          Text('${product!.data!.wholeSellDiscount![index]} % ${appLanguage(context).off}',style: appTheme(context).textTheme.bodyLarge,),
                        ],
                      ),
                    )
                );
              }
          )
        ],
      ),
    );
  }
}
