import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/controllers/storage_helper.dart';
import 'package:king_commerce/data/app_settings.dart';
import 'package:king_commerce/data/auth.dart';
import 'package:king_commerce/utils/app_constant.dart';

import '../../../data/product_details.dart';
import '../../../repositories/checkout_repository.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CheckoutRepository repository = CheckoutRepository();
  StorageHelper storageHelper = StorageHelper();
  GlobalKey<FormState> formKey = GlobalKey();

  CartBloc() : super(CartState().init()) {
    on<InitEvent>(_init);
    on<AddToCartEvent>(_addToCart);
    on<UpdateCartEvent>(_updateCart);
    on<UpdateUserEvent>(_updateUser);
    on<ClearAllEvent>(_clearAll);
    on<RefreshEvent>(_refreshEvent);
  }

  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<CartState> emit) async {
    emit(state.clone(
      allProducts: storageHelper.getCartList()
    ));
  }

  String getProductCalculatedPrice(int index, int idx,{bool withQuantity=false}){
    return state.groupWiseProduct![index][idx].getProductPrice(withQuantity: withQuantity);
  }

  Map<String,String> getSubtotalPrice(int index, int idx) {
    double productPrice = getProductCalculatedPrice(index,idx).toDouble;
    double discount=0;
    for(int i=0;i<state.groupWiseProduct![index][idx].wholeSellQuantity!.length;i++){
      if(state.groupWiseProduct![index][idx].count! >= int.parse(state.groupWiseProduct![index][idx].wholeSellQuantity![i])){
        discount=state.groupWiseProduct![index][idx].wholeSellDiscount![i].toDouble;
      }
    }
    return {
      AppConstant.total : discount<=0 ? '${(productPrice * state.groupWiseProduct![index][idx].count!)}' : '${((productPrice * state.groupWiseProduct![index][idx].count!) / 100) * (100-discount)}'.actualPrice.toStringAsFixed(1),
      AppConstant.item_discount : discount.toString()
    };
  }

  FutureOr<void> _addToCart(AddToCartEvent event, Emitter<CartState> emit) {
    storageHelper.storeCartList(event.product);
    add(InitEvent());
  }

  FutureOr<void> _updateCart(UpdateCartEvent event, Emitter<CartState> emit) async {
    if(event.change == 1 && (!state.groupWiseProduct![event.index][event.idx].haveAvailableStock(change: event.change))){
      return;
    }

    state.groupWiseProduct![event.index][event.idx].count = state.groupWiseProduct![event.index][event.idx].count! + event.change;
    if(state.groupWiseProduct![event.index][event.idx].count! > 0) {
      storageHelper.storeCartList(state.groupWiseProduct![event.index][event.idx],quantity: event.change);
    } else {
      await storageHelper.removeCartList(state.groupWiseProduct![event.index][event.idx]);
      state.groupWiseProduct![event.index].removeAt(event.idx);
      if(state.groupWiseProduct![event.index].isEmpty){
        state.groupWiseProduct!.removeAt(event.index);
        state.selectedShipping!.removeAt(event.index);
        state.selectedPackaging!.removeAt(event.index);
      }
    }
    emit(state.clone(allProducts: state.allProducts));
  }

  FutureOr<void> _updateUser(UpdateUserEvent event, Emitter<CartState> emit) {
    emit(state.clone(auth: Auth.getAuth()));
  }

  FutureOr<void> _clearAll(ClearAllEvent event, Emitter<CartState> emit) {
    storageHelper.clearAll();
    emit(
      state.clone(
        allProducts: [],
        groupWiseProduct: [],
      )
    );
  }

  FutureOr<void> _refreshEvent(RefreshEvent event, Emitter<CartState> emit) {
    List<ProductDetailsData> allProducts = storageHelper.getCartList();
    List<List<ProductDetailsData>> allGroupProducts = [];
    state.settings = AppSettings.getSettings();
    state.selectedShipping = [];
    state.selectedPackaging = [];
    List<String> ids = [];
    for (var element in allProducts) {
      if(ids.contains(element.userId!)){
        int index = ids.indexOf(element.userId!);
        allGroupProducts[index].add(element);
      } else {
        ids.add(element.userId!);
        allGroupProducts.add([element]);
        state.selectedShipping!.add(null);
        state.selectedPackaging!.add(null);
      }
    }

    emit(state.clone(
      allProducts: allProducts,
      groupWiseProduct: allGroupProducts
    ));
    if(state.auth != null) {
      if ((state.settings!.data!.multipleShipping ?? '0') == '1') {
        getShippingMethods();
      } else {
        getAllShippingMethods();
      }
    }
  }

  Future getShippingMethods() async {
    await repository.getSippingMethods(
      ids: state.groupWiseProduct!.map((e) => e[0].userId!).join(','),
      onSuccess: (data){
        emit(state.clone(methods: data));
      },
      onError: (data){}
    );
  }

  Future getAllShippingMethods() async {
    await repository.getAllSippingMethods(
      onSuccess: (data){
        emit(state.clone(allMethods: data));
      },
      onError: (data){}
    );
  }
}
