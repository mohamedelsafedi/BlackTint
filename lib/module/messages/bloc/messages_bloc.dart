import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/repositories/message_repository.dart';

import 'messages_event.dart';
import 'messages_state.dart';

class MessagesBloc extends Bloc<MessagesEvent, MessagesState> {
  MessageRepository repository = MessageRepository();

  MessagesBloc() : super(MessagesState().init()) {
    on<InitEvent>(_init);
    on<SendNewMessageEvent>(_sendNewMessage);
    on<DeleteMessageEvent>(_deleteMessage);
  }

  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<MessagesState> emit) async {
    emit(state.clone(pageState: PageState.Loading));
    await getMessages(emit);
  }

  Future getMessages(Emitter<MessagesState> emit) async {
    await repository.getMessages(
        onSuccess: (data) {
          emit(state.clone(messages: data,pageState: PageState.Success));
        },
        onError: (data){
          emit(
            state.clone(
              pageState: PageState.Error,
            ),
          );
        }
    );
  }

  Future _sendNewMessage(SendNewMessageEvent event, Emitter<MessagesState> emit) async {
    emit(state.clone(newMessageDialogLoading: true));
    await repository.submitNewMessages(
      body: event.body,
      onSuccess: (data) {
        emit(state.clone(newMessageDialogLoading: false));
        backPage(true);
      },
      onError: (data){
        emit(state.clone(newMessageDialogLoading: false));
      }
    );
  }

  Future _deleteMessage(DeleteMessageEvent event, Emitter<MessagesState> emit) async {
    await repository.deleteMessages(
      id: state.messages!.data![event.index].id!.toInt(),
      onSuccess: (data) {
        state.messages!.data!.removeAt(event.index);
        emit(state.clone());
      },
      onError: (data){
      }
    );
  }
}
