import 'package:king_commerce/data/auth.dart';
import 'package:king_commerce/data/product_details.dart';


class Product_detailsState {
  ProductDetails? product;
  bool inStock = false;
  bool reviewSubmitLoading = false;
  bool commentSubmitLoading = false;
  bool addToCartLoading = false;
  bool commentActive = false;

  Auth? auth;

  Product_detailsState({this.auth,this.product,this.inStock = false,this.reviewSubmitLoading = false,this.addToCartLoading = false,this.commentActive = false,this.commentSubmitLoading = false});

  Product_detailsState init() {
    auth = Auth.getAuth();
    return Product_detailsState(
      auth: auth,
    );
  }

  Product_detailsState clone({Auth? auth,ProductDetails? product,bool? inStock,bool? reviewSubmitLoading,bool? addToCartLoading,bool? commentActive,bool? commentSubmitLoading}) {
    return Product_detailsState(
      auth: auth ?? this.auth,
      product: product ?? this.product,
      inStock: inStock ?? this.inStock,
      reviewSubmitLoading: reviewSubmitLoading ?? this.reviewSubmitLoading,
      addToCartLoading: addToCartLoading ?? this.addToCartLoading,
      commentActive: commentActive ?? this.commentActive,
      commentSubmitLoading: commentSubmitLoading ?? this.commentSubmitLoading,
    );
  }
}
