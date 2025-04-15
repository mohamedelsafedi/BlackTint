import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/rating_view.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/data/product_details.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:king_commerce/utils/dimension.dart';

class DetailsView extends StatelessWidget {
  final ProductDetails? product;
  final bool inStock;
  const DetailsView(this.product,this.inStock,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          product?.data?.title ?? "",
          style: appTheme(context).textTheme.bodyLarge!.copyWith(fontSize: 20.spMin),
        ),
        if(product?.data?.shop?.name != null && product!.data!.shop!.name!.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              10.verticalSpace,
              Text(
                product?.data?.shop?.name ?? "",
                style: appTheme(context).textTheme.bodyMedium,
              ),
            ],
          ),
        10.verticalSpace,
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if(product!.data!.sizeQuantity!.isNotEmpty)
              TextButton.icon(
                  onPressed: null,
                  icon: Icon(inStock ? Icons.check_circle_outline : Icons.cancel,color: inStock ? AppColor.Green : AppColor.Red, ),
                  label: Text(inStock ? appLanguage(context).in_stock : appLanguage(context).out_of_stock,style: appTheme(context).textTheme.bodyLarge!.copyWith(color: inStock ? AppColor.Green : AppColor.Red,fontWeight: Dimension.textBold),)
              ),
            RatingView(rating: product!.data!.rating!.toDouble),
            Padding(
              padding: EdgeInsets.only(left: 16.r),
              child: Text('${product!.data!.reviews!.length} ${appLanguage(context).reviews}',style: appTheme(context).textTheme.bodyMedium!.copyWith(fontWeight: Dimension.textMedium),),
            )
          ],
        ),
        if(product!.data!.condition!=null)
          Container(
            margin: EdgeInsets.only(top: 10.r),
            padding: EdgeInsets.symmetric(horizontal: 10.r,vertical: 2.r),
            decoration: BoxDecoration(
                color: product!.data!.condition==AppConstant.New ? AppColor.Green : AppColor.Red,
                borderRadius: BorderRadius.circular(5)
            ),
            child: Text(product!.data!.condition!,style: appTheme(context).textTheme.bodyMedium!.copyWith(color: AppColor.White,fontWeight: Dimension.textBold),),
          ),
        20.verticalSpace,
        Row(
          children: [
            Text(
              (product?.data?.getProductPrice() ?? "0").price,
              style: appTheme(context).textTheme.headlineLarge!.copyWith(color: AppColor.Primary,fontSize: 28.spMin),
            ),
            if(product!.data!.previousPrice!=null)
              Row(
                children: [
                  16.horizontalSpace,
                  Text((product?.data?.previousPrice ?? '0').price,style: appTheme(context).textTheme.bodyLarge!.copyWith(color: AppColor.Grey,decoration: TextDecoration.lineThrough,fontSize: 18.spMin)),
                ],
              ),
          ],
        ),
      ],
    );
  }
}
