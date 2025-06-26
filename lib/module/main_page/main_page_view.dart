import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Package/bottom_bar/bottom_app_bar.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/cart/view/cart_view.dart';
import 'package:king_commerce/module/category/view/category_view.dart';
import 'package:king_commerce/module/home_page/view/home_page_view.dart';
import 'package:king_commerce/module/my_account/view/my_account_view.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:king_commerce/utils/main_wrap.dart';

import 'main_page_cubit.dart';
import 'main_page_state.dart';

class MainPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => MainPageCubit()..init(),
      child: BlocBuilder<MainPageCubit,MainPageState>(builder: (context,state) => _buildPage(context,state)),
    );
  }

  Widget _buildPage(BuildContext context, MainPageState state) {
    final cubit = BlocProvider.of<MainPageCubit>(context);

    return MainWrapper(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: false,
          backgroundColor: AppColor.White,
          title: Image.asset(Assets.appLogo,height: 30.r,),
          automaticallyImplyLeading: false,
          actions: [
            IconButton(
              onPressed: (){
                goToPage(Routes.SEARCH_PRODUCTS,arguments: <String,String>{
                  AppConstant.search : 'true'
                });
              },
              icon: Icon(Icons.search,size: 28.r,color: AppColor.Primary,)
            )
          ],
        ),
        body: PageView(
          controller: cubit.pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            HomePage(),
            // CategoryPage(),
            CartPage(),
            MyAccountPage(),
          ],
        ),
        bottomNavigationBar: BottomBar(
          selectedIndex: cubit.currentPage,
          onTap: (int index) => cubit.changePage(index),
          items: cubit.bottomBarItems,
        ),
      ),
    );
  }
}


