import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:king_commerce/Widgets/grid_animation.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/data/products.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_bloc.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_state.dart';
import 'package:king_commerce/module/product_view/product_view_view.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

class ProductsView extends StatefulWidget {
  const ProductsView({Key? key}) : super(key: key);

  @override
  State<ProductsView> createState() => _ProductsViewState();
}

class _ProductsViewState extends State<ProductsView> with AutomaticKeepAliveClientMixin,TickerProviderStateMixin{
  HomePageBloc? bloc;
  TabController? _controller;
  List<String>? _tabs;
  ValueNotifier<int> tabIndex = ValueNotifier(0);
  @override
  void initState() {
    super.initState();
    _controller = TabController(length: 4, vsync: this);
    _tabs = appLanguage().homepage_tabs.toList;
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomePageBloc,HomePageState>(
      builder: (context,state){
        return mainView(context,state);
      }
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;


  Widget mainView(BuildContext context,HomePageState state){
    bloc ??= BlocProvider.of<HomePageBloc>(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if(state.newArrivalProducts!=null)
          SizedBox(
            height: Dimension.appbarHeight,
            child: TabBar(
              controller: _controller,
              isScrollable: true,
              indicatorColor: AppColor.Primary,
              indicatorSize: TabBarIndicatorSize.label,
              dividerColor: Colors.transparent,
              tabs: _tabs!.asMap().map((index, value) => MapEntry(index,
                  Tab(text: value.toUpperCase())
              )).values.toList(),
              onTap: (index){
                tabIndex.value = index;
              },
            )
          ),
        16.verticalSpace,
        ValueListenableBuilder<int>(
            valueListenable: tabIndex,
            builder: (context,value,child){
              return [
                productsSection(state.newArrivalProducts),
                productsSection(state.trendingProducts),
                productsSection(state.bestSellingProducts),
                productsSection(state.popularProducts),
              ][value];
            }
        ),
      ],
    );
  }

  Widget productsSection(Products? products){
    return products!=null ? Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: StaggeredGridView.countBuilder(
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
        // crossAxisSpacing: 12.0.r,
      ),
    ) : const SizedBox.shrink();
  }
}
