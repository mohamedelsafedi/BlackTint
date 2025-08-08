import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/Widgets/network_image.dart';
import 'package:king_commerce/app_helper/helper.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_bloc.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_state.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';
import 'package:slide_countdown/slide_countdown.dart';

class DealView extends StatelessWidget {
  HomePageBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomePageBloc,HomePageState>(
        builder: (context,state){
          return mainView(context,state);
        }
    );
  }

Widget mainView(BuildContext context, HomePageState state) {
  bloc ??= BlocProvider.of<HomePageBloc>(context);

  final dealData = state.deal?.data;

  final hasValidDeal = dealData != null &&
      dealData.dealDetails != null &&
      dealData.dealDetails!.isNotEmpty &&
      dealData.title != null &&
      dealData.image != null &&
      dealData.link != null &&
      dealData.time != null;

  if (!hasValidDeal) return Container();

  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.r),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        16.verticalSpace,
        Text(
          appLanguage(context).deal_of_the_day.toUpperCase(),
          style: appTheme(context).textTheme.headlineLarge!.copyWith(
                fontWeight: Dimension.textMedium,
              ),
        ),
        8.verticalSpace,
        Text(
          dealData.title!,
          style: appTheme(context).textTheme.headlineLarge!.copyWith(
                fontSize: 24.sm,
              ),
          textAlign: TextAlign.center,
        ),
        8.verticalSpace,
        Text(
          dealData.dealDetails!,
          style: appTheme(context).textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
        Stack(
          children: [
            CachedImage(
              imageUrl: dealData.image!,
              width: 1.sw,
            ),
            Positioned(
              bottom: 16.r,
              right: 0,
              child: DefaultButton(
                onTap: () {
                  Helper.goBrowser(dealData.link!);
                },
                padding: EdgeInsets.symmetric(
                    horizontal: 16.r, vertical: 10.r),
                backgroundColor: AppColor.Grey2,
                child: Text(
                  appLanguage(context).shop_now,
                  style: appTheme(context).textTheme.bodyMedium!.copyWith(
                        color: AppColor.White,
                      ),
                ),
              ),
            ),
          ],
        ),
        SlideCountdownSeparated(
          duration: daysBetween(dealData.time!),
          padding: EdgeInsets.symmetric(horizontal: 4.r, vertical: 8.r),
          width: 40.r,
          height: 40.r,
          decoration: BoxDecoration(
            color: AppColor.Primary,
            borderRadius: BorderRadius.circular(4.r),
          ),
        ),
      ],
    ),
  );
}

  Duration daysBetween(String to) {
    DateTime from = DateTime.now();
    DateTime time = DateTime.parse(to);
    return time.difference(from);
  }
}
