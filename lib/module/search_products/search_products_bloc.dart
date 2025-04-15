import 'dart:async';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/debouncer.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/search_products/data/search_products.dart';
import 'package:king_commerce/repositories/product_repository.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:king_commerce/utils/url.dart';

import 'search_products_event.dart';
import 'search_products_state.dart';

class SearchProductsBloc extends Bloc<SearchProductsEvent, SearchProductsState> {
  Map<String,String>? arguments;
  ProductRepository repository = ProductRepository();
  TextEditingController search = TextEditingController();
  DeBouncer debouncer = DeBouncer();
  ValueNotifier<bool> searchClean = ValueNotifier(false);
  String searchKey='';

  SearchProductsBloc() : super(SearchProductsState().init()) {
    on<InitEvent>(_init);
    on<SearchEvent>(_searchData);
  }

  @override
  Future<void> close() async{
    repository.close();
    super.close();
  }

  void _init(InitEvent event, Emitter<SearchProductsState> emit) async {
    arguments = settings(event.context).arguments as Map<String,String>;
    if(arguments!.containsKey(AppConstant.search)){
      emit(state.clone(searchEnable: true));
      setupSearch(emit);
    }
    getAllProducts();
  }

  String? _checkArguments(){
    String link = URL.searchProducts;
    if(state.searchEnable){
      link = '$link${link.contains('?') ? '&' : '?'}${AppConstant.search}=$searchKey';
    } else {
      if (arguments!.containsKey(AppConstant.category)) {
        link = '$link${link.contains('?') ? '&' : '?'}${AppConstant.category}=${arguments![AppConstant.category]}';
      }
      if (arguments!.containsKey(AppConstant.subcategory)) {
        link = '$link${link.contains('?') ? '&' : '?'}${AppConstant.subcategory}=${arguments![AppConstant.subcategory]}';
      }
      if (arguments!.containsKey(AppConstant.childcategory)) {
        link = '$link${link.contains('?') ? '&' : '?'}${AppConstant.childcategory}=${arguments![AppConstant.childcategory]}';
      }
    }
    return link;
  }

  Future getAllProducts() async {
    await repository.getSearchProducts(
      url: _checkArguments(),
      onSuccess: (SearchProducts data){
        emit(state.clone(pageState: PageState.Success,products: data));
      },
      onError: (data){
        emit(state.clone(pageState: PageState.Error));
      }
    );
  }

  void setupSearch(Emitter<SearchProductsState> emit) {
    search.addListener(() {
      searchClean.value = search.text.isNotEmpty;
      try {
        if(searchKey!=search.text) {
          debouncer.run(() {
            searchKey = search.text;
            add(SearchEvent());
          });
        }
      } catch (e) {
        log(e.toString());
      }
    });
  }

  FutureOr<void> _searchData(SearchEvent event, Emitter<SearchProductsState> emit) async {
    emit(state.init(searchEnable: true));
    await getAllProducts();
  }
}
