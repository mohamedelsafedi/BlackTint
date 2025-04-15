import 'package:king_commerce/app_helper/api_client.dart';
import 'package:king_commerce/module/deposits/data/deposits.dart';
import 'package:king_commerce/utils/url.dart';

class DepositRepository{
  ApiClient apiClient = ApiClient();

  void close(){
    apiClient.close();
  }

  Future getDeposits({required Function(Deposits) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.deposits,
      onSuccess: (Map<String,dynamic> data) {
        onSuccess(Deposits.fromJson(data));
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future addDeposits({required Map<String,String> body, required Function(dynamic) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.depositStore,
      method: Method.POST,
      body: body,
      onSuccess: onSuccess,
      onError: onError
    );
  }
}