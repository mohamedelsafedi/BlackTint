import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/data/auth.dart';
import 'package:king_commerce/module/disputes/data/disputes.dart';

class TicketDetailsState {
  PageState pageState;
  DisputeData? messageData;
  Auth? auth = Auth.getAuth();


  TicketDetailsState({this.pageState = PageState.Initial, this.messageData});

  TicketDetailsState init() {
    return TicketDetailsState();
  }

  TicketDetailsState clone({PageState? pageState, DisputeData? messageData}) {
    return TicketDetailsState(
      messageData: messageData ?? this.messageData,
      pageState: pageState ?? this.pageState
    );
  }
}
