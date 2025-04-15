import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/messages/data/messages.dart';
import 'package:king_commerce/repositories/message_repository.dart';
import 'package:king_commerce/utils/app_constant.dart';

import 'message_details_event.dart';
import 'message_details_state.dart';

class MessageDetailsBloc extends Bloc<MessageDetailsEvent, MessageDetailsState> {
  MessageRepository repository = MessageRepository();

  TextEditingController message = TextEditingController();

  MessageDetailsBloc() : super(MessageDetailsState().init()) {
    on<InitEvent>(_init);
    on<SendMessageEvent>(_sendMessage);
  }
  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<MessageDetailsState> emit) async {
    emit(state.clone(
      messageData: settings(event.context).arguments as MessageData
    ));
  }

  FutureOr<void> _sendMessage(SendMessageEvent event, Emitter<MessageDetailsState> emit) async {
    if(message.text.isEmpty) return;
    emit(state.clone(pageState: PageState.Loading));

    Map<String,String> body={
      AppConstant.sent_user:state.auth!.data!.user!.id!.toString(),
      AppConstant.message:message.text,
      AppConstant.conversation_id:state.messageData!.id!.toString(),
    };
    await repository.sendReply(
        body: body,
        onSuccess: (data) {
          message.clear();
          state.messageData!.messages!.add(data.data!);
          emit(state.clone(pageState: PageState.Success));
        },
        onError: (data){
          emit(state.clone(pageState: PageState.Error));
        }
    );
  }
}
