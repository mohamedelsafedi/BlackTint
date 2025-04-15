import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/module/orders/data/orders.dart';

class OrdersState {
  Orders? orders;
  PageState? pageState;


  OrdersState({this.orders, this.pageState = PageState.Loading});

  OrdersState init() {
    return OrdersState();
  }

  OrdersState clone({Orders? orders,PageState? pageState}) {
    return OrdersState(
      pageState: pageState ?? this.pageState,
      orders: orders ?? this.orders
    );
  }
}
