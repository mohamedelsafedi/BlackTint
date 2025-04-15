
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/Package/bottom_bar/bottom_app_bar.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/controllers/storage_helper.dart';
import 'package:king_commerce/data/auth.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/favourite/bloc/favourite_bloc.dart';
import 'package:king_commerce/module/favourite/bloc/favourite_event.dart';

import 'main_page_state.dart';

class MainPageCubit extends Cubit<MainPageState> {
  int currentPage = 0;
  bool pageChangeFromBottomTab = false;
  PageController pageController = PageController(initialPage: 0,keepPage: true);
  StorageHelper storageHelper = StorageHelper();

  List<BottomBarItem> bottomBarItems = [
    BottomBarItem(
      icon: Assets.home,
      title: appLanguage().home
    ),
    // BottomBarItem(
    //   icon: Assets.category,
    //   title: appLanguage().category
    // ),
    BottomBarItem(
      icon: Assets.cart,
      title: appLanguage().cart
    ),
    BottomBarItem(
      icon: Assets.person,
      title: appLanguage().account
    )
  ];

  MainPageCubit() : super(MainPageState().init());


  void init() {
    storageHelper.getCartList();
    if(Auth.getAuth()!=null){
      appContext.read<FavouriteBloc>().add(InitEvent());
    }
    pageController.addListener(() {
      if(pageController.page!.toInt() != currentPage && !pageChangeFromBottomTab){
        currentPage = pageController.page!.round();
        emit(state.clone());
      }
    });
  }

  void changePage(int index) {
    pageChangeFromBottomTab = true;
    currentPage = index;
    emit(state.clone());
    pageController.animateToPage(index, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut).then((value) => pageChangeFromBottomTab = false);
  }
}
