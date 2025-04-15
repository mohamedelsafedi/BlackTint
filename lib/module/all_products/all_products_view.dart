import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:king_commerce/Widgets/circular_progress.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/Widgets/grid_animation.dart';
import 'package:king_commerce/Widgets/swipe_refresh.dart';
import 'package:king_commerce/data/products.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/product_view/product_view_view.dart';

import 'all_products_bloc.dart';
import 'all_products_event.dart';
import 'all_products_state.dart';

class AllProductsPage extends StatelessWidget {
  AllProductsBloc? bloc;
  
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => AllProductsBloc()..add(InitEvent(context)),
      child: BlocBuilder<AllProductsBloc,AllProductsState>(builder: (context,state) => _buildPage(context,state)),
    );
  }

  Widget _buildPage(BuildContext context, AllProductsState state) {
    bloc ??= BlocProvider.of<AllProductsBloc>(context);

    return Scaffold(
      appBar: DefaultAppbar(
        title: appLanguage(context).products,
      ),
      body: SwipeRefresh(
        controller:bloc!.refreshController,
        onRefresh: ()=> bloc!.add(RefreshData()),
        onLoading: ()=> bloc!.add(LoadMoreData()),
        children: [
          16.verticalSpace,
          productsSection(state.allProducts),
        ]
      )
    );
  }

  Widget productsSection(Products? products){
    return products!=null ? StaggeredGridView.countBuilder(
      crossAxisCount: 4,
      itemCount: products.data?.data?.length ?? 0,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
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
    ) : CircularProgress(height: 0.9.sh);
  }
}

