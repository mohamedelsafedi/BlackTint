import 'package:king_commerce/module/search_products/data/search_products.dart';

import '../../app_helper/enums.dart';

class SearchProductsState {
  PageState pageState;
  SearchProducts? allProducts;
  bool searchEnable;


  SearchProductsState({this.pageState = PageState.Loading, this.allProducts,this.searchEnable = false});

  SearchProductsState init({bool? searchEnable}) {
    return SearchProductsState(
      searchEnable: searchEnable ?? false
    );
  }

  SearchProductsState clone({PageState? pageState,SearchProducts? products,bool? searchEnable}) {
    return SearchProductsState(
      pageState: pageState ?? this.pageState,
      allProducts: products ?? allProducts,
      searchEnable: searchEnable ?? this.searchEnable
    );
  }
}
