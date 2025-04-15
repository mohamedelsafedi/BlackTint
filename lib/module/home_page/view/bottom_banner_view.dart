import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:king_commerce/Widgets/network_image.dart';
import 'package:king_commerce/app_helper/helper.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_bloc.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_state.dart';
import 'package:king_commerce/module/home_page/data/topic_banner.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

class BottomBannerView extends StatelessWidget {
  HomePageBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomePageBloc,HomePageState>(
      builder: (context,state){
        return mainView(context,state);
      }
    );
  }

  Widget mainView(BuildContext context,HomePageState state){
    bloc ??= BlocProvider.of<HomePageBloc>(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if(state.bottomBanner!=null)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              16.verticalSpace,
              topBannerSection(state.bottomBanner),
            ],
          ),
      ],
    );
  }

  Widget topBannerSection(TopicBanners? bottomBanner){
    return bottomBanner!=null ? SizedBox(
      height: 0.25.sh,
      child: ListView.builder(
        itemCount: bottomBanner.data?.length ?? 0,
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {
          return singleBanner(bottomBanner.data![index],index);
        },
      ),
    ) : const SizedBox.shrink();
  }

  Widget singleBanner(TopicBannerData data, int index) {
    return Container(
      padding: EdgeInsets.only(left: 10.r),
      width: 0.9.sw,
      child: Stack(
        children: [
          Positioned.fill(
            child: CachedImage(
              imageUrl: data.image,
              height: 0.25.sh,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                padding: EdgeInsets.all(10.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(data.title!.toUpperCase(),style: appTheme().textTheme.headlineLarge!.copyWith(
                      fontSize: 18.spMin
                    ),),
                    5.verticalSpace,
                    Text(data.text!,style: appTheme().textTheme.headlineMedium!.copyWith(
                      color: AppColor.Text_Color.withOpacity(0.7),
                      fontWeight: Dimension.textMedium
                    )),
                  ],
                ),
              ),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: ()=> Helper.goBrowser(data.link ?? ''),
                  child: Container(
                    padding: EdgeInsets.all(10.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(appLanguage().shop_now.toUpperCase(),style: appTheme().textTheme.headlineMedium),
                        Container(
                          height: 2,
                          width: 0.15.sw,
                          margin: EdgeInsets.only(top: 2.r),
                          color: AppColor.Text_Color,
                        )
                      ],
                    ),
                  ),
                ),
              ),
              10.verticalSpace
            ],
          )
        ],
      ),
    );
  }
}
