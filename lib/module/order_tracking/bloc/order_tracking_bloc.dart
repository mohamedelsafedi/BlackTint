import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/repositories/orders_repository.dart';
import 'package:king_commerce/utils/app_constant.dart';

import 'order_tracking_event.dart';
import 'order_tracking_state.dart';

class OrderTrackingBloc extends Bloc<OrderTrackingEvent, OrderTrackingState> {
  OrdersRepository repository = OrdersRepository();

  GlobalKey<FormState> formKey=GlobalKey();
  TextEditingController orderId=TextEditingController();

  OrderTrackingBloc() : super(OrderTrackingState().init()) {
    on<InitEvent>(_init);
    on<CheckOrderEvent>(_tracOrder);
  }

  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<OrderTrackingState> emit) async {

  }

  Future _tracOrder(CheckOrderEvent event, Emitter<OrderTrackingState> emit) async {
    if(!formKey.currentState!.validate()) return;
    emit(state.clone(pageState: PageState.Loading,trackingData: null,errorMessage: null));
    await repository.tracOrder(
      orderId: orderId.text,
      onSuccess: (data) {
        emit(state.clone(trackingData: data,pageState: PageState.Success));
      },
      onError: (data){
        print(data);
        emit(
          state.clone(
            pageState: PageState.Error,
            errorMessage: data[AppConstant.error][AppConstant.message]
          ),
        );
      }
    );
  }

}
