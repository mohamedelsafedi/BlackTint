import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:country_pickers/country_pickers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/Widgets/default_dialog.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/data/product_details.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/cart/bloc/cart_bloc.dart';
import 'package:king_commerce/module/cart/bloc/cart_event.dart' as CartEvent;
import 'package:king_commerce/repositories/checkout_repository.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/utils/app_constant.dart';

import '../data/coupon_state.dart';
import '../data/tab.dart';
import 'checkout_event.dart';
import 'checkout_state.dart';

class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  CheckoutRepository repository = CheckoutRepository();
  CartBloc? cartBloc;

  List<GlobalKey<FormState>> formKeys=[GlobalKey(),GlobalKey(),GlobalKey()];

  TextEditingController name=TextEditingController();
  TextEditingController email=TextEditingController();
  TextEditingController phone=TextEditingController();
  TextEditingController address=TextEditingController();
  TextEditingController postalCode=TextEditingController();
  TextEditingController orderNote=TextEditingController();

  //Shipping
  TextEditingController shippingName=TextEditingController();
  TextEditingController shippingEmail=TextEditingController();
  TextEditingController shippingPhone=TextEditingController();
  TextEditingController shippingAddress=TextEditingController();
  TextEditingController shippingState=TextEditingController();
  TextEditingController shippingCity=TextEditingController();
  TextEditingController shippingPostalCode=TextEditingController();


  TextEditingController couponCode=TextEditingController();

  PageController pageController=PageController(initialPage: 0);
  late Map<String, dynamic> arguments;

  List<Tabs> tabs= [
    Tabs(
        title: appLanguage().address,
        isSelected: true,
        image: Assets.profile
    ),
    Tabs(
        title: appLanguage().order,
        isSelected: false,
        image: Assets.order
    ),
    Tabs(
        title: appLanguage().payment,
        isSelected: false,
        image: Assets.card
    ),
  ];

  CheckoutBloc() : super(CheckoutState().init()) {
    on<InitEvent>(_init);
    on<ChangeTabEvent>(_changeTab);
    on<ChangeShippingTypeEvent>(_changeShippingType);
    on<ChangeShippingEvent>(_changeShipping);
    on<ChangeShippingCountryEvent>(_changeShippingCountry);
    on<ChangeHaveCouponEvent>(_changeHaveCouponCountry);
    on<CheckCouponEvent>(_checkCoupon);
    on<PlaceOrderEvent>(_placeOrder);
  }

  @override
  Future<void> close() {
    pageController.dispose();
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<CheckoutState> emit) async {
    name.text = state.auth?.data?.user?.fullName ?? '';
    email.text = state.auth?.data?.user?.email ?? '';
    phone.text = state.auth?.data?.user?.phone ?? '';
    address.text = state.auth?.data?.user?.address ?? '';
    postalCode.text = state.auth?.data?.user?.zipCode ?? '';

    log("***********");
    log("${state.auth?.data?.user?.country}");
     log("***********");

    cartBloc = event.context.read<CartBloc>();
    arguments = settings(event.context).arguments as Map<String, dynamic>;

    emit(state.clone(
      selectedShipping: state.ways[0], //state.auth?.data?.user?.country ??
      selectedShippingCountry: CountryPickerUtils.getCountryByName('Saudi Arabia'), //state.auth?.data?.user?.country ?? AppConstant.defaultCountry
    ));
    await repository.getCountries(
      onSuccess: (data){
        emit(state.clone(countries: data));
      },
      onError: (data){}
    );
  }

  FutureOr<void> _changeTab(ChangeTabEvent event, Emitter<CheckoutState> emit) {
    int index = state.currentPage+event.change;
    if(event.change.isNegative){
      pageController.animateToPage(index, duration: const Duration(milliseconds: 600), curve: Curves.easeInOut);
      changeTabState(index);
      emit(state.clone(
        currentPage: index
      ));
    } else if(formKeys[state.currentPage].currentState!.validate()) {
      if (index<3) {
        pageController.animateToPage(
          index, duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut
        );
        changeTabState(index);
        emit(state.clone(
            currentPage: index
        ));
      } else {
        _placeOrderConfirmation();
      }
    }
  }

  void changeTabState(int index) {
    for(int i=0; i<tabs.length; i++){
      if(i<=index){
        tabs[i].isSelected=true;
      } else {
        tabs[i].isSelected=false;
      }
    }
  }

  FutureOr<void> _changeShippingType(ChangeShippingTypeEvent event, Emitter<CheckoutState> emit) {
    emit(state.clone(selectedShipping: event.type));
  }


  FutureOr<void> _changeShipping(ChangeShippingEvent event, Emitter<CheckoutState> emit) {
    emit(state.clone(enableShipping: event.state));
  }

  FutureOr<void> _changeShippingCountry(ChangeShippingCountryEvent event, Emitter<CheckoutState> emit) {
    emit(state.clone(selectedShippingCountry:event.country));
  }

  FutureOr<void> _changeHaveCouponCountry(ChangeHaveCouponEvent event, Emitter<CheckoutState> emit) {
    emit(state.clone(haveCouponCode: !state.haveCouponCode));
  }

  String getTotalPrice({bool withCoupon=false}) {
    double total=0;
    for(int k=0;k<cartBloc!.state.groupWiseProduct!.length;k++){
      for(int l=0;l<cartBloc!.state.groupWiseProduct![k].length;l++){
        double price = cartBloc!.getSubtotalPrice(k,l)[AppConstant.total].toString().toDouble;
        total+=price;
      }
    }
    if(withCoupon) {
      total = state.couponData != null ? state.couponData!.data!.type == '0' ? (total * '0.${'${(100 - state.couponData!.data!.price!.toDouble.toStringAsFixed(0).toInt)}'}'.toDouble)
          : (total - state.couponData!.data!.price!.toDouble) : total;
    }
    return total.toStringAsFixed(1);
  }

  String getFinalPrice() {
    double total=0;
    for(int k=0;k<cartBloc!.state.groupWiseProduct!.length;k++){
      for(int l=0;l<cartBloc!.state.groupWiseProduct![k].length;l++){
        double price = cartBloc!.getSubtotalPrice(k,l)[AppConstant.total].toString().toDouble;
        total+=price;
      }
    }
    total = state.couponData != null ? state.couponData!.data!.type == '0' ? (total * '0.${'${(100 - state.couponData!.data!.price!.toDouble.toStringAsFixed(0).toInt)}'}'.toDouble)
        : (total - state.couponData!.data!.price!.toDouble) : total;
    total = total + ((total / 100) * state.state!.tax!.toDouble) + getShippingCost() + getPackagingCost();
    return total.toStringAsFixed(1);
  }

  double getShippingCost() {
    double total=0;
    try{
      List<String> shippings = arguments[AppConstant.price].runtimeType.toString() == 'List<String>' ? [arguments[AppConstant.price][0]] : arguments[AppConstant.price]['shipping'] ?? [];
      for(int k=0;k<shippings.length;k++){
        total += shippings[k].toDouble;
      }
    } catch(e){}
    return total;
  }

  double getPackagingCost() {
    double total=0;
    try{
      List<String> packaging = arguments[AppConstant.price].runtimeType.toString() == 'List<String>' ? [arguments[AppConstant.price][1]] : arguments[AppConstant.price]['packeging'] ?? [];
      for(int k=0;k<packaging.length;k++){
        total += packaging[k].toDouble;
      }
    } catch(e){}
    return total;
  }

  FutureOr<void> _checkCoupon(CheckCouponEvent event, Emitter<CheckoutState> emit) async {
    if(couponCode.text.isEmpty) return;
    state.couponData = null;
    emit(state.clone(
      couponLoading: true,
    ));

    await repository.checkCoupon(
      couponCode: couponCode.text,
      onSuccess: (data){
        emit(state.clone(
          couponData: data,
          couponLoading: false,
          couponMessage: CouponStatus(message: '${data.data!.price} ${data.data!.type=='0' ? '%' : state.currency.sign} ${appLanguage().discount}',status: true)
        ));
      },
      onError: (data){
        emit(state.clone(
          couponLoading: false,
          couponMessage: CouponStatus(message: data[AppConstant.error],status: false)
        ));
      }
    );
  }

  void _placeOrderConfirmation() {
    showDialog(
      context: appContext,
      builder: (BuildContext context){
        return DefaultDialog(
          title: appLanguage().order,
          child: Text(appLanguage().do_you_want_to_place_your_order,style: Theme.of(context).textTheme.bodyLarge,),
          onButtonClick: (state){
            backPage();
            if(state){
              add(PlaceOrderEvent());
            }
          },
        );
      }
    );
  }

  FutureOr<void> _placeOrder(PlaceOrderEvent event, Emitter<CheckoutState> emit) async {
    emit(state.clone(placeOrderLoading: true));
    List products = [];
    bool dp = true;
    for(var product in cartBloc!.state.allProducts!){
      SizeData? sizeData = product.sizeData!.isNotEmpty ? product.sizeData![product.selectedSize!] : null;
      List<String>? colors = product.colors;
      if(product.type!.toLowerCase() == 'physical'){
        dp = false;
      }
      Map<String,String> pr={
        AppConstant.id: product.id.toString(),
        "qty": product.count.toString(),
        "size": sizeData!=null ? sizeData.name! : "",
        "size_qty": "",
        "size_key": sizeData!=null ? product.selectedSize.toString() : "",
        "size_price": sizeData!=null ? sizeData.prices![sizeData.selectedIndex!] : "",
        "color": colors!.isNotEmpty ? colors[product.selectedColor!].replaceAll('#', '') : "",
        "keys": "",
        "values": "",
        "prices": ""
      };
      if(product.attributes!=null){
        var attr={};
        String keys="",values="",prices="";
        for(int i=0;i<product.attributes!.attribute!.length;i++){
          keys+=i==0 ? product.attributes!.name![i]:",${product.attributes!.name![i]}";
          values+=i==0 ? product.attributes!.attribute![i].values![product.attributes!.attribute![i].selected!.indexOf(true)]:",${product.attributes!.attribute![i].values![product.attributes!.attribute![i].selected!.indexOf(true)]}";
          prices+=i==0 ? product.attributes!.attribute![i].prices![product.attributes!.attribute![i].selected!.indexOf(true)]:",${product.attributes!.attribute![i].prices![product.attributes!.attribute![i].selected!.indexOf(true)]}";
          attr[product.attributes!.name![i]]={
            "value":product.attributes!.attribute![i].values![product.attributes!.attribute![i].selected!.indexOf(true)],
            "price":product.attributes!.attribute![i].prices![product.attributes!.attribute![i].selected!.indexOf(true)]
          };
        }
        //pr["keys"]=attr;
        pr["keys"]=keys;
        pr["values"]=values;
        pr["prices"]=prices;
      }
      products.add(pr);
    }
    Map<String,String> body={
      AppConstant.currency_code: state.currency.name!,
      "items": json.encode(products),
      AppConstant.user_id: state.auth!.data!.user!.id.toString(),
      "state": state.state!.state ?? '',
      'customer_name': name.text,
      'customer_email': email.text,
      'customer_phone': phone.text,
      'customer_address': address.text,
      "customer_country": state.selectedCountry!.countryName!,
      'customer_city': state.city!.cityName ?? '',
      'customer_zip': postalCode.text,
      "customer_state": state.state!.id!.toString(),
      "shipping_name": shippingName.text,
      "shipping_email": shippingEmail.text,
      "shipping_phone": shippingPhone.text,
      "shipping_address": shippingAddress.text,
      "shipping_country": state.selectedShippingCountry!=null ? state.selectedShippingCountry!.name :  "",
      "shipping_city": shippingCity.text,
      "shipping_zip": shippingPostalCode.text,
      "totalQty": getQuantity(),
      //AppConstant.total: getTotalPrice(withCoupon: true).actualPrice.toString(),
      "pickup_location": "",
      "shipping_cost": '0',
      "packing_cost": '0',
      "shipping_title": "Free Shipping",
      "packing_title": "Default Packaging",
      "tax": state.state!.id!.toString(),
      "tax_type": 'state_tax',
      "order_notes": orderNote.text ?? "",
      "coupon_code":state.haveCouponCode ? state.couponData!=null ? state.couponData!.data!.code! : "" : "",
      "coupon_discount": state.couponData!=null ? state.couponData!.data!.price! : "",
      "dp": dp ? '1' : '0',
      "vendor_shipping_id": '0',
      "vendor_packing_id": '0',
      "wallet_price": '0',
      "affilate_user": ''
    };
    body.addAll(arguments[AppConstant.data] as Map<String, String>);

    log('START.............');
    await repository.checkout(
      body: body,
      onSuccess: (data){
        log("RESULT : ${data.toString()}");
        goForPayment(data);
      },
      onError: (data){
      }
    );
    emit(state.clone(
      placeOrderLoading: false
    ));
  }

  void goForPayment(data) async{
    goAndReplacePage(Routes.PAYMENT_PAGE, arguments: {
      AppConstant.url:data[AppConstant.redirect_url], //AppConstant.url
    });
  }

  String getQuantity(){
    int count =0;
    for(var data in cartBloc!.state.allProducts!){
      count+=data.count!;
    }
    return count.toString();
  }

  Future<bool> back() {
    if(!state.placeOrderLoading) {
      backPage();
    }
    return Future.value(false);
  }
}
