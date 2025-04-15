import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/data/products.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/repositories/product_repository.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import 'all_products_event.dart';
import 'all_products_state.dart';

class AllProductsBloc extends Bloc<AllProductsEvent, AllProductsState> {
  Map<String,String>? arguments;
  ProductRepository repository = ProductRepository();
  RefreshController refreshController = RefreshController();

  AllProductsBloc() : super(AllProductsState().init()) {
    on<InitEvent>(_init);
    on<LoadMoreData>(_loadMoreData);
    on<RefreshData>(_refreshData);
  }

  @override
  Future<void> close() async{
    repository.close();
    refreshController.dispose();
    super.close();
  }

  void _init(InitEvent event, Emitter<AllProductsState> emit) async {
    arguments = settings(event.context).arguments as Map<String,String>;
    getAllProducts();
  }

  String? _checkArguments(){
    String? link = state.link;
    if(arguments!=null){
      if(arguments!.containsKey(AppConstant.highlight)){
        link = '$link&highlight=${arguments![AppConstant.highlight]}';
      }
    }
    return link;
  }

  Future getAllProducts() async {
    if(state.link == null){
      refreshController.loadNoData();
      return;
    }

    await repository.getAllProducts(
      url: _checkArguments(),
      onSuccess: (Products data){
        Products? prevPro = state.allProducts;
        if(prevPro!=null){
          prevPro.data!.data!.addAll(data.data?.data ?? []);
        } else {
          prevPro = data;
        }
        emit(state.clone(pageState: PageState.Success,products: prevPro,link: data.data?.links?.next));
      },
      onError: (data){
        emit(state.clone(pageState: PageState.Error));
      }
    );
    refreshController.refreshCompleted();
    refreshController.loadComplete();
  }

  Future _loadMoreData(LoadMoreData event, Emitter<AllProductsState> emit) async {
    await getAllProducts();
  }

  Future _refreshData(RefreshData event, Emitter<AllProductsState> emit) async {
    emit(state.init());
    await getAllProducts();
  }
}
