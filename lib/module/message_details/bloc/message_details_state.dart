import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/data/auth.dart';
import 'package:king_commerce/module/messages/data/messages.dart';

class MessageDetailsState {
  PageState pageState;
  MessageData? messageData;
  Auth? auth = Auth.getAuth();


  MessageDetailsState({this.pageState = PageState.Initial, this.messageData});

  MessageDetailsState init() {
    return MessageDetailsState();
  }

  MessageDetailsState clone({PageState? pageState, MessageData? messageData}) {
    return MessageDetailsState(
      messageData: messageData ?? this.messageData,
      pageState: pageState ?? this.pageState
    );
  }
}
