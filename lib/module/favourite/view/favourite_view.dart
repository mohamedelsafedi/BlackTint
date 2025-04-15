import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:king_commerce/Widgets/circular_progress.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/Widgets/empty_page.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/product_view/product_view_view.dart';

import '../bloc/favourite_bloc.dart';
import '../bloc/favourite_event.dart';
import '../bloc/favourite_state.dart';

class FavouritePage extends StatelessWidget {
  FavouriteBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavouriteBloc,FavouriteState>(builder: (context,state) => _buildPage(context,state));
  }

  Widget _buildPage(BuildContext context, FavouriteState state) {
    bloc ??= BlocProvider.of<FavouriteBloc>(context)..add(InitEvent());

    return Scaffold(
      appBar: DefaultAppbar(title: appLanguage(context).my_favourites),
      body: state.products==null || state.pageState==PageState.Loading ? CircularProgress(
          height: 1.sh
        ) :  state.products!.data!.isEmpty
          ? EmptyPage(
          message: appLanguage().you_dont_have_any_favourite_product,
          image: Assets.wishlist,
        ) : StaggeredGridView.countBuilder(
          crossAxisCount: 4,
          padding: EdgeInsets.zero,
          itemCount: state.products!.data!.length,
          itemBuilder: (BuildContext context, int index) => SingleProduct(
            product: state.products!.data![index],
            index: index,
          ),
          staggeredTileBuilder: (int index) => const StaggeredTile.fit(2),
          mainAxisSpacing: 12.0.r,
          crossAxisSpacing: 12.0.r,
        ),
    );
  }

}

