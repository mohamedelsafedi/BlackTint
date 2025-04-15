import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/order_details/data/order_details.dart';
import 'package:king_commerce/repositories/orders_repository.dart';
import 'package:king_commerce/utils/app_constant.dart';

import 'order_details_event.dart';
import 'order_details_state.dart';

class OrderDetailsBloc extends Bloc<OrderDetailsEvent, OrderDetailsState> {
  OrdersRepository repository = OrdersRepository();

  dynamic arguments;
  String? link;

  Color completeColor = const Color(0xff5e6172);
  Color todoColor = const Color(0xffd1d2d7);

  OrderDetailsBloc() : super(OrderDetailsState().init()) {
    on<InitEvent>(_init);
  }

  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<OrderDetailsState> emit) async {
    arguments ??= settings(event.context).arguments;
    link = arguments[AppConstant.url];
    await getOrderDetails(emit);
  }


  Future getOrderDetails(Emitter<OrderDetailsState> emit) async {
    await repository.getOrderDetails(
        url: link!,
        onSuccess: (OrderDetails data) {
          int index = getStatus(data.data!.status!);
          emit(state.clone(orderDetails: data,processIndex: index,isCanceled: data.data!.status!.toLowerCase()=='declined'));
        },
        onError: (data){
        }
    );
  }

  int getStatus(String status) {
    switch(status.toLowerCase()){
      case 'pending' :
        return 0;
      case 'processing' :
        return 1;
      case 'on delivery' :
        return 2;
      case 'completed' :
        return 3;
      case 'declined' :
        completeColor=Colors.red;
        todoColor=Colors.red;
        return 3;
      default :
        return 0;
    }
  }
}
