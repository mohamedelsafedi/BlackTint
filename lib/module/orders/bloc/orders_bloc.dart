import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/module/orders/data/orders.dart';
import 'package:king_commerce/repositories/orders_repository.dart';

import 'orders_event.dart';
import 'orders_state.dart';

class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  OrdersRepository repository = OrdersRepository();

  OrdersBloc() : super(OrdersState().init()) {
    on<InitEvent>(_init);
  }

  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<OrdersState> emit) async {
    emit(state.clone(pageState: PageState.Loading));
    await getOrders(emit);
  }

  Future getOrders(Emitter<OrdersState> emit) async {
    await repository.getOrders(
        onSuccess: (Orders data) {
          emit(state.clone(orders: data,pageState: PageState.Success));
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

}
