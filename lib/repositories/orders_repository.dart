import 'package:king_commerce/app_helper/api_client.dart';
import 'package:king_commerce/module/order_tracking/data/tracking_data.dart';
import 'package:king_commerce/module/orders/data/orders.dart';
import 'package:king_commerce/utils/url.dart';

import '../module/order_details/data/order_details.dart';

class OrdersRepository{
  ApiClient apiClient = ApiClient();

  void close(){
    apiClient.close();
  }

  Future getOrders({required Function(Orders) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.orders,
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(Orders.fromJson(data));
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future getOrderDetails({required String url, required Function(OrderDetails) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: url,
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(OrderDetails.fromJson(data));
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future tracOrder({required String orderId, required Function(TrackingData) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.orderTracking+orderId,
      enableShowError: false,
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(TrackingData.fromJson(data));
      },
      onError: onError
    );
  }
}