import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/network_image.dart';
import 'package:king_commerce/app_helper/helper.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_bloc.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_state.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

class BannerView extends StatelessWidget {
  HomePageBloc? bloc;
  final double height = 252.h;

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
    return state.banners!=null ? Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        16.verticalSpace,
        Stack(
          alignment: Alignment.center,
          children: [
            CachedImage(
              imageUrl: state.banners!.data!.image,
              width: 1.sw,
              height: 0.3.sh,
            ),
            Container(
              color: const Color(0xFFbf8072),
              margin: EdgeInsets.all(16.r),
              padding: EdgeInsets.all(16.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${state.banners!.data!.text}',style: appTheme().textTheme.headlineLarge!.copyWith(fontSize: 20.spMin,color: AppColor.White),),
                  10.verticalSpace,
                  Text('${state.banners!.data!.title}',style: appTheme().textTheme.bodyLarge!.copyWith(fontWeight: Dimension.textMedium,color: AppColor.White),),
                  10.verticalSpace,
                  ElevatedButton(
                    onPressed: (){
                      Helper.goBrowser(state.banners!.data!.link ?? '');
                    },
                    style: const ButtonStyle(
                        backgroundColor: MaterialStatePropertyAll<Color>(Color(0xff424a4d))
                    ),
                    child: Text(appLanguage(context).learn_more.toUpperCase(),style: appTheme().textTheme.bodyMedium!.copyWith(color: AppColor.White,fontWeight: FontWeight.bold),),
                  ),
                ],
              ),
            )
          ],
        )
      ],
    ) : Container();
  }
}
