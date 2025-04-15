import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/module/deposits/data/deposits.dart';

class DepositsState {
  Deposits? deposits;
  PageState? pageState;
  bool addDepositLoading;


  DepositsState({this.deposits, this.pageState = PageState.Loading,this.addDepositLoading = false});

  DepositsState init() {
    return DepositsState();
  }

  DepositsState clone({Deposits? deposits,PageState? pageState,bool? addDepositLoading}) {
    return DepositsState(
      deposits: deposits ?? this.deposits,
      pageState: pageState ?? this.pageState,
      addDepositLoading: addDepositLoading ?? this.addDepositLoading
    );
  }
}
