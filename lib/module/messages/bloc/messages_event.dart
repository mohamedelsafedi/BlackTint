abstract class MessagesEvent {}

class InitEvent extends MessagesEvent {}
class SendNewMessageEvent extends MessagesEvent {
  Map<String,String> body;

  SendNewMessageEvent(this.body);
}
class DeleteMessageEvent extends MessagesEvent {
  int index;

  DeleteMessageEvent(this.index);
}