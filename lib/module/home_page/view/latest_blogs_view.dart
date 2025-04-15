import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/network_image.dart';
import 'package:king_commerce/app_helper/helper.dart';
import 'package:king_commerce/data/blogs.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_bloc.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_state.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/theme/app_color.dart';

class LatestBlogsView extends StatelessWidget {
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
        if(state.blogs!=null)
          Container(
            margin: EdgeInsets.symmetric(horizontal: 16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                16.verticalSpace,
                Text(
                  appLanguage(context).latest_post,
                  style: appTheme(context).textTheme.headlineLarge!.copyWith(
                    fontSize: 24.spMin
                  ),
                ),
                8.verticalSpace,
                Text(appLanguage(context).latest_post_message,style: appTheme(context).textTheme.bodyLarge,textAlign: TextAlign.center,),
              ],
            ),
          ),
        16.verticalSpace,
        blogsSection(state.blogs),
      ],
    );
  }

  Widget blogsSection(Blogs? blogs){
    return blogs!=null ? ListView.builder(
      itemCount: blogs.data?.length ?? 0,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return singleBlog(blogs.data![index],index);
      },
    ) : const SizedBox.shrink();
  }

  Widget singleBlog(BlogData data, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CachedImage(
                imageUrl: data.photo,
                width: 1.sw,
              ),
              10.verticalSpace,
              Text(data.title!,style: appTheme().textTheme.headlineLarge,),
              5.verticalSpace,
              Text(Helper.getFormatDate('dd MMM,yyyy', data.createdAt!),style: appTheme().textTheme.bodyLarge,),
            ],
          ),
        ),
        InkWell(
          onTap: ()=> goToPage(Routes.BLOG_DETAILS,arguments: data),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.r,vertical: 10.r),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 2,
                  width: 0.1.sw,
                  margin: EdgeInsets.only(top: 2.r),
                  color: AppColor.Primary,
                ),
                Text(appLanguage().read_more.toUpperCase(),style: appTheme().textTheme.headlineMedium!.copyWith(
                  color: AppColor.Primary
                )),
              ],
            ),
          ),
        ),
        16.verticalSpace
      ],
    );
  }
}
