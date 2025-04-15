import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:king_commerce/Widgets/circular_progress.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/Widgets/empty_page.dart';
import 'package:king_commerce/Widgets/grid_animation.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/product_view/product_view_view.dart';
import 'package:king_commerce/module/search_products/data/search_products.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

import 'search_products_bloc.dart';
import 'search_products_event.dart';
import 'search_products_state.dart';

class SearchProductsPage extends StatelessWidget {
  SearchProductsBloc? bloc;
  
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => SearchProductsBloc()..add(InitEvent(context)),
      child: BlocBuilder<SearchProductsBloc,SearchProductsState>(builder: (context,state) => _buildPage(context,state)),
    );
  }

  Widget _buildPage(BuildContext context, SearchProductsState state) {
    bloc ??= BlocProvider.of<SearchProductsBloc>(context);

    return Scaffold(
      appBar: DefaultAppbar(
        title: appLanguage(context).products,
        titleWidget: state.searchEnable ? TextField(
          controller: bloc!.search,
          autofocus: true,
          autocorrect: false,
          decoration: InputDecoration(
              hintText: appLanguage(context).search,
              hintStyle: appTheme(context).textTheme.bodyLarge!.copyWith(
                color: AppColor.Grey
              ),
              //contentPadding: EdgeInsets.symmetric(vertical: 10.r),
              border: InputBorder.none,
              suffixIcon: ValueListenableBuilder<bool>(
                valueListenable: bloc!.searchClean,
                builder: (context,value,child){
                  return Visibility(
                    visible: value,
                    child: IconButton(
                        onPressed: (){
                          bloc!.search.clear();
                        },
                        icon: Icon(Icons.cancel_outlined,color: AppColor.Grey,)
                    ),
                  );
                },
              )
          ),
        ) : null
      ),
      body: productsSection(state.allProducts)
    );
  }

  Widget productsSection(SearchProducts? products){
    return products!=null ? ListView(
      padding: EdgeInsets.zero,
      children: [
        16.verticalSpace,
        products.data!.isNotEmpty ? StaggeredGridView.countBuilder(
          crossAxisCount: 4,
          itemCount: products.data?.length ?? 0,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            return GridAnimation(
                column: 2,
                index: index,
                child: SingleProduct(
                    product: products.data![index],
                    index: index
                )
            );
          },
          staggeredTileBuilder: (int index) => const StaggeredTile.fit(2),
          mainAxisSpacing: 12.0.r,
          crossAxisSpacing: 12.0.r,
        ) : EmptyPage(
          message: appLanguage().no_data_found.replaceAll('@', appLanguage().products.toLowerCase()),
          image: Assets.notFound,
        ),
        Dimension.bottomSpace
      ],
    )  : CircularProgress(height: 0.9.sh);
  }
}

