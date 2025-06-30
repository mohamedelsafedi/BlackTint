import 'package:king_commerce/app_helper/api_client.dart';
import 'package:king_commerce/module/cart/data/shipping_methods.dart';
import 'package:king_commerce/module/checkout/data/countries.dart';
import 'package:king_commerce/module/checkout/data/coupon.dart';
import 'package:king_commerce/utils/url.dart';

import '../module/cart/data/all_shipping_methods.dart';

class CheckoutRepository{
  ApiClient apiClient = ApiClient();

  void close(){
    apiClient.close();
  }

  Future checkCoupon({required String couponCode, required Function(Coupon) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.checkCoupon+couponCode,
      enableShowError: false,
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(Coupon.fromJson(data));
      },
      onError: onError
    );
  }

  Future getSippingMethods({required String ids , required Function(ShippingMethods) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.getShippingMethods+ids,
      onSuccess: (data)=> onSuccess(ShippingMethods.fromJson(data)),
      onError: onError
    );
  }

  Future getAllSippingMethods({required Function(AllShippingMethods) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.getAllShippingMethods,
      onSuccess: (data)=> onSuccess(AllShippingMethods.fromJson(data)),
      onError: onError
    );
  }

  Future getCountries({required Function(Countries) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.countries,
      onSuccess: (data)=> onSuccess(Countries.fromJson(data)),
      onError: onError
    );
  }

  Future checkout({required Map<String,String> body, required Function(dynamic) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.checkout,
      method: Method.POST,
      body: body,
      onSuccess: onSuccess,
      onError: onError
    );
  }

  Future checkoutTest({required Map<String,String> body, required Function(dynamic) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.checkout,
      method: Method.POST,
      body: body,
      onSuccess: onSuccess,
      onError: onError
    );
  }

  

}