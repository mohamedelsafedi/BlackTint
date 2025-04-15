import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/Widgets/swipe_refresh.dart';
import 'package:king_commerce/module/home_page/bloc/home_page_state.dart';
import 'package:king_commerce/module/home_page/view/arrival_view.dart';
import 'package:king_commerce/module/home_page/view/banner_view.dart';
import 'package:king_commerce/module/home_page/view/best_selling_view.dart';
import 'package:king_commerce/module/home_page/view/deal_view.dart';
import 'package:king_commerce/module/home_page/view/featured_view.dart';
import 'package:king_commerce/module/home_page/view/latest_blogs_view.dart';
import 'package:king_commerce/module/home_page/view/partners_view.dart';
import 'package:king_commerce/module/home_page/view/products_view.dart';
import 'package:king_commerce/module/home_page/view/slider_view.dart';
import 'package:king_commerce/module/home_page/view/top_banner_view.dart';
import 'package:king_commerce/module/home_page/view/bottom_banner_view.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../bloc/home_page_bloc.dart';
import '../bloc/home_page_event.dart';
import 'category_view.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with AutomaticKeepAliveClientMixin{
  HomePageBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => HomePageBloc()..add(InitHomeEvent()),
      child: Scaffold(
        body:BlocBuilder<HomePageBloc,HomePageState>(
          builder: (context,state) => _buildPage(context,state)
        )
      ),
    );
  }

  Widget _buildPage(BuildContext context, HomePageState state) {
    bloc ??= BlocProvider.of<HomePageBloc>(context);

    return SwipeRefresh(
      controller:bloc!.refreshController,
      onRefresh: ()=> bloc!.add(InitHomeEvent()),
      children: [
        HomePageSlider(sliders: state.sliders,),
        CategoryView(),
        //TopBannerView(),
        // ArrivalView(arrival: state.arrival),
        const ProductsView(),
        FeaturedProducts(),
        DealView(),
        //BannerView(),
        BestSellingProducts(),
        //BottomBannerView(),
        // PartnersView(),
        LatestBlogsView(),
        Dimension.bottomSpace
      ]
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}

