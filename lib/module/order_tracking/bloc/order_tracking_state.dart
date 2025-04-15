import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/module/order_tracking/data/tracking_data.dart';

class OrderTrackingState {
  String? errorMessage;
  TrackingData? trackingData;
  PageState pageState;

  OrderTrackingState({
    this.errorMessage,
    this.trackingData,
    this.pageState = PageState.Initial,
  });

  OrderTrackingState init() {
    return OrderTrackingState();
  }

  OrderTrackingState clone({
    String? errorMessage,
    TrackingData? trackingData,
    PageState? pageState,
  }) {
    return OrderTrackingState(
      errorMessage: errorMessage,
      trackingData: trackingData,
      pageState: pageState ?? this.pageState
    );
  }
}
