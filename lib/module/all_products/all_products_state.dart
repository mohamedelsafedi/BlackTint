import 'package:king_commerce/data/products.dart';
import 'package:king_commerce/utils/url.dart';

import '../../app_helper/enums.dart';

class AllProductsState {
  PageState pageState;
  Products? allProducts;
  String? link;


  AllProductsState({this.pageState = PageState.Loading, this.allProducts,this.link});

  AllProductsState init({bool? searchEnable}) {
    return AllProductsState(
      link: URL.allProducts(),
    );
  }

  AllProductsState clone({PageState? pageState,Products? products,String? link}) {
    return AllProductsState(
      pageState: pageState ?? this.pageState,
      allProducts: products ?? allProducts,
      link: link
    );
  }
}
