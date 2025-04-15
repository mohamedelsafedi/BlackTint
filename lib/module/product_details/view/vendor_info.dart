import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/data/product_details.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/utils/dimension.dart';

class VendorInfo extends StatelessWidget {
  final ProductDetails? product;
  VendorInfo(this.product, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.only(bottom: 12.r),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(appLanguage(context).vendor_name,style: appTheme(context).textTheme.bodyMedium,),
                ),
                Expanded(
                  child: Text(product?.data?.shop!.name ?? "",style: appTheme(context).textTheme.bodyMedium,),
                )
              ],
            ),
            20.verticalSpace,
            Row(
              children: [
                Expanded(
                  child: Text(appLanguage(context).products,style: appTheme(context).textTheme.bodyMedium,),
                ),
                Expanded(
                  child: Text(
                    product?.data?.shop?.items ?? '',
                    style: appTheme(context).textTheme.bodyMedium!.copyWith(fontWeight: Dimension.textMedium),
                  ),
                )
              ],
            ),
          ],
        )
    );
  }
}
