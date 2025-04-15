import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/module/disputes/data/disputes.dart';

class DisputesState {
  Disputes? disputes;
  PageState? pageState;
  bool isDisputes;
  bool newDataDialogLoading;


  DisputesState({this.disputes, this.pageState = PageState.Loading, this.isDisputes = true,this.newDataDialogLoading = false});

  DisputesState init() {
    return DisputesState();
  }

  DisputesState clone({Disputes? disputes,PageState? pageState, bool? isDisputes,bool? newDataDialogLoading}) {
    return DisputesState(
      disputes: disputes ?? this.disputes,
      pageState: pageState ?? this.pageState,
      isDisputes: isDisputes ?? this.isDisputes,
      newDataDialogLoading: newDataDialogLoading ?? this.newDataDialogLoading
    );
  }
}
