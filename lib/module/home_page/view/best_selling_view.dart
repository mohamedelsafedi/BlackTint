import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:king_commerce/Widgets/grid_animation.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/data/products.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_bloc.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_state.dart';
import 'package:king_commerce/module/product_view/product_view_view.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/app_constant.dart';

class BestSellingProducts extends StatelessWidget {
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if(state.bestSellingProducts!=null)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              16.verticalSpace,
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16.r),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${appLanguage(context).best_selling} ${appLanguage(context).products}',style: appTheme(context).textTheme.headlineLarge!.copyWith(
                              fontSize: 18.spMin
                            ),
                          ),
                          Container(
                            height: 2.r,
                            width: 0.2.sw,
                            margin: EdgeInsets.only(top: 5.r),
                            color: AppColor.Text_Color,
                          )
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: (){
                        goToPage(Routes.ALL_PRODUCTS,arguments: <String,String>{
                          AppConstant.highlight : ProductHighlight.bestSelling.getKey
                        });
                      },
                      child: Text(appLanguage(context).view_all_products,style: appTheme(context).textTheme.labelLarge!.copyWith(
                        fontSize: 12.spMin,
                        color: AppColor.Primary
                      ),)
                    )
                  ],
                ),
              ),
            ],
          ),
        16.verticalSpace,
        productsSection(state.bestSellingProducts),
      ],
    );
  }

  Widget productsSection(Products? products){
    return products!=null ? StaggeredGridView.countBuilder(
      crossAxisCount: 4,
      itemCount: products.data?.data?.length ?? 0,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return GridAnimation(
            column: 2,
            index: index,
            child: SingleProduct(
                product: products.data!.data![index],
                index: index
            )
        );
      },
      staggeredTileBuilder: (int index) => const StaggeredTile.fit(2),
      mainAxisSpacing: 12.0.r,
      crossAxisSpacing: 12.0.r,
    ) : const SizedBox.shrink();
  }
}
