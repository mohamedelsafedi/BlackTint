import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:king_commerce/Widgets/network_image.dart';
import 'package:king_commerce/data/partner.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_bloc.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_state.dart';

class PartnersView extends StatelessWidget {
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
        if(state.partners!=null)
          Container(
            margin: EdgeInsets.symmetric(horizontal: 16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                16.verticalSpace,
                Text(
                  '${appLanguage(context).our} ${appLanguage(context).partners}',
                  style: appTheme(context).textTheme.headlineLarge!.copyWith(
                    fontSize: 24.spMin
                  ),
                ),
                8.verticalSpace,
                Text(appLanguage(context).partners_message,style: appTheme(context).textTheme.bodyLarge,textAlign: TextAlign.center,),
              ],
            ),
          ),
        16.verticalSpace,
        partnersSection(state.partners),
      ],
    );
  }

  Widget partnersSection(Partner? partners){
    return partners!=null ? SizedBox(
      height: 160.r,
      child: StaggeredGridView.countBuilder(
        crossAxisCount: 4,
        itemCount: partners.data?.length ?? 0,
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {
          return CachedImage(
            imageUrl: partners.data![index].image,
            height: 80.r,
          );
        },
        staggeredTileBuilder: (int index) => StaggeredTile.count(2, 4),
        mainAxisSpacing: 10.r,
        crossAxisSpacing: 10.r,
      ),
    ) : const SizedBox.shrink();
  }
}
