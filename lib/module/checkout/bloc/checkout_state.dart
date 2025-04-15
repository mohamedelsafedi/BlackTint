import 'package:country_pickers/country.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/config/dependency.dart';
import 'package:king_commerce/data/auth.dart';
import 'package:king_commerce/data/currencies.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/checkout/data/coupon.dart';

import '../../../data/app_settings.dart';
import '../data/countries.dart';
import '../data/coupon_state.dart';

class CheckoutState {
  Auth? auth = Auth.getAuth();
  CurrencyData currency = instance.get<CurrencyData>();
  List<String> ways = appLanguage().shipping_ways.toList;
  PageState pageState;
  int currentPage=0;
  CountryData? selectedCountry;
  bool haveCouponCode=false;
  Coupon? couponData;
  bool enableShipping=false;
  String? selectedShipping;
  Country? selectedShippingCountry;
  bool couponLoading=false;
  bool placeOrderLoading=false;
  CouponStatus? couponMessage;
  Countries? countries;
  States? state;
  City? city;
  AppSettings? settings = AppSettings.getSettings();


  CheckoutState(
      {this.pageState = PageState.Initial,
      this.currentPage = 0,
      this.selectedCountry,
      this.haveCouponCode = false,
      this.couponData,
      this.enableShipping = false,
      this.selectedShipping,
      this.selectedShippingCountry,
      this.couponLoading = false,
      this.placeOrderLoading = false,
      this.couponMessage,
      this.countries,
      this.state,
      this.city,
      });

  CheckoutState init() {
    return CheckoutState();
  }

  CheckoutState clone({
    PageState? pageState,
    int? currentPage,
    CountryData? selectedCountry,
    bool? haveCouponCode,
    Coupon? couponData,
    bool? enableShipping,
    String? selectedShipping,
    Country? selectedShippingCountry,
    bool? couponLoading,
    bool? placeOrderLoading,
    CouponStatus? couponMessage,
    Countries? countries,
    States? state,
    City? city
  }) {
    return CheckoutState(
      pageState: pageState ?? this.pageState,
      currentPage: currentPage ?? this.currentPage,
      selectedCountry: selectedCountry ?? this.selectedCountry,
      haveCouponCode: haveCouponCode ?? this.haveCouponCode,
      couponData: couponData ?? this.couponData,
      enableShipping: enableShipping ?? this.enableShipping,
      selectedShipping: selectedShipping ?? this.selectedShipping,
      selectedShippingCountry: selectedShippingCountry ?? this.selectedShippingCountry,
      couponLoading: couponLoading ?? this.couponLoading,
      placeOrderLoading: placeOrderLoading ?? this.placeOrderLoading,
      couponMessage: couponMessage ?? this.couponMessage,
      countries: countries ?? this.countries,
      state: state ?? this.state,
      city: city ?? this.city
    );
  }
}
