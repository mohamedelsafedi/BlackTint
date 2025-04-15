import 'package:king_commerce/app_helper/api_client.dart';
import 'package:king_commerce/module/disputes/data/disputes.dart';
import 'package:king_commerce/module/ticket_details/data/new_message.dart';
import 'package:king_commerce/utils/url.dart';

class DisputeRepository{
  ApiClient apiClient = ApiClient();

  void close(){
    apiClient.close();
  }

  Future getDisputes({required String url,required Function(Disputes) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: url,
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(Disputes.fromJson(data));
      },
      onError: onError
    );
  }

  Future deleteData({required String id,required Function(dynamic) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.deleteDisputesAndTicket(id),
      onSuccess: onSuccess,
      onError: onError
    );
  }

  Future storeData({required Map<String,String> body,required Function(dynamic) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.storeDisputesAndTicket,
      body: body,
      method: Method.POST,
      onSuccess: onSuccess,
      onError: onError
    );
  }
  Future sendReply({required Map<String,String> body,required Function(NewMessage) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
        url: URL.ticketReply,
        method: Method.POST,
        body: body,
        onSuccess: (Map<String,dynamic> data) {
          onSuccess(NewMessage.fromJson(data));
        },
        onError: onError
    );
  }
}