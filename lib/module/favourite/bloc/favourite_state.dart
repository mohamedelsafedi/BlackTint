import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/module/favourite/data/favourite_products.dart';

class FavouriteState {
  FavouriteProducts? products;
  PageState? pageState;


  FavouriteState({this.products, this.pageState = PageState.Loading});

  FavouriteState init() {
    return FavouriteState();
  }

  FavouriteState clone({FavouriteProducts? products,PageState? pageState}) {
    return FavouriteState(
      pageState: pageState ?? this.pageState,
      products: products ?? this.products
    );
  }
}
