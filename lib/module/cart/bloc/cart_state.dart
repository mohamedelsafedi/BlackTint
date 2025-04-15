import 'package:king_commerce/data/app_settings.dart';
import 'package:king_commerce/data/auth.dart';
import 'package:king_commerce/data/product_details.dart';

import '../data/all_shipping_methods.dart';
import '../data/shipping_methods.dart';

class CartState {
  List<ProductDetailsData>? allProducts;
  List<List<ProductDetailsData>>? groupWiseProduct;
  Auth? auth = Auth.getAuth();
  AppSettings? settings = AppSettings.getSettings();
  ShippingMethods? methods;
  AllShippingMethods? allMethods;
  List<ShipData?>? selectedShipping;
  List<ShipData?>? selectedPackaging;

  CartState({this.allProducts,this.auth, this.groupWiseProduct, this.methods, this.selectedPackaging, this.selectedShipping, this.allMethods});

  CartState init() {
    return CartState(
      auth: Auth.getAuth()
    );
  }

  CartState clone({List<ProductDetailsData>? allProducts,Auth? auth, List<List<ProductDetailsData>>? groupWiseProduct, ShippingMethods? methods, List<ShipData>? selectedShipping, List<ShipData>? selectedPackaging, AllShippingMethods? allMethods}) {
    return CartState(
      allProducts: allProducts ?? this.allProducts,
      auth: auth ?? Auth.getAuth(),
      groupWiseProduct: groupWiseProduct ?? this.groupWiseProduct,
      methods: methods ?? this.methods,
      selectedPackaging: selectedPackaging ?? this.selectedPackaging,
      selectedShipping: selectedShipping ?? this.selectedShipping,
      allMethods: allMethods ?? this.allMethods
    );
  }
}
