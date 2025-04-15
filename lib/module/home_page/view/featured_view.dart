import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/data/products.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_bloc.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_state.dart';
import 'package:king_commerce/module/product_view/product_view_view.dart';
import 'package:king_commerce/utils/dimension.dart';

class FeaturedProducts extends StatelessWidget {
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
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if(state.popularProducts!=null)
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              16.verticalSpace,
              Text(appLanguage(context).featured_product.toUpperCase(),style: appTheme(context).textTheme.headlineLarge!.copyWith(
                  fontWeight: Dimension.textMedium,
                ),
              ),
              8.verticalSpace,
              Text('${appLanguage(context).our} ${appLanguage(context).featured_product}',style: appTheme(context).textTheme.headlineLarge!.copyWith(
                  fontSize: 24.spMin
                ),
              ),
            ],
          ),
        16.verticalSpace,
        productsSection(state.popularProducts),
      ],
    );
  }

  Widget productsSection(Products? products){
    return products!=null ? SizedBox(
      height: height,
      child: ListView.builder(
        itemCount: products.data?.data?.length ?? 0,
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {
          return SizedBox(
            width: 0.485.sw,
            child: OverflowBox(
              minHeight: 0,
              maxHeight: double.infinity,
              alignment: Alignment.topCenter,
              child: SingleProduct(
                margin: EdgeInsets.only(right: 12.r,left: index == 0 ? 16.r : 0),
                product: products.data!.data![index],
                index: index,
                imageHeight: 180.h,
              ),
            ),
          );
        },
      ),
    ) : const SizedBox.shrink();
  }
}
