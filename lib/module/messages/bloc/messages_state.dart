import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/module/messages/data/messages.dart';

class MessagesState {
  Messages? messages;
  PageState? pageState;
  bool newMessageDialogLoading;


  MessagesState({this.messages, this.pageState = PageState.Loading,this.newMessageDialogLoading = false});

  MessagesState init() {
    return MessagesState();
  }

  MessagesState clone({Messages? messages,PageState? pageState,bool? newMessageDialogLoading}) {
    return MessagesState(
      messages: messages ?? this.messages,
      pageState: pageState ?? this.pageState,
      newMessageDialogLoading: newMessageDialogLoading ?? this.newMessageDialogLoading
    );
  }
}
