import '../data/order_details.dart';

class OrderDetailsState {
  OrderDetails? orderDetails;
  bool isCanceled;
  int processIndex;

  OrderDetailsState({
    this.orderDetails,
    this.isCanceled = false,
    this.processIndex = 1
  });

  OrderDetailsState init() {
    return OrderDetailsState();
  }

  OrderDetailsState clone({
    OrderDetails? orderDetails,
    bool? isCanceled,
    int? processIndex,
  }) {
    return OrderDetailsState(
      orderDetails: orderDetails ?? this.orderDetails,
      isCanceled: isCanceled ?? this.isCanceled,
      processIndex: processIndex ?? this.processIndex
    );
  }
}
