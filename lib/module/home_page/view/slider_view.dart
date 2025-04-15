import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/network_image.dart';
import 'package:king_commerce/app_helper/helper.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/home_page/data/Sliders.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

class HomePageSlider extends StatelessWidget {
  Sliders? sliders;

  HomePageSlider({this.sliders});
  
  @override
  Widget build(BuildContext context) {
    return sliders!=null ? CarouselSlider(
      options: CarouselOptions(
        height: 220.r,
        autoPlay: true,
        enlargeCenterPage: true,
        viewportFraction: 1,
        autoPlayAnimationDuration: const Duration(milliseconds: 1000)
      ),
      items: sliders?.data!.map((data) {
        return Builder(
          builder: (BuildContext context) {
            return Stack(
              alignment: Alignment.centerLeft,
              children: [
                CachedImage(
                  imageUrl: data.image,
                  height: 220.r,
                  width: 1.sw,
                ),
                Container(
                  padding: EdgeInsets.only(left: 16.r),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Text('${data.subtitle}',style: appTheme().textTheme.bodyLarge!.copyWith(fontWeight: Dimension.textMedium,fontSize: 16.spMin),),
                      // 5.verticalSpace,
                      // Text('${data.title}',style: appTheme().textTheme.headlineLarge!.copyWith(fontSize: 20.spMin),),
                      // Container(
                      //   padding: EdgeInsets.only(top: 5.r),
                      //   child: Text('${data.smallText}',style: appTheme().textTheme.bodyLarge!.copyWith(fontWeight: Dimension.textMedium),),
                      // ),
                      5.verticalSpace,
                      // ElevatedButton(
                      //   onPressed: (){
                      //     Helper.goBrowser(data.redirectUrl ?? '');
                      //   },
                      //   style: const ButtonStyle(
                      //     backgroundColor: MaterialStatePropertyAll<Color>(Color(0xff424a4d))
                      //   ),
                      //   child: Text(appLanguage(context).shop_now.toUpperCase(),style: appTheme().textTheme.bodyMedium!.copyWith(color: AppColor.White,fontWeight: FontWeight.bold),),
                      // ),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      }).toList(),
    ) : Container();
  }


}