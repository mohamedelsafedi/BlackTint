import 'package:king_commerce/app_helper/api_client.dart';
import 'package:king_commerce/module/message_details/data/new_message.dart';
import 'package:king_commerce/module/messages/data/messages.dart';
import 'package:king_commerce/utils/url.dart';

class MessageRepository{
  ApiClient apiClient = ApiClient();

  void close(){
    apiClient.close();
  }

  Future getMessages({required Function(Messages) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.messages,
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(Messages.fromJson(data));
      },
      onError: onError
    );
  }

  Future submitNewMessages({required Map<String,String> body,required Function(dynamic) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.messagesStore,
      method: Method.POST,
      body: body,
      onSuccess: onSuccess,
      onError: onError
    );
  }

  Future deleteMessages({required int id,required Function(dynamic) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.messagesDelete(id),
      onSuccess: onSuccess,
      onError: onError
    );
  }

  Future sendReply({required Map<String,String> body,required Function(NewMessage) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.messagesReply,
      method: Method.POST,
      body: body,
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(NewMessage.fromJson(data));
      },
      onError: onError
    );
  }
}
