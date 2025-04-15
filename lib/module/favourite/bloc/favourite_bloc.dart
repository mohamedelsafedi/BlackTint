import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/data/auth.dart';
import 'package:king_commerce/module/favourite/data/favourite_products.dart';
import 'package:king_commerce/repositories/favourite_repository.dart';

import 'favourite_event.dart';
import 'favourite_state.dart';

class FavouriteBloc extends Bloc<FavouriteEvent, FavouriteState> {
  FavouriteRepository repository = FavouriteRepository();
  ValueNotifier<List<int>> productIds = ValueNotifier([]);

  FavouriteBloc() : super(FavouriteState().init()) {
    on<InitEvent>(_init);
    on<ClearEvent>(_clear);
  }

  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<FavouriteState> emit) async {
    emit(state.clone(pageState: PageState.Loading));
    await getProducts(emit);
  }

  Future getProducts(Emitter<FavouriteState> emit) async {
    if(Auth.getAuth() == null) return;

    await repository.getProducts(
        onSuccess: (FavouriteProducts data) {
          productIds.value = data.data!.map((e) => e.id!.toInt()).toList();
          emit(state.clone(products: data,pageState: PageState.Success));
        },
        onError: (data){
          emit(
            state.clone(
              pageState: PageState.Error,
            ),
          );
        }
    );
  }

  Future addToFavourite(num productId) async {
    if(productIds.value.contains(productId.toInt())){
      await repository.removeProduct(
        productID: productId.toString(),
        onSuccess: (data){
          productIds.value.remove(productId.toInt());
          for(int i=0; i<state.products!.data!.length; i++){
            if(state.products!.data![i].id == productId.toInt()){
              state.products!.data!.removeAt(i);
              emit(state.clone(products: state.products));
              break;
            }
          }
        },
        onError: (data){}
      );
    } else {
      await repository.addProduct(
          productID: productId.toString(),
          onSuccess: (data){
            productIds.value.add(productId.toInt());
          },
          onError: (data){}
      );
    }
  }


  FutureOr<void> _clear(ClearEvent event, Emitter<FavouriteState> emit) {
    productIds.value.clear();
  }
}
