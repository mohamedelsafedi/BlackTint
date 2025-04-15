import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:king_commerce/Widgets/network_image.dart';
import 'package:king_commerce/app_helper/helper.dart';
import 'package:king_commerce/data/category.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_bloc.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_state.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../../../routes/app_pages.dart';

class CategoryView extends StatelessWidget {
  HomePageBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomePageBloc, HomePageState>(builder: (context, state) {
      return mainView(context, state);
    });
  }

  Widget mainView(BuildContext context, HomePageState state) {
    bloc ??= BlocProvider.of<HomePageBloc>(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (state.categories != null)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              16.verticalSpace,
              categorySection(state.categories),
            ],
          ),
      ],
    );
  }

  Widget categorySection(Category? categories) {
    return categories != null
        ? SizedBox(
            height: 0.25.sh,
            child: ListView.builder(
              itemCount: categories.data?.length ?? 0,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              scrollDirection: Axis.horizontal,
              itemBuilder: (BuildContext context, int index) {
                return categoryItem(categories.data![index], index);
              },
            ),
          )
        : const SizedBox.shrink();
  }

  Widget categoryItem(CategoryData data, int index) {
    return InkWell(
      onTap: () {
        goToPage(Routes.SEARCH_PRODUCTS, arguments: <String, String>{
          AppConstant.category: data.id!.toString(),
        });
      },
      splashColor: Colors.transparent,
      child: Container(
        margin: EdgeInsets.only(left: index == 0 ? 16.r : 0, right: 16.r),
        child: Stack(
          alignment: Alignment.center,
          children: [
            CachedImage(
              imageUrl: data.image,
              height: 0.25.sh,
              width: 0.75.sw,
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.all(16.r),
                  decoration:
                      BoxDecoration(color: AppColor.White.withOpacity(0.9)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        data.name ?? '',
                        style: appTheme().textTheme.headlineLarge!.copyWith(
                            fontSize: 20.sm,
                            fontWeight: Dimension.textSemiBold),
                      ),
                      10.verticalSpace,
                      Text(
                        (data.count?.split(' ').first ?? ''),
                        style: appTheme()
                            .textTheme
                            .bodyLarge!
                            .copyWith(fontSize: 16.sm),
                      ),
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
