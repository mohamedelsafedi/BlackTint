class ProductViewState {
  bool addToCartLoading = false;


  ProductViewState({this.addToCartLoading = false});

  ProductViewState init() {
    return ProductViewState();
  }

  ProductViewState clone({bool? addToCartLoading}) {
    return ProductViewState(
        addToCartLoading: addToCartLoading ?? this.addToCartLoading
    );
  }
}
