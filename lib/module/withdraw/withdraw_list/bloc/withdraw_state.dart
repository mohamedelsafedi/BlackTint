import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/module/withdraw/withdraw_list/data/withdraw.dart';

class WithdrawState {
  Withdraw? withdraw;
  PageState? pageState;
  bool newDataDialogLoading;


  WithdrawState({this.withdraw, this.pageState = PageState.Loading,this.newDataDialogLoading = false});

  WithdrawState init() {
    return WithdrawState();
  }

  WithdrawState clone({Withdraw? withdraw,PageState? pageState,bool? newDataDialogLoading}) {
    return WithdrawState(
      withdraw: withdraw ?? this.withdraw,
      pageState: pageState ?? this.pageState,
      newDataDialogLoading: newDataDialogLoading ?? this.newDataDialogLoading
    );
  }
}
