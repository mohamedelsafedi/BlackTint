import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/data/user_dashboard.dart';
import 'package:king_commerce/module/withdraw/add_withdraw/data/gateways.dart';

class AddWithdrawState {
  bool submitLoading;
  GatewayData? selectedGateway;
  Gateways? gateways;
  PageState pageState;


  AddWithdrawState({
    this.submitLoading = false,
    this.selectedGateway,
    this.gateways,
    this.pageState = PageState.Loading,
  });

  AddWithdrawState init() {
    return AddWithdrawState();
  }

  AddWithdrawState clone({
    bool? submitLoading,
    GatewayData? selectedGateway,
    Gateways? gateways,
    PageState? pageState,
  }) {
    return AddWithdrawState(
      submitLoading: submitLoading ?? this.submitLoading,
      selectedGateway: selectedGateway ?? this.selectedGateway,
      gateways: gateways ?? this.gateways,
      pageState: pageState ?? this.pageState,
    );
  }
}
