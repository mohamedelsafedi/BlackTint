import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/disputes/data/disputes.dart';
import 'package:king_commerce/repositories/dispute_repository.dart';
import 'package:king_commerce/utils/app_constant.dart';

import 'ticket_details_event.dart';
import 'ticket_details_state.dart';

class TicketDetailsBloc extends Bloc<TicketDetailsEvent, TicketDetailsState> {
  DisputeRepository repository = DisputeRepository();

  TextEditingController message = TextEditingController();

  TicketDetailsBloc() : super(TicketDetailsState().init()) {
    on<InitEvent>(_init);
    on<SendMessageEvent>(_sendMessage);
  }
  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<TicketDetailsState> emit) async {
    emit(state.clone(
      messageData: settings(event.context).arguments as DisputeData
    ));
  }

  FutureOr<void> _sendMessage(SendMessageEvent event, Emitter<TicketDetailsState> emit) async {
    if(message.text.isEmpty) return;
    emit(state.clone(pageState: PageState.Loading));

    Map<String,String> body={
      AppConstant.user_id:state.auth!.data!.user!.id!.toString(),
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
