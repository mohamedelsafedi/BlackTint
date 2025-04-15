import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/grid_animation.dart';
import 'package:king_commerce/Widgets/network_image.dart';
import 'package:king_commerce/app_helper/helper.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/home_page/data/arrival.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

class ArrivalView extends StatelessWidget {
  final Arrival? arrival;
  const ArrivalView({Key? key,required this.arrival}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return arrival!=null ? Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            children: [
              Text(appLanguage(context).best_month_offer,style: appTheme(context).textTheme.headlineLarge!.copyWith(fontSize: 18.spMin),),
              16.verticalSpace,
              Text(appLanguage(context).new_arrival_message,style: appTheme(context).textTheme.bodyLarge,textAlign: TextAlign.center,),
            ],
          ),
        ),
        SizedBox(
          height: 200.h,
          child: ListView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            itemCount: arrival?.data?.length ?? 0,
            scrollDirection: Axis.horizontal,
            itemBuilder: (listContext,index){
              return GridAnimation(
                index: index,
                column: arrival!.data!.length,
                child: singleArrival(arrival!.data![index],index)
              );
            }
          ),
        )
      ],
    ) : Container();
  }

  Widget singleArrival(ArrivalData arrivalData, int index) {
    return InkWell(
      onTap: (){
        Helper.goBrowser(arrivalData.url ?? '');
      },
      splashColor: Colors.transparent,
      child: Container(
        margin: EdgeInsets.only(left:index == 0 ? 16.r : 0, right: 16.r),
        child: Stack(
          alignment: Alignment.center,
          children: [
            CachedImage(
              imageUrl: arrivalData.photo,
              height: 200.h,
              width: 0.75.sw,
            ),
            /*Container(
              margin: EdgeInsets.all(16.r),
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: AppColor.White.withOpacity(0.9)
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(arrivalData.upSale ?? '',style: appTheme().textTheme.bodyLarge!.copyWith(fontSize: 16.spMin,fontWeight: Dimension.textSemiBold),),
                  10.verticalSpace,
                  Text(arrivalData.title ?? '',style: appTheme().textTheme.headlineLarge!.copyWith(fontSize: 20.spMin),),
                  10.verticalSpace,
                  Text(arrivalData.header ?? '',style: appTheme().textTheme.headlineLarge!.copyWith(fontSize: 18.spMin,fontWeight: Dimension.textMedium),textAlign: TextAlign.center,),
                ],
              ),
            )*/
          ],
        ),
      ),
    );
  }
}
